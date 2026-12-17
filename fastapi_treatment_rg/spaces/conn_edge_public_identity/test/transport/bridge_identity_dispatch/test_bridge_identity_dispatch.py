"""Connector forwarder smoke test."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_edge_public_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch

def test_dispatch_mint():
    mod = bridge_identity_dispatch
    out = mod.dispatch(
        {"routing_key": "mint_access_token", "subject": "1", "expires_minutes": 5, "secret": "s"}
    )
    assert "access_token" in out
