"""CONNECTOR_SPACE: forward ASGI create_app to edge_login_route."""

from __future__ import annotations

from typing import Any

import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as edge_login_route

_LIVE_ROUTING_KEYS: frozenset[str] = frozenset({"create_asgi_app"})


def _login_mod():
    return edge_login_route


def create_asgi_app(**kwargs: Any) -> Any:
    return _login_mod().create_phase3a_app(**kwargs)


def dispatch(envelope: dict[str, Any]) -> dict[str, Any]:
    routing_key = envelope.get("routing_key")
    if routing_key is None or routing_key not in _LIVE_ROUTING_KEYS:
        raise RuntimeError("undeclared routing_key")
    return {"status": "ok"}
