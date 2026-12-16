"""CONNECTOR_SPACE forwarder: edge_public <-> directory."""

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
        "email": row.email,
        "is_active": row.is_active,
        "is_superuser": row.is_superuser,
        "full_name": row.full_name,
    }


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    fetch = _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
    if routing_key == "new_store":
        persist = _load(
            "spaces/directory/impl/principal_dir/directory_principal_persist/"
            "directory_principal_persist.py"
        )
        return {"store": persist.new_principal_store(payload.get("engine"))}
    if routing_key == "fetch_by_email":
        row = fetch.fetch_by_email(payload["email"], payload["store"])
        return {"principal": None if row is None else _public(row)}
    if routing_key == "fetch_by_id":
        row = fetch.fetch_by_id(payload["principal_id"], payload["store"])
        return {"principal": None if row is None else _public(row)}
    if routing_key == "list_principals":
        listing = _load(
            "spaces/directory/impl/principal_dir/directory_principal_list/"
            "directory_principal_list.py"
        )
        rows, count = listing.list_principals(
            payload["store"],
            skip=payload.get("skip", 0),
            limit=payload.get("limit", 100),
        )
        return {"data": [_public(r) for r in rows], "count": count}
    write = _load(
        "spaces/directory/impl/principal_dir/directory_principal_write/"
        "directory_principal_write.py"
    )
    if routing_key == "create_principal":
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
    if routing_key == "update_principal":
        result = write.update_principal(
            payload["store"], payload["principal_id"], payload.get("patch", {})
        )
        if result == "not_found":
            return {"status": "not_found", "principal": None}
        if result == "conflict":
            return {"status": "conflict", "principal": None}
        return {"status": "ok", "principal": _public(result)}
    if routing_key == "delete_principal":
        ok = write.delete_principal(payload["store"], payload["principal_id"])
        return {"ok": ok}
    raise ValueError(f"unknown routing_key: {routing_key}")
