"""CONNECTOR_SPACE forwarder: fail-loud until live routing_keys exist."""

from __future__ import annotations

from typing import Any


def dispatch(payload: dict[str, Any]) -> dict[str, Any]:
    routing_key = payload["routing_key"]
    raise ValueError(f"unknown routing_key: {routing_key}")
