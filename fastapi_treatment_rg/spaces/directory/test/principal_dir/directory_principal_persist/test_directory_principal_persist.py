"""Unit: SQL principal persist against Postgres."""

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


def test_create_and_fetch_profile():
    pg = _load("impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py")

    engine, principals, _creds, _items = pg.build_sql_stores()
    created = principals.create_profile(
        email="p@example.com",
        full_name="P",
        is_active=True,
        is_superuser=False,
    )
    assert created != "conflict"
    got = principals.get_by_email("p@example.com")
    assert got is not None
    assert got.id == created.id
    assert got.full_name == "P"
    del engine
