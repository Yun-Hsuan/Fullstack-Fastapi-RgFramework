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


def test_read_gates():
    listing = _load(
        "spaces/workspace/impl/item_resource/workspace_item_list/"
        "workspace_item_list.py"
    )
    reader = _load(
        "spaces/workspace/impl/item_resource/workspace_item_read/"
        "workspace_item_read.py"
    )
    store = listing.new_item_memory()
    item = store.create(owner_id="u1", title="t", description=None)
    assert reader.read_item(
        store, item_id=item.id, caller_id="u1", is_superuser=False
    ).title == "t"
    assert (
        reader.read_item(
            store, item_id=item.id, caller_id="u2", is_superuser=False
        )
        == "forbidden"
    )
    assert (
        reader.read_item(
            store, item_id="missing", caller_id="u1", is_superuser=True
        )
        == "not_found"
    )
