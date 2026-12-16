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


def test_list_owner_vs_superuser():
    mod = _load(
        "spaces/workspace/impl/item_resource/workspace_item_list/"
        "workspace_item_list.py"
    )
    store = mod.new_item_memory()
    store.create(owner_id="u1", title="a", description=None)
    store.create(owner_id="u2", title="b", description=None)
    owned, c1 = mod.list_items(store, caller_id="u1", is_superuser=False)
    assert c1 == 1 and owned[0].title == "a"
    all_rows, c2 = mod.list_items(store, caller_id="u1", is_superuser=True)
    assert c2 == 2 and len(all_rows) == 2
