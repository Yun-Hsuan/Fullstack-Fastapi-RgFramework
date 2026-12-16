"""Fail-closed unit for public-edge-admin compose bridge."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch"
    / "bridge_edge_admin_dispatch.py"
)


def _load():
    spec = importlib.util.spec_from_file_location("bridge_edge_admin_dispatch", _IMPL)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_unknown_key_raises():
    mod = _load()
    with pytest.raises(ValueError, match="unknown routing_key"):
        mod.dispatch({"routing_key": "__none__"})
