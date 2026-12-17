"""Unit: SQL credential persist against Postgres."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness
import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope

def _load_harness():
    return substrate_phase3e_harness

def test_upsert_and_get_credential():
    pg = _load_harness()

    engine, principals, creds, _items = pg.build_sql_stores()
    with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
        created = principals.create_profile(
            email="c@example.com",
            full_name=None,
            is_active=True,
            is_superuser=False,
            uow=uow,
        )
        creds.upsert_credential(
            created.id, "c@example.com", "pbkdf2$ab$cd", uow=uow
        )
        row = creds.get_credential("c@example.com", uow=uow)
    assert row is not None
    assert row[0] == created.id
    assert row[1] == "pbkdf2$ab$cd"
