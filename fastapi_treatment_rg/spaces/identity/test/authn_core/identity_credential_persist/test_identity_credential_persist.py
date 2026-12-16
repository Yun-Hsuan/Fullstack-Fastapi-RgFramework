"""Unit: SQL credential persist against Postgres."""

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


def test_upsert_and_get_credential():
    pg = _load_harness()

    _engine, principals, creds, _items = pg.build_sql_stores()
    created = principals.create_profile(
        email="c@example.com",
        full_name=None,
        is_active=True,
        is_superuser=False,
    )
    creds.upsert_credential(created.id, "c@example.com", "pbkdf2$ab$cd")
    row = creds.get_credential("c@example.com")
    assert row is not None
    assert row[0] == created.id
    assert row[1] == "pbkdf2$ab$cd"
