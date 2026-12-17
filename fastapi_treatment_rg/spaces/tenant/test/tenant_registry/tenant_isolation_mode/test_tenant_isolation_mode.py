"""Unit tests for tenant_isolation_mode."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.tenant.impl.tenant_registry.tenant_isolation_mode.tenant_isolation_mode as tenant_isolation_mode_2

def test_unknown_configured_mode_raises():
    mod = _mod()
    mod._configured_mode = "RLS_SHARED_SCHEMA"
    with pytest.raises(RuntimeError, match="unknown isolation mode"):
        mod.resolve_isolation_mode()
