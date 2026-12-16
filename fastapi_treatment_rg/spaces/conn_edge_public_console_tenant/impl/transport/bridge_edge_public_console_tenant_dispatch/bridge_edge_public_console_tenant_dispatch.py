"""CONNECTOR_SPACE: ack tenant SPA dist routing; Envelope status only."""

from __future__ import annotations

from typing import Any

_LIVE_ROUTING_KEYS: frozenset[str] = frozenset({"static_dist_rel"})


def dispatch(envelope: dict[str, Any]) -> dict[str, Any]:
    routing_key = envelope.get("routing_key")
    if routing_key is None or routing_key not in _LIVE_ROUTING_KEYS:
        raise RuntimeError("undeclared routing_key")
    return {"status": "ok"}
