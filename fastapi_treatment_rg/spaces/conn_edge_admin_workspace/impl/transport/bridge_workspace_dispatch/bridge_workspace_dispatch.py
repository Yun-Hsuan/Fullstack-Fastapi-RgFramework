"""CONNECTOR_SPACE forwarder: edge_public <-> workspace."""

from __future__ import annotations

import importlib.util
from pathlib import Path
from typing import Any

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    name = "site_" + path.stem
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(rel)
    mod = importlib.util.module_from_spec(spec)
    import sys

    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def _public(row: Any) -> dict[str, Any]:
    return {
        "id": row.id,
        "title": row.title,
        "description": row.description,
        "owner_id": row.owner_id,
        "created_at": row.created_at.isoformat() if row.created_at else None,
    }


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    listing = _load(
        "spaces/workspace/impl/item_resource/workspace_item_list/"
        "workspace_item_list.py"
    )
    if routing_key == "new_store":
        persist = _load(
            "spaces/workspace/impl/item_resource/workspace_item_persist/"
            "workspace_item_persist.py"
        )
        return {"store": persist.new_item_store(payload.get("engine"))}
    if routing_key == "list_items":
        rows, count = listing.list_items(
            payload["store"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            skip=payload.get("skip", 0),
            limit=payload.get("limit", 100),
        )
        return {"data": [_public(r) for r in rows], "count": count}
    reader = _load(
        "spaces/workspace/impl/item_resource/workspace_item_read/"
        "workspace_item_read.py"
    )
    if routing_key == "read_item":
        result = reader.read_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
        )
        if result in ("not_found", "forbidden"):
            return {"status": result, "item": None}
        return {"status": "ok", "item": _public(result)}
    writer = _load(
        "spaces/workspace/impl/item_resource/workspace_item_write/"
        "workspace_item_write.py"
    )
    if routing_key == "create_item":
        item = writer.create_item(
            payload["store"],
            owner_id=payload["owner_id"],
            title=payload["title"],
            description=payload.get("description"),
        )
        return {"item": _public(item)}
    if routing_key == "update_item":
        result = writer.update_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
            patch=payload.get("patch", {}),
        )
        if result in ("not_found", "forbidden"):
            return {"status": result, "item": None}
        return {"status": "ok", "item": _public(result)}
    if routing_key == "delete_item":
        result = writer.delete_item(
            payload["store"],
            item_id=payload["item_id"],
            caller_id=payload["caller_id"],
            is_superuser=payload["is_superuser"],
        )
        return {"status": result}
    if routing_key == "delete_by_owner":
        n = writer.delete_by_owner(payload["store"], owner_id=payload["owner_id"])
        return {"deleted_count": n}
    raise ValueError(f"unknown routing_key: {routing_key}")
