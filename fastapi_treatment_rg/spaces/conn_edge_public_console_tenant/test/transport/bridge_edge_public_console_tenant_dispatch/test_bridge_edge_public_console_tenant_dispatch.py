"""Unit tests for bridge_edge_public_console_tenant_dispatch."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_edge_public_console_tenant/impl/transport"
    / "bridge_edge_public_console_tenant_dispatch"
    / "bridge_edge_public_console_tenant_dispatch.py"
)


def _load():
    spec = importlib.util.spec_from_file_location(
        "bridge_edge_public_console_tenant_dispatch", _IMPL
    )
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_static_dist_rel_ok():
    mod = _load()
    out = mod.dispatch({"routing_key": "static_dist_rel"})
    assert out == {"status": "ok"}
    assert "dist_rel" not in out


def test_undeclared_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({"routing_key": "__none__"})
