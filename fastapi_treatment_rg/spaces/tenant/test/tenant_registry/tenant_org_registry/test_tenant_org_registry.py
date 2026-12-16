"""Unit tests for tenant_org_registry."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/tenant/impl/tenant_registry/tenant_org_registry"
        / "tenant_org_registry.py"
    )
    spec = importlib.util.spec_from_file_location("tenant_org_registry", path)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_get_default_tenant_id():
    mod = _mod()
    assert mod.get_default_tenant_id() == "default"
    assert mod.DEFAULT_TENANT_ID == "default"


def test_ensure_default_tenant_idempotent():
    mod = _mod()
    mod.ensure_default_tenant()
    mod.ensure_default_tenant()
    assert "default" in mod._ORG
    assert mod._ORG["default"]["id"] == "default"
