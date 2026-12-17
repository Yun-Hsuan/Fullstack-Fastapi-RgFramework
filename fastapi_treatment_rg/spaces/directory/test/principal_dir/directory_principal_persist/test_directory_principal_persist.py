"""Unit: SQL principal persist against Postgres (incl. N4 list SQL shape)."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


from sqlalchemy import event

import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness
import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope


def test_create_list_principal_and_n4_sql_shape():
    pg = substrate_phase3e_harness
    engine, principals, _creds, _items = pg.build_sql_stores()
    captured: list[str] = []

    def _capture(conn, cursor, statement, parameters, context, executemany):  # noqa: ARG001
        captured.append(str(statement))

    event.listen(engine, "before_cursor_execute", _capture)
    try:
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            created = principals.create_profile(
                email="p1@example.com",
                full_name="P1",
                is_active=True,
                is_superuser=False,
                uow=uow,
            )
            assert created != "conflict"
            captured.clear()
            rows, count = principals.list_rows(skip=0, limit=10, uow=uow)
            assert count >= 1
            assert any(r.id == created.id for r in rows)
            sql = " ".join(s.lower() for s in captured)
            assert "limit" in sql
            assert "order by" in sql
            assert "offset" in sql
            # Must not be unbounded .all() then Python slice: LIMIT must be present.
            assert "limit" in sql
    finally:
        event.remove(engine, "before_cursor_execute", _capture)
