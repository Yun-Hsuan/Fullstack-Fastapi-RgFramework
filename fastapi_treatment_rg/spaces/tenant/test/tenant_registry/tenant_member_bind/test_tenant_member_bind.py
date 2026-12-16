"""Unit tests for tenant_member_bind."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/tenant/impl/tenant_registry/tenant_member_bind"
        / "tenant_member_bind.py"
    )
    spec = importlib.util.spec_from_file_location("tenant_member_bind", path)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_resolve_tenant_scope_default():
    mod = _mod()
    assert mod.resolve_tenant_scope("any-id") == "default"


def test_empty_principal_raises():
    mod = _mod()
    with pytest.raises(ValueError, match="empty principal_id"):
        mod.resolve_tenant_scope("")
