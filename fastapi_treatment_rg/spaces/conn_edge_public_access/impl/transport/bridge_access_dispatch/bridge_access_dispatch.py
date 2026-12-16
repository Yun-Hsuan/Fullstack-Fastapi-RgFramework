"""CONNECTOR_SPACE forwarder: edge_public <-> access."""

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
    if routing_key != "require_superuser":
        raise ValueError(f"unknown routing_key: {routing_key}")
    mod = _load(
        "spaces/access/impl/authz_policy/access_superuser_check/"
        "access_superuser_check.py"
    )
    try:
        mod.require_superuser(
            is_superuser=payload["is_superuser"],
            is_active=payload["is_active"],
        )
        return {"ok": True}
    except mod.PrivilegeError as exc:
        return {"ok": False, "status_code": exc.status_code, "detail": exc.detail}
