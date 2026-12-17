"""Fail-closed unit tests for bridge_tenant_directory_dispatch."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import pytest

import spaces.conn_tenant_directory.impl.transport.bridge_tenant_directory_dispatch.bridge_tenant_directory_dispatch as bridge_tenant_directory_dispatch_2

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_tenant_directory/impl/transport/bridge_tenant_directory_dispatch"
    / "bridge_tenant_directory_dispatch.py"
)

def test_missing_routing_key_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({})

def test_no_domain_impl_substring():
    text = _IMPL.read_text(encoding="ascii")
    for frag in (
        "spaces/tenant/impl",
        "spaces/directory/impl",
        "spaces/identity/impl",
        "sqlalchemy",
        "alembic",
    ):
        assert frag not in text
