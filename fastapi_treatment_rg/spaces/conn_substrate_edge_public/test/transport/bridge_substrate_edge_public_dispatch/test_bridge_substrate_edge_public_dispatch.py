"""Unit tests for bridge_substrate_edge_public_dispatch."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.conn_substrate_edge_public.impl.transport.bridge_substrate_edge_public_dispatch.bridge_substrate_edge_public_dispatch as bridge_substrate_edge_public_dispatch_2

def test_dispatch_create_asgi_app_ok():
    mod = _load()
    out = mod.dispatch({"routing_key": "create_asgi_app"})
    assert out == {"status": "ok"}
    assert "app" not in out

def test_undeclared_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({"routing_key": "__none__"})
