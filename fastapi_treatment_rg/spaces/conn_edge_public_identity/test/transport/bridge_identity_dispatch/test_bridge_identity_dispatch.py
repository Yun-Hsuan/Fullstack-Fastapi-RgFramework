"""Connector forwarder smoke test."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_dispatch_mint():
    path = (
        _REPO
        / "spaces/conn_edge_public_identity/impl/transport/"
        / "bridge_identity_dispatch/bridge_identity_dispatch.py"
    )
    spec = importlib.util.spec_from_file_location("br", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    out = mod.dispatch(
        {"routing_key": "mint_access_token", "subject": "1", "expires_minutes": 5, "secret": "s"}
    )
    assert "access_token" in out
