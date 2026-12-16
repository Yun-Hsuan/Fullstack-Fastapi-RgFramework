"""Unit tests for tenant_isolation_mode."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/tenant/impl/tenant_registry/tenant_isolation_mode"
        / "tenant_isolation_mode.py"
    )
    spec = importlib.util.spec_from_file_location("tenant_isolation_mode", path)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_default_returns_implicit_single():
    mod = _mod()
    assert mod.resolve_isolation_mode() == "IMPLICIT_SINGLE"


def test_unknown_configured_mode_raises():
    mod = _mod()
    mod._configured_mode = "RLS_SHARED_SCHEMA"
    with pytest.raises(RuntimeError, match="unknown isolation mode"):
        mod.resolve_isolation_mode()
