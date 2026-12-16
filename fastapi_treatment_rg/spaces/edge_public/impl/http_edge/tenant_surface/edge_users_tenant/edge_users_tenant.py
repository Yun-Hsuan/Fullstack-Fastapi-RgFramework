"""HTTP ADAPTER: /users/me* and /users/signup (tenant_surface)."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, EmailStr

_REPO = Path(__file__).resolve().parents[6]
_LINK_LOCK = threading.Lock()


def _link_module(rel: str) -> Any:
    """Bind one peer once. The module key is the repo-relative path."""
    path = _REPO / rel
    name = "peer:" + rel
    with _LINK_LOCK:
        mod = sys.modules.get(name)
        if mod is not None:
            return mod
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise ImportError(rel)
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
        return mod


class UserPublic(BaseModel):
    id: str
    email: str
    is_active: bool
    is_superuser: bool
    full_name: str | None = None


class Message(BaseModel):
    message: str


class UserUpdateMe(BaseModel):
    email: EmailStr | None = None
    full_name: str | None = None


class UpdatePassword(BaseModel):
    current_password: str
    new_password: str


class UserRegister(BaseModel):
    email: EmailStr
    password: str
    full_name: str | None = None


def _identity():
    return _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    )


def _directory():
    return _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    )


def build_users_tenant_router(
    store: Any, settings: Any, cred_store: Any = None
) -> APIRouter:
    identity = _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    ).dispatch
    directory = _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    ).dispatch
    router = APIRouter(prefix="/users", tags=["users"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{getattr(settings, 'api_v1_str', '/api/v1')}/login/access-token"
    )
    creds = cred_store if cred_store is not None else store

    def get_current_user(token: str = Depends(oauth2)) -> UserPublic:
        subject = identity(
            {
                "routing_key": "decode_access_token",
                "token": token,
                "secret": settings.secret_key,
            }
        )["subject"]
        if not subject:
            raise HTTPException(status_code=403, detail="Could not validate credentials")
        principal = directory(
            {"routing_key": "fetch_by_id", "principal_id": subject, "store": store}
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    @router.get("/me", response_model=UserPublic)
    def read_user_me(current_user: UserPublic = Depends(get_current_user)) -> UserPublic:
        return current_user

    @router.patch("/me", response_model=UserPublic)
    def update_user_me(
        user_in: UserUpdateMe,
        current_user: UserPublic = Depends(get_current_user),
    ) -> UserPublic:
        patch = user_in.model_dump(exclude_unset=True)
        if "email" in patch and patch["email"]:
            existing = directory(
                {"routing_key": "fetch_by_email", "email": patch["email"], "store": store}
            )["principal"]
            if existing is not None and existing["id"] != current_user.id:
                raise HTTPException(
                    status_code=409, detail="User with this email already exists"
                )
        result = directory(
            {
                "routing_key": "update_principal",
                "principal_id": current_user.id,
                "patch": patch,
                "store": store,
            }
        )
        if result["status"] != "ok":
            raise HTTPException(status_code=400, detail="Update failed")
        if "email" in patch and patch["email"]:
            identity(
                {
                    "routing_key": "update_credential_email",
                    "principal_id": current_user.id,
                    "email": patch["email"],
                    "store": creds,
                }
            )
        return UserPublic(**result["principal"])

    @router.patch("/me/password", response_model=Message)
    def update_password_me(
        body: UpdatePassword,
        current_user: UserPublic = Depends(get_current_user),
    ) -> Message:
        verified = identity(
            {
                "routing_key": "verify_current_password",
                "principal_id": current_user.id,
                "password": body.current_password,
                "store": creds,
            }
        )["ok"]
        if not verified:
            raise HTTPException(status_code=400, detail="Incorrect password")
        if body.current_password == body.new_password:
            raise HTTPException(
                status_code=400,
                detail="New password cannot be the same as the current one",
            )
        identity(
            {
                "routing_key": "apply_password",
                "principal_id": current_user.id,
                "new_password": body.new_password,
                "store": creds,
            }
        )
        return Message(message="Password updated successfully")

    @router.delete("/me", response_model=Message)
    def delete_user_me(
        current_user: UserPublic = Depends(get_current_user),
    ) -> Message:
        if current_user.is_superuser:
            raise HTTPException(
                status_code=403,
                detail="Super users are not allowed to delete themselves",
            )
        identity(
            {
                "routing_key": "delete_credential",
                "principal_id": current_user.id,
                "store": creds,
            }
        )
        directory(
            {
                "routing_key": "delete_principal",
                "principal_id": current_user.id,
                "store": store,
            }
        )
        return Message(message="User deleted successfully")

    @router.post("/signup", response_model=UserPublic)
    def register_user(user_in: UserRegister) -> UserPublic:
        existing = directory(
            {"routing_key": "fetch_by_email", "email": user_in.email, "store": store}
        )["principal"]
        if existing is not None:
            raise HTTPException(
                status_code=400,
                detail="The user with this email already exists in the system",
            )
        created = directory(
            {
                "routing_key": "create_principal",
                "email": user_in.email,
                "full_name": user_in.full_name,
                "is_active": True,
                "is_superuser": False,
                "hashed_password": "",
                "store": store,
            }
        )
        if created["status"] == "conflict":
            raise HTTPException(
                status_code=400,
                detail="The user with this email already exists in the system",
            )
        identity(
            {
                "routing_key": "register_credential",
                "store": creds,
                "principal_id": created["principal"]["id"],
                "password": user_in.password,
                "email": user_in.email,
            }
        )
        return UserPublic(**created["principal"])

    return router
