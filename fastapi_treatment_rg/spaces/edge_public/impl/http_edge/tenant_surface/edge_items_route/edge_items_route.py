"""HTTP ADAPTER: /items CRUD (tenant_surface) baseline items.py parity."""

from __future__ import annotations

from collections.abc import Generator
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, Field
from sqlalchemy import Engine

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.conn_edge_public_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch
import spaces.conn_edge_public_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch
import spaces.conn_edge_public_workspace.impl.transport.bridge_workspace_dispatch.bridge_workspace_dispatch as bridge_workspace_dispatch

class UserPublic(BaseModel):
    id: str
    email: str
    is_active: bool
    is_superuser: bool
    full_name: str | None = None

class ItemCreate(BaseModel):
    title: str = Field(min_length=1, max_length=255)
    description: str | None = Field(default=None, max_length=255)

class ItemUpdate(BaseModel):
    title: str | None = Field(default=None, min_length=1, max_length=255)
    description: str | None = Field(default=None, max_length=255)

class ItemPublic(BaseModel):
    id: str
    title: str
    description: str | None = None
    owner_id: str
    created_at: str | None = None

class ItemsPublic(BaseModel):
    data: list[ItemPublic]
    count: int

class Message(BaseModel):
    message: str

def build_items_router(
    item_store: Any, user_store: Any, settings: Any, engine: Engine | None = None
) -> APIRouter:
    if engine is None:
        engine = getattr(item_store, "_engine", None)
    if engine is None:
        raise RuntimeError("build_items_router requires engine")
    identity = bridge_identity_dispatch.dispatch
    directory = bridge_directory_dispatch.dispatch
    workspace = bridge_workspace_dispatch.dispatch
    router = APIRouter(prefix="/items", tags=["items"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{getattr(settings, 'api_v1_str', '/api/v1')}/login/access-token"
    )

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
                "store": user_store,
                "uow": uow,
            }
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    @router.get("/", response_model=ItemsPublic)
    def read_items(
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
        current_user: UserPublic = Depends(get_current_user),
        skip: int = 0,
        limit: int = 100,
    ) -> ItemsPublic:
        listed = workspace(
            {
                "routing_key": "list_items",
                "store": item_store,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
                "skip": skip,
                "limit": limit,
                "uow": uow,
            }
        )
        return ItemsPublic(
            data=[ItemPublic(**row) for row in listed["data"]],
            count=listed["count"],
        )

    @router.get("/{id}", response_model=ItemPublic)
    def read_item(
        id: str,
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
        current_user: UserPublic = Depends(get_current_user),
    ) -> ItemPublic:
        result = workspace(
            {
                "routing_key": "read_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
                "uow": uow,
            }
        )
        if result["status"] == "not_found":
            raise HTTPException(status_code=404, detail="Item not found")
        if result["status"] == "forbidden":
            raise HTTPException(status_code=403, detail="Not enough permissions")
        return ItemPublic(**result["item"])

    @router.post("/", response_model=ItemPublic)
    def create_item(
        item_in: ItemCreate,
        current_user: UserPublic = Depends(get_current_user),
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
    ) -> ItemPublic:
        created = workspace(
            {
                "routing_key": "create_item",
                "store": item_store,
                "owner_id": current_user.id,
                "title": item_in.title,
                "description": item_in.description,
                "uow": uow,
            }
        )
        return ItemPublic(**created["item"])

    @router.put("/{id}", response_model=ItemPublic)
    def update_item(
        id: str,
        item_in: ItemUpdate,
        current_user: UserPublic = Depends(get_current_user),
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
    ) -> ItemPublic:
        result = workspace(
            {
                "routing_key": "update_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
                "patch": item_in.model_dump(exclude_unset=True),
                "uow": uow,
            }
        )
        if result["status"] == "not_found":
            raise HTTPException(status_code=404, detail="Item not found")
        if result["status"] == "forbidden":
            raise HTTPException(status_code=403, detail="Not enough permissions")
        return ItemPublic(**result["item"])

    @router.delete("/{id}", response_model=Message)
    def delete_item(
        id: str,
        uow: session_scope.UnitOfWork = Depends(get_uow, scope="function"),
        current_user: UserPublic = Depends(get_current_user),
    ) -> Message:
        result = workspace(
            {
                "routing_key": "delete_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
                "uow": uow,
            }
        )
        if result["status"] == "not_found":
            raise HTTPException(status_code=404, detail="Item not found")
        if result["status"] == "forbidden":
            raise HTTPException(status_code=403, detail="Not enough permissions")
        return Message(message="Item deleted successfully")

    return router
