"""Isolation-mode PORT: live token IMPLICIT_SINGLE only."""

from __future__ import annotations

_LIVE_MODE = "IMPLICIT_SINGLE"
_configured_mode = _LIVE_MODE


def resolve_isolation_mode() -> str:
    if _configured_mode != _LIVE_MODE:
        raise RuntimeError(f"unknown isolation mode: {_configured_mode}")
    return _LIVE_MODE
