from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    name = "site_" + path.stem
    spec = importlib.util.spec_from_file_location(name, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def test_write_and_cascade():
    listing = _load(
        "spaces/workspace/impl/item_resource/workspace_item_list/"
        "workspace_item_list.py"
    )
    writer = _load(
        "spaces/workspace/impl/item_resource/workspace_item_write/"
        "workspace_item_write.py"
    )
    store = listing.new_item_memory()
    item = writer.create_item(
        store, owner_id="u1", title="t", description="d"
    )
    assert item.owner_id == "u1"
    updated = writer.update_item(
        store,
        item_id=item.id,
        caller_id="u1",
        is_superuser=False,
        patch={"title": "n"},
    )
    assert updated.title == "n"
    writer.create_item(store, owner_id="u1", title="t2", description=None)
    assert writer.delete_by_owner(store, owner_id="u1") == 2
    assert store.by_id == {}
