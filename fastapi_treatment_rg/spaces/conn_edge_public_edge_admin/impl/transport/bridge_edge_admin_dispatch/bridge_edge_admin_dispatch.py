"""CONNECTOR_SPACE: edge_public compose -> edge_admin router builders."""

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


def _bind() -> dict[str, Any]:
    """t_init: path-keyed peers for admin router builders."""
    users = _link_module(
        "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
    )
    recover = _link_module(
        "spaces/edge_admin/impl/http_admin/edge_recover_html/"
        "edge_recover_html.py"
    )

    def build_users_admin_router(payload: dict[str, Any]) -> dict[str, Any]:
        router = users.build_users_admin_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
            item_store=payload.get("item_store"),
            cred_store=payload.get("cred_store"),
        )
        return {"router": router}

    def build_recover_html_router(payload: dict[str, Any]) -> dict[str, Any]:
        router = recover.build_recover_html_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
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
