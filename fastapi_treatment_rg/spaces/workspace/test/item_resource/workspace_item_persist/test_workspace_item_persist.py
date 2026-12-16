"""Unit: SQL item persist against Postgres."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load_harness():
    path = _REPO / "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py"
    spec = importlib.util.spec_from_file_location("substrate_phase3e_harness", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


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
