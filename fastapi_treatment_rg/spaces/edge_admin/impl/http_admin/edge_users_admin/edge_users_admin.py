"""HTTP ADAPTER: admin /users CRUD (http_admin)."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, EmailStr

_REPO = Path(__file__).resolve().parents[5]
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


class UsersPublic(BaseModel):
    data: list[UserPublic]
    count: int


class Message(BaseModel):
    message: str


class UserCreate(BaseModel):
    email: EmailStr
    password: str
    full_name: str | None = None
    is_active: bool = True
    is_superuser: bool = False


class UserUpdate(BaseModel):
    email: EmailStr | None = None
    password: str | None = None
    full_name: str | None = None
    is_active: bool | None = None
    is_superuser: bool | None = None


def _identity():
    return _link_module(
        "spaces/conn_edge_admin_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    )


def _directory():
    return _link_module(
        "spaces/conn_edge_admin_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    )


def _access():
    return _link_module(
        "spaces/conn_edge_admin_access/impl/transport/"
        "bridge_access_dispatch/bridge_access_dispatch.py"
    )


def _notify():
    return _link_module(
        "spaces/conn_edge_admin_notify/impl/transport/"
        "bridge_notify_dispatch/bridge_notify_dispatch.py"
    )


def _workspace():
    return _link_module(
        "spaces/conn_edge_admin_workspace/impl/transport/"
        "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
    )


def build_users_admin_router(
    store: Any,
    settings: Any,
    mail_sink: Any = None,
    item_store: Any = None,
    cred_store: Any = None,
) -> APIRouter:
    identity = _link_module(
        "spaces/conn_edge_admin_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    ).dispatch
    directory = _link_module(
        "spaces/conn_edge_admin_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    ).dispatch
    access = _link_module(
        "spaces/conn_edge_admin_access/impl/transport/"
        "bridge_access_dispatch/bridge_access_dispatch.py"
    ).dispatch
    notify = _link_module(
        "spaces/conn_edge_admin_notify/impl/transport/"
        "bridge_notify_dispatch/bridge_notify_dispatch.py"
    ).dispatch
    workspace = _link_module(
        "spaces/conn_edge_admin_workspace/impl/transport/"
        "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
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

    def require_superuser(
        current_user: UserPublic = Depends(get_current_user),
    ) -> UserPublic:
        result = access(
            {
                "routing_key": "require_superuser",
                "is_superuser": current_user.is_superuser,
                "is_active": current_user.is_active,
            }
        )
        if not result["ok"]:
            raise HTTPException(
                status_code=result["status_code"], detail=result["detail"]
            )
        return current_user

    @router.get(
        "/",
        dependencies=[Depends(require_superuser)],
        response_model=UsersPublic,
    )
    def read_users(skip: int = 0, limit: int = 100) -> UsersPublic:
        listed = directory(
            {
                "routing_key": "list_principals",
                "skip": skip,
                "limit": limit,
                "store": store,
            }
        )
        return UsersPublic(
            data=[UserPublic(**row) for row in listed["data"]],
            count=listed["count"],
        )

    @router.post(
        "/",
        dependencies=[Depends(require_superuser)],
        response_model=UserPublic,
    )
    def create_user(user_in: UserCreate) -> UserPublic:
        existing = directory(
            {"routing_key": "fetch_by_email", "email": user_in.email, "store": store}
        )["principal"]
        if existing is not None:
            raise HTTPException(
                status_code=400,
                detail="The user with this email already exists in the system.",
            )
        created = directory(
            {
                "routing_key": "create_principal",
                "email": user_in.email,
                "full_name": user_in.full_name,
                "is_active": user_in.is_active,
                "is_superuser": user_in.is_superuser,
                "hashed_password": "",
                "store": store,
            }
        )
        if created["status"] == "conflict":
            raise HTTPException(
                status_code=400,
                detail="The user with this email already exists in the system.",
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
        if getattr(settings, "emails_enabled", True) and user_in.email:
            mail = notify(
                {
                    "routing_key": "build_new_account_email",
                    "project_name": settings.project_name,
                    "email": user_in.email,
                    "password": user_in.password,
                    "frontend_host": settings.frontend_host,
                }
            )
            notify(
                {
                    "routing_key": "send_mail",
                    "email_to": user_in.email,
                    "subject": mail["subject"],
                    "html_content": mail["html_content"],
                    "sink": mail_sink,
                }
            )
        return UserPublic(**created["principal"])

    @router.get("/{user_id}", response_model=UserPublic)
    def read_user_by_id(
        user_id: str,
        current_user: UserPublic = Depends(get_current_user),
    ) -> UserPublic:
        if user_id == current_user.id:
            return current_user
        if not current_user.is_superuser:
            raise HTTPException(
                status_code=403,
                detail="The user doesn't have enough privileges",
            )
        principal = directory(
            {"routing_key": "fetch_by_id", "principal_id": user_id, "store": store}
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        return UserPublic(**principal)

    @router.patch(
        "/{user_id}",
        dependencies=[Depends(require_superuser)],
        response_model=UserPublic,
    )
    def update_user(user_id: str, user_in: UserUpdate) -> UserPublic:
        principal = directory(
            {"routing_key": "fetch_by_id", "principal_id": user_id, "store": store}
        )["principal"]
        if principal is None:
            raise HTTPException(
                status_code=404,
                detail="The user with this id does not exist in the system",
            )
        patch = user_in.model_dump(exclude_unset=True)
        new_password = patch.pop("password", None)
        if "email" in patch and patch["email"]:
            existing = directory(
                {"routing_key": "fetch_by_email", "email": patch["email"], "store": store}
            )["principal"]
            if existing is not None and existing["id"] != user_id:
                raise HTTPException(
                    status_code=409, detail="User with this email already exists"
                )
        result = directory(
            {
                "routing_key": "update_principal",
                "principal_id": user_id,
                "patch": patch,
                "store": store,
            }
        )
        if result["status"] == "not_found":
            raise HTTPException(
                status_code=404,
                detail="The user with this id does not exist in the system",
            )
        if result["status"] == "conflict":
            raise HTTPException(
                status_code=409, detail="User with this email already exists"
            )
        if new_password is not None:
            identity(
                {
                    "routing_key": "apply_password",
                    "principal_id": user_id,
                    "new_password": new_password,
                    "store": creds,
                }
            )
        if "email" in patch and patch["email"]:
            identity(
                {
                    "routing_key": "update_credential_email",
                    "principal_id": user_id,
                    "email": patch["email"],
                    "store": creds,
                }
            )
        return UserPublic(**result["principal"])

    @router.delete("/{user_id}", dependencies=[Depends(require_superuser)])
    def delete_user(
        user_id: str,
        current_user: UserPublic = Depends(get_current_user),
    ) -> Message:
        principal = directory(
            {"routing_key": "fetch_by_id", "principal_id": user_id, "store": store}
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if user_id == current_user.id:
            raise HTTPException(
                status_code=403,
                detail="Super users are not allowed to delete themselves",
            )
        if item_store is not None:
            workspace(
                {
                    "routing_key": "delete_by_owner",
                    "store": item_store,
                    "owner_id": user_id,
                }
            )
        identity(
            {
                "routing_key": "delete_credential",
                "principal_id": user_id,
                "store": creds,
            }
        )
        directory(
            {
                "routing_key": "delete_principal",
                "principal_id": user_id,
                "store": store,
            }
        )
        return Message(message="User deleted successfully")

    return router
