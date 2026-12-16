"""In-memory tenant org registry; DEFAULT_TENANT_ID only this Part."""

from __future__ import annotations

from typing import Any

DEFAULT_TENANT_ID = "default"

_ORG: dict[str, dict[str, Any]] = {}


def get_default_tenant_id() -> str:
    return DEFAULT_TENANT_ID


def ensure_default_tenant() -> None:
    if DEFAULT_TENANT_ID not in _ORG:
        _ORG[DEFAULT_TENANT_ID] = {"id": DEFAULT_TENANT_ID}
