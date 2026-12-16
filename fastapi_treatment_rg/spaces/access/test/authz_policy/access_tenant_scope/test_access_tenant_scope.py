"""Unit tests for access_tenant_scope."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/access/impl/authz_policy/access_tenant_scope"
        / "access_tenant_scope.py"
    )
    spec = importlib.util.spec_from_file_location("access_tenant_scope", path)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_none_and_default_ok_under_implicit_single():
    mod = _mod()
    mod.assert_same_tenant(None, "default", mode="IMPLICIT_SINGLE")


def test_equal_scopes_ok():
    mod = _mod()
    mod.assert_same_tenant("a", "a", mode="IMPLICIT_SINGLE")


def test_differ_raises_permission_error():
    mod = _mod()
    with pytest.raises(PermissionError, match="cross-tenant deny"):
        mod.assert_same_tenant("a", "b", mode="IMPLICIT_SINGLE")


def test_bad_mode_raises():
    mod = _mod()
    with pytest.raises(RuntimeError, match="unknown isolation mode"):
        mod.assert_same_tenant("a", "a", mode="RLS_SHARED_SCHEMA")
