"""HTTP ADAPTER: /users/me* and /users/signup (tenant_surface)."""

from __future__ import annotations

from collections.abc import Generator
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, EmailStr
from sqlalchemy import Engine

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.conn_edge_public_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch
import spaces.conn_edge_public_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch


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
    return bridge_identity_dispatch


def _directory():
    return bridge_directory_dispatch


def build_users_tenant_router(
    store: Any,
    settings: Any,
    cred_store: Any = None,
    engine: Engine | None = None,
) -> APIRouter:
    if engine is None:
        engine = getattr(store, "_engine", None)
    if engine is None:
        raise RuntimeError("build_users_tenant_router requires engine")
    identity = bridge_identity_dispatch.dispatch
    directory = bridge_directory_dispatch.dispatch
    router = APIRouter(prefix="/users", tags=["users"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{getattr(settings, 'api_v1_str', '/api/v1')}/login/access-token"
    )
    creds = cred_store if cred_store is not None else store

    def get_uow() -> Generator[session_scope.UnitOfWork, None, None]:
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            try:
                yield uow
            except Exception:
                raise

    def get_current_user(
        token: str = Depends(oauth2),
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
    ) -> UserPublic:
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
            {
                "routing_key": "fetch_by_id",
                "principal_id": subject,
                "store": store,
                "uow": uow,
            }
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    def get_current_user_short(token: str = Depends(oauth2)) -> UserPublic:
        """Class B S1: short-TX auth; never request-scoped UoW Depends."""
        subject = identity(
            {
                "routing_key": "decode_access_token",
                "token": token,
                "secret": settings.secret_key,
            }
        )["subject"]
        if not subject:
            raise HTTPException(status_code=403, detail="Could not validate credentials")
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            principal = directory(
                {
                    "routing_key": "fetch_by_id",
                    "principal_id": subject,
                    "store": store,
                    "uow": uow,
                }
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
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
    ) -> UserPublic:
        patch = user_in.model_dump(exclude_unset=True)
        if "email" in patch and patch["email"]:
            existing = directory(
                {
                    "routing_key": "fetch_by_email",
                    "email": patch["email"],
                    "store": store,
                    "uow": uow,
                }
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
                "uow": uow,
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
                    "uow": uow,
                }
            )
        return UserPublic(**result["principal"])

    @router.patch("/me/password", response_model=Message)
    def update_password_me(
        body: UpdatePassword,
        current_user: UserPublic = Depends(get_current_user_short),
    ) -> Message:
        # S1 done; S2 verify + hash only while pool idle (no open request UoW).
        verified = identity(
            {
                "routing_key": "verify_current_password",
                "principal_id": current_user.id,
                "password": body.current_password,
                "store": creds,
                "engine": engine,
            }
        )["ok"]
        if not verified:
            raise HTTPException(status_code=400, detail="Incorrect password")
        if body.current_password == body.new_password:
            raise HTTPException(
                status_code=400,
                detail="New password cannot be the same as the current one",
            )
        hashed = identity(
            {
                "routing_key": "hash_password",
                "password": body.new_password,
            }
        )["hashed_password"]
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            identity(
                {
                    "routing_key": "set_password_hash",
                    "principal_id": current_user.id,
                    "hashed_password": hashed,
                    "store": creds,
                    "uow": uow,
                }
            )
        return Message(message="Password updated successfully")

    @router.delete("/me", response_model=Message)
    def delete_user_me(
        current_user: UserPublic = Depends(get_current_user),
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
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
                "uow": uow,
            }
        )
        directory(
            {
                "routing_key": "delete_principal",
                "principal_id": current_user.id,
                "store": store,
                "uow": uow,
            }
        )
        return Message(message="User deleted successfully")

    @router.post("/signup", response_model=UserPublic)
    def register_user(user_in: UserRegister) -> UserPublic:
        # Class B: S2 hash outside any UoW, then S3 one write UoW.
        hashed = identity(
            {
                "routing_key": "hash_password",
                "password": user_in.password,
            }
        )["hashed_password"]
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            existing = directory(
                {
                    "routing_key": "fetch_by_email",
                    "email": user_in.email,
                    "store": store,
                    "uow": uow,
                }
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
                    "uow": uow,
                }
            )
            if created["status"] == "conflict":
                raise HTTPException(
                    status_code=400,
                    detail="The user with this email already exists in the system",
                )
            identity(
                {
                    "routing_key": "upsert_credential",
                    "store": creds,
                    "principal_id": created["principal"]["id"],
                    "email": user_in.email,
                    "hashed_password": hashed,
                    "uow": uow,
                }
            )
        return UserPublic(**created["principal"])

    return router
