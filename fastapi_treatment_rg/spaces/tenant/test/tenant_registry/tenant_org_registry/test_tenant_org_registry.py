"""Unit tests for tenant_org_registry."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.tenant.impl.tenant_registry.tenant_org_registry.tenant_org_registry as tenant_org_registry_2

def test_ensure_default_tenant_idempotent():
    mod = _mod()
    mod.ensure_default_tenant()
    mod.ensure_default_tenant()
    assert "default" in mod._ORG
    assert mod._ORG["default"]["id"] == "default"
