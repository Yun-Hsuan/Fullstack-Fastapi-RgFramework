"""CONNECTOR_SPACE: forward ASGI create_app to edge_login_route."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path
from typing import Any

_REPO = Path(__file__).resolve().parents[5]
_LOGIN = (
    _REPO
    / "spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route"
    / "edge_login_route.py"
)
_LIVE_ROUTING_KEYS: frozenset[str] = frozenset({"create_asgi_app"})


def _login_mod():
    name = "site_edge_login_route_asgi_via_conn"
    mod = sys.modules.get(name)
    if mod is not None:
        return mod
    spec = importlib.util.spec_from_file_location(name, _LOGIN)
    if spec is None or spec.loader is None:
        raise ImportError(str(_LOGIN))
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def create_asgi_app(**kwargs: Any) -> Any:
    return _login_mod().create_phase3a_app(**kwargs)


def dispatch(envelope: dict[str, Any]) -> dict[str, Any]:
    routing_key = envelope.get("routing_key")
    if routing_key is None or routing_key not in _LIVE_ROUTING_KEYS:
        raise RuntimeError("undeclared routing_key")
    return {"status": "ok"}
