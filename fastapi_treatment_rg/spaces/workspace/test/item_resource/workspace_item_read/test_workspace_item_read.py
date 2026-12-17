from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.workspace.impl.item_resource.workspace_item_list.workspace_item_list as workspace_item_list
import spaces.workspace.impl.item_resource.workspace_item_read.workspace_item_read as workspace_item_read

def test_read_gates():
    listing = workspace_item_list
    reader = workspace_item_read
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
