"""CONNECTOR_SPACE forwarder: edge_public <-> workspace."""

from __future__ import annotations

from typing import Any

import spaces.workspace.impl.item_resource.workspace_item_list.workspace_item_list as listing
import spaces.workspace.impl.item_resource.workspace_item_persist.workspace_item_persist as persist
import spaces.workspace.impl.item_resource.workspace_item_read.workspace_item_read as reader
import spaces.workspace.impl.item_resource.workspace_item_write.workspace_item_write as writer

def _public(row: Any) -> dict[str, Any]:
    return {
        "id": row.id,
        "title": row.title,
        "description": row.description,
        "owner_id": row.owner_id,
        "created_at": row.created_at.isoformat() if row.created_at else None,
    }

def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for workspace routing keys."""
    def new_store(payload: dict[str, Any]) -> dict[str, Any]:
        return {"store": persist.new_item_store(payload.get("engine"))}

    def list_items(payload: dict[str, Any]) -> dict[str, Any]:
        rows, count = listing.list_items(
            payload["store"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            skip=payload.get("skip", 0),
            limit=payload.get("limit", 100),
            uow=payload.get("uow"),
        )
        return {"data": [_public(row) for row in rows], "count": count}

    def read_item(payload: dict[str, Any]) -> dict[str, Any]:
        result = reader.read_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            uow=payload.get("uow"),
        )
        if result in ("not_found", "forbidden"):
            return {"status": result, "item": None}
        return {"status": "ok", "item": _public(result)}

    def create_item(payload: dict[str, Any]) -> dict[str, Any]:
        item = writer.create_item(
            payload["store"],
            owner_id=payload["owner_id"],
            title=payload["title"],
            description=payload.get("description"),
            uow=payload.get("uow"),
        )
        return {"item": _public(item)}

    def update_item(payload: dict[str, Any]) -> dict[str, Any]:
        result = writer.update_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            patch=payload.get("patch", {}),
            uow=payload.get("uow"),
        )
        if result in ("not_found", "forbidden"):
            return {"status": result, "item": None}
        return {"status": "ok", "item": _public(result)}

    def delete_item(payload: dict[str, Any]) -> dict[str, Any]:
        result = writer.delete_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            uow=payload.get("uow"),
        )
        return {"status": result}

    def delete_by_owner(payload: dict[str, Any]) -> dict[str, Any]:
        deleted = writer.delete_by_owner(
            payload["store"], owner_id=payload["owner_id"], uow=payload.get("uow")
        )
        return {"deleted_count": deleted}

    return {
        "new_store": new_store,
        "list_items": list_items,
        "read_item": read_item,
        "create_item": create_item,
        "update_item": update_item,
        "delete_item": delete_item,
        "delete_by_owner": delete_by_owner,
    }

_ROUTES = _bind()

def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
