"""Unit: SQL item persist against Postgres."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness

def _load_harness():
    return substrate_phase3e_harness
def test_create_list_delete_item():
    pg = _load_harness()

    _engine, _principals, _creds, items = pg.build_sql_stores()
    created = items.create(owner_id="owner-1", title="T", description=None)
    rows, count = items.list_rows(
        caller_id="owner-1", is_superuser=False, skip=0, limit=10
    )
    assert count == 1
    assert rows[0].id == created.id
    assert items.delete(created.id) is True
