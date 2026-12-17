"""Unit tests for bridge_edge_public_console_tenant_dispatch."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.conn_edge_public_console_tenant.impl.transport.bridge_edge_public_console_tenant_dispatch.bridge_edge_public_console_tenant_dispatch as bridge_edge_public_console_tenant_dispatch_2

def test_undeclared_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({"routing_key": "__none__"})
