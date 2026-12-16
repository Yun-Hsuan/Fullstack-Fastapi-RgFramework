"""Unit tests for bridge_substrate_edge_public_dispatch."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_substrate_edge_public/impl/transport"
    / "bridge_substrate_edge_public_dispatch"
    / "bridge_substrate_edge_public_dispatch.py"
)


def _load():
    spec = importlib.util.spec_from_file_location(
        "bridge_substrate_edge_public_dispatch", _IMPL
    )
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_create_asgi_app_callable():
    mod = _load()
    assert callable(mod.create_asgi_app)


def test_dispatch_create_asgi_app_ok():
    mod = _load()
    out = mod.dispatch({"routing_key": "create_asgi_app"})
    assert out == {"status": "ok"}
    assert "app" not in out


def test_undeclared_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({"routing_key": "__none__"})
