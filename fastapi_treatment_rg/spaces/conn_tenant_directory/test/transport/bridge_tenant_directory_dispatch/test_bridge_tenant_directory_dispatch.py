"""Fail-closed unit tests for bridge_tenant_directory_dispatch."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_tenant_directory/impl/transport/bridge_tenant_directory_dispatch"
    / "bridge_tenant_directory_dispatch.py"
)


def _load():
    spec = importlib.util.spec_from_file_location("bridge_tenant_directory_dispatch", _IMPL)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_undeclared_routing_key_raises():
    mod = _load()
    with pytest.raises(RuntimeError, match="undeclared routing_key"):
        mod.dispatch({"routing_key": "__none__"})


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
