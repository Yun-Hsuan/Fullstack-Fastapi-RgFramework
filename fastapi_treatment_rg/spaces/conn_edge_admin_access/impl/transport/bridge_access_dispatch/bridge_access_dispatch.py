"""CONNECTOR_SPACE forwarder: edge_public <-> access."""

from __future__ import annotations

from typing import Any

import spaces.access.impl.authz_policy.access_superuser_check.access_superuser_check as policy

def _bind() -> dict[str, Any]:
    """t_init: path-keyed peer for access routing keys."""
    def require_superuser(payload: dict[str, Any]) -> dict[str, Any]:
        try:
            policy.require_superuser(
                is_superuser=payload["is_superuser"],
                is_active=payload["is_active"],
            )
            return {"ok": True}
        except policy.PrivilegeError as exc:
            return {
                "ok": False,
                "status_code": exc.status_code,
                "detail": exc.detail,
            }

    return {"require_superuser": require_superuser}

_ROUTES = _bind()

def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
