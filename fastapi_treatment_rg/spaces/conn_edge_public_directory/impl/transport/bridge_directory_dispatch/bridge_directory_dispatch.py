"""CONNECTOR_SPACE forwarder: edge_public <-> directory."""

from __future__ import annotations

from typing import Any

import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as fetch
import spaces.directory.impl.principal_dir.directory_principal_list.directory_principal_list as listing
import spaces.directory.impl.principal_dir.directory_principal_persist.directory_principal_persist as persist
import spaces.directory.impl.principal_dir.directory_principal_write.directory_principal_write as write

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
    def new_store(payload: dict[str, Any]) -> dict[str, Any]:
        return {"store": persist.new_principal_store(payload.get("engine"))}

    def fetch_by_email(payload: dict[str, Any]) -> dict[str, Any]:
        row = fetch.fetch_by_email(
            payload["email"], payload["store"], uow=payload.get("uow")
        )
        return {"principal": None if row is None else _public(row)}

    def fetch_by_id(payload: dict[str, Any]) -> dict[str, Any]:
        row = fetch.fetch_by_id(
            payload["principal_id"], payload["store"], uow=payload.get("uow")
        )
        return {"principal": None if row is None else _public(row)}

    def list_principals(payload: dict[str, Any]) -> dict[str, Any]:
        rows, count = listing.list_principals(
            payload["store"],
            skip=payload.get("skip", 0),
            limit=payload.get("limit", 100),
            uow=payload.get("uow"),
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
            uow=payload.get("uow"),
        )
        if result == "conflict":
            return {"status": "conflict", "principal": None}
        return {"status": "ok", "principal": _public(result)}

    def update_principal(payload: dict[str, Any]) -> dict[str, Any]:
        result = write.update_principal(
            payload["store"],
            payload["principal_id"],
            payload.get("patch", {}),
            uow=payload.get("uow"),
        )
        if result == "not_found":
            return {"status": "not_found", "principal": None}
        if result == "conflict":
            return {"status": "conflict", "principal": None}
        return {"status": "ok", "principal": _public(result)}

    def delete_principal(payload: dict[str, Any]) -> dict[str, Any]:
        ok = write.delete_principal(
            payload["store"], payload["principal_id"], uow=payload.get("uow")
        )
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
