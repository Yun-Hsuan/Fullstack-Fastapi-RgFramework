"""Unit tests for access_tenant_scope."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.access.impl.authz_policy.access_tenant_scope.access_tenant_scope as access_tenant_scope_2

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
