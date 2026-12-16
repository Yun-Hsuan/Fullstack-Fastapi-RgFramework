"""Fail-closed unit tests for bridge_identity_notify_dispatch."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_identity_notify/impl/transport/bridge_identity_notify_dispatch"
    / "bridge_identity_notify_dispatch.py"
)


def _load():
    spec = importlib.util.spec_from_file_location("bridge_identity_notify_dispatch", _IMPL)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_unknown_routing_key_raises():
    mod = _load()
    with pytest.raises(ValueError, match="unknown routing_key"):
        mod.dispatch({"routing_key": "__none__"})


def test_no_domain_impl_substring():
    text = _IMPL.read_text(encoding="ascii")
    for frag in (
        "spaces/identity/impl",
        "spaces/directory/impl",
        "spaces/notify/impl",
        "spaces/access/impl",
        "spaces/audit/impl",
        "spaces/workspace/impl",
    ):
        assert frag not in text
