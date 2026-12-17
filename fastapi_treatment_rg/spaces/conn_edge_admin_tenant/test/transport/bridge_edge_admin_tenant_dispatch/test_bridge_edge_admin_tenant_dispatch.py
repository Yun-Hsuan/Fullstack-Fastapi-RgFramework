"""Fail-closed unit tests for bridge_edge_admin_tenant_dispatch."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import pytest

import spaces.conn_edge_admin_tenant.impl.transport.bridge_edge_admin_tenant_dispatch.bridge_edge_admin_tenant_dispatch as bridge_edge_admin_tenant_dispatch_2

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_edge_admin_tenant/impl/transport/bridge_edge_admin_tenant_dispatch"
    / "bridge_edge_admin_tenant_dispatch.py"
)

def test_missing_routing_key_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({})

def test_no_domain_impl_substring():
    text = _IMPL.read_text(encoding="ascii")
    for frag in (
        "spaces/tenant/impl",
        "spaces/edge_admin/impl",
        "spaces/directory/impl",
        "sqlalchemy",
        "alembic",
    ):
        assert frag not in text
