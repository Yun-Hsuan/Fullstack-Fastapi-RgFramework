"""CONNECTOR_SPACE forwarder: edge_public <-> access."""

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
    """t_init: path-keyed peer for access routing keys."""
    policy = _link_module(
        "spaces/access/impl/authz_policy/access_superuser_check/"
        "access_superuser_check.py"
    )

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
