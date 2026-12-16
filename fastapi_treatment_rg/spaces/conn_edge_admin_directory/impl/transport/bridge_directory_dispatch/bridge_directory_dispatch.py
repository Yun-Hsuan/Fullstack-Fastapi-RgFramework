"""CONNECTOR_SPACE forwarder: edge_public <-> directory."""

from __future__ import annotations

import importlib.util
import sys
import threading
from pathlib import Path
from typing import Any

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


def _public(row: Any) -> dict[str, Any]:
    return {
        "id": row.id,
        "email": row.email,
        "is_active": row.is_active,
        "is_superuser": row.is_superuser,
        "full_name": row.full_name,
    }


def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for directory routing keys."""
    fetch = _link_module(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
    persist = _link_module(
        "spaces/directory/impl/principal_dir/directory_principal_persist/"
        "directory_principal_persist.py"
    )
    listing = _link_module(
        "spaces/directory/impl/principal_dir/directory_principal_list/"
        "directory_principal_list.py"
    )
    write = _link_module(
        "spaces/directory/impl/principal_dir/directory_principal_write/"
        "directory_principal_write.py"
    )

    def new_store(payload: dict[str, Any]) -> dict[str, Any]:
        return {"store": persist.new_principal_store(payload.get("engine"))}

    def fetch_by_email(payload: dict[str, Any]) -> dict[str, Any]:
        row = fetch.fetch_by_email(payload["email"], payload["store"])
        return {"principal": None if row is None else _public(row)}

    def fetch_by_id(payload: dict[str, Any]) -> dict[str, Any]:
        row = fetch.fetch_by_id(payload["principal_id"], payload["store"])
        return {"principal": None if row is None else _public(row)}

    def list_principals(payload: dict[str, Any]) -> dict[str, Any]:
        rows, count = listing.list_principals(
            payload["store"],
            skip=payload.get("skip", 0),
            limit=payload.get("limit", 100),
        )
        return {"data": [_public(row) for row in rows], "count": count}

    def create_principal(payload: dict[str, Any]) -> dict[str, Any]:
        result = write.create_principal(
            payload["store"],
            email=payload["email"],
            full_name=payload.get("full_name"),
            is_active=payload.get("is_active", True),
            is_superuser=payload.get("is_superuser", False),
            hashed_password=payload["hashed_password"],
            principal_id=payload.get("principal_id"),
        )
        if result == "conflict":
            return {"status": "conflict", "principal": None}
        return {"status": "ok", "principal": _public(result)}

    def update_principal(payload: dict[str, Any]) -> dict[str, Any]:
        result = write.update_principal(
            payload["store"], payload["principal_id"], payload.get("patch", {})
        )
        if result == "not_found":
            return {"status": "not_found", "principal": None}
        if result == "conflict":
            return {"status": "conflict", "principal": None}
        return {"status": "ok", "principal": _public(result)}

    def delete_principal(payload: dict[str, Any]) -> dict[str, Any]:
        ok = write.delete_principal(payload["store"], payload["principal_id"])
        return {"ok": ok}

    return {
        "new_store": new_store,
        "fetch_by_email": fetch_by_email,
        "fetch_by_id": fetch_by_id,
        "list_principals": list_principals,
        "create_principal": create_principal,
        "update_principal": update_principal,
        "delete_principal": delete_principal,
    }


_ROUTES = _bind()


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
