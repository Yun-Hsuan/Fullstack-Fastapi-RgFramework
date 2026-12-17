"""Unit tests for tenant_member_bind."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.tenant.impl.tenant_registry.tenant_member_bind.tenant_member_bind as tenant_member_bind_2

def test_empty_principal_raises():
    mod = _mod()
    with pytest.raises(ValueError, match="empty principal_id"):
        mod.resolve_tenant_scope("")
