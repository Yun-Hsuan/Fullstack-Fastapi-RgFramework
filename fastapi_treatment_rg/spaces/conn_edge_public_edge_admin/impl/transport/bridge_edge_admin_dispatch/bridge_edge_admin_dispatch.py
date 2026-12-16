"""CONNECTOR_SPACE: edge_public compose -> edge_admin router builders."""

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


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    if routing_key == "build_users_admin_router":
        mod = _load(
            "spaces/edge_admin/impl/http_admin/edge_users_admin/"
            "edge_users_admin.py"
        )
        router = mod.build_users_admin_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
            item_store=payload.get("item_store"),
            cred_store=payload.get("cred_store"),
        )
        return {"router": router}
    if routing_key == "build_recover_html_router":
        mod = _load(
            "spaces/edge_admin/impl/http_admin/edge_recover_html/"
            "edge_recover_html.py"
        )
        router = mod.build_recover_html_router(
            payload["store"],
            payload["settings"],
            payload.get("mail_sink"),
        )
        return {"router": router}
    raise ValueError(f"unknown routing_key: {routing_key}")
