"""CONNECTOR_SPACE: edge_public compose -> edge_admin router builders."""

from __future__ import annotations

from typing import Any

import spaces.edge_admin.impl.http_admin.edge_recover_html.edge_recover_html as recover
import spaces.edge_admin.impl.http_admin.edge_users_admin.edge_users_admin as users

def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for admin router builders."""
    def build_users_admin_router(payload: dict[str, Any]) -> dict[str, Any]:
        router = users.build_users_admin_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
            item_store=payload.get("item_store"),
            cred_store=payload.get("cred_store"),
            engine=payload.get("engine"),
        )
        return {"router": router}

    def build_recover_html_router(payload: dict[str, Any]) -> dict[str, Any]:
        router = recover.build_recover_html_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
            engine=payload.get("engine"),
        )
        return {"router": router}

    return {
        "build_users_admin_router": build_users_admin_router,
        "build_recover_html_router": build_recover_html_router,
    }

_ROUTES = _bind()

def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    handler = _ROUTES.get(routing_key)
    if handler is None:
        raise ValueError(f"unknown routing_key: {routing_key}")
    return handler(payload)
