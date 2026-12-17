from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.workspace.impl.item_resource.workspace_item_list.workspace_item_list as workspace_item_list
import spaces.workspace.impl.item_resource.workspace_item_write.workspace_item_write as workspace_item_write

def test_write_and_cascade():
    listing = workspace_item_list
    writer = workspace_item_write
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
