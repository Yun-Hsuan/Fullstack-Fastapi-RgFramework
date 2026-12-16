from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_dispatch_new_store_and_create():
    path = (
        _REPO
        / "spaces/conn_edge_public_workspace/impl/transport/"
        / "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
    )
    spec = importlib.util.spec_from_file_location("br_ws", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules["br_ws"] = mod
    spec.loader.exec_module(mod)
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
