from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_edge_public_workspace.impl.transport.bridge_workspace_dispatch.bridge_workspace_dispatch as bridge_workspace_dispatch

def test_dispatch_new_store_and_create():
    mod = bridge_workspace_dispatch
    store = mod.dispatch({"routing_key": "new_store"})["store"]
    created = mod.dispatch(
        {
            "routing_key": "create_item",
            "store": store,
            "owner_id": "u1",
            "title": "Hello",
            "description": None,
        }
    )
    assert created["item"]["owner_id"] == "u1"
