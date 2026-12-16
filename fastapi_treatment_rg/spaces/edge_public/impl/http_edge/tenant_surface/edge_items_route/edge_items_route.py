"""HTTP ADAPTER: /items CRUD (tenant_surface) baseline items.py parity."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

from fastapi import APIRouter, Depends, HTTPException
from fastapi.security import OAuth2PasswordBearer
from pydantic import BaseModel, Field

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


def _workspace():
    return _link_module(
        "spaces/conn_edge_public_workspace/impl/transport/"
        "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
    )


def build_items_router(
    item_store: Any, user_store: Any, settings: Any
) -> APIRouter:
    identity = _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    ).dispatch
    directory = _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    ).dispatch
    workspace = _link_module(
        "spaces/conn_edge_public_workspace/impl/transport/"
        "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
    ).dispatch
    router = APIRouter(prefix="/items", tags=["items"])
    oauth2 = OAuth2PasswordBearer(
        tokenUrl=f"{getattr(settings, 'api_v1_str', '/api/v1')}/login/access-token"
    )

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
            {"routing_key": "fetch_by_id", "principal_id": subject, "store": user_store}
        )["principal"]
        if principal is None:
            raise HTTPException(status_code=404, detail="User not found")
        if not principal["is_active"]:
            raise HTTPException(status_code=400, detail="Inactive user")
        return UserPublic(**principal)

    @router.get("/", response_model=ItemsPublic)
    def read_items(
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
            }
        )
        return ItemsPublic(
            data=[ItemPublic(**row) for row in listed["data"]],
            count=listed["count"],
        )

    @router.get("/{id}", response_model=ItemPublic)
    def read_item(
        id: str,
        current_user: UserPublic = Depends(get_current_user),
    ) -> ItemPublic:
        result = workspace(
            {
                "routing_key": "read_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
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
    ) -> ItemPublic:
        created = workspace(
            {
                "routing_key": "create_item",
                "store": item_store,
                "owner_id": current_user.id,
                "title": item_in.title,
                "description": item_in.description,
            }
        )
        return ItemPublic(**created["item"])

    @router.put("/{id}", response_model=ItemPublic)
    def update_item(
        id: str,
        item_in: ItemUpdate,
        current_user: UserPublic = Depends(get_current_user),
    ) -> ItemPublic:
        result = workspace(
            {
                "routing_key": "update_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
                "patch": item_in.model_dump(exclude_unset=True),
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
        current_user: UserPublic = Depends(get_current_user),
    ) -> Message:
        result = workspace(
            {
                "routing_key": "delete_item",
                "store": item_store,
                "item_id": id,
                "caller_id": current_user.id,
                "is_superuser": current_user.is_superuser,
            }
        )
        if result["status"] == "not_found":
            raise HTTPException(status_code=404, detail="Item not found")
        if result["status"] == "forbidden":
            raise HTTPException(status_code=403, detail="Not enough permissions")
        return Message(message="Item deleted successfully")

    return router
