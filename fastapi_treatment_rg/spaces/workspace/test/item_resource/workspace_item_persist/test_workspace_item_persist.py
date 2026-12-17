"""Unit: SQL item persist against Postgres (incl. N4 list SQL shape)."""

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


def _load_harness():
    return substrate_phase3e_harness


def test_create_list_delete_item():
    pg = _load_harness()

    engine, _principals, _creds, items = pg.build_sql_stores()
    with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
        created = items.create(
            owner_id="owner-1", title="T", description=None, uow=uow
        )
        rows, count = items.list_rows(
            caller_id="owner-1",
            is_superuser=False,
            skip=0,
            limit=10,
            uow=uow,
        )
        assert count == 1
        assert rows[0].id == created.id
        assert items.delete(created.id, uow=uow) is True


def test_list_rows_n4_sql_shape_owner_and_superuser():
    pg = _load_harness()
    engine, _principals, _creds, items = pg.build_sql_stores()
    captured: list[str] = []

    def _capture(conn, cursor, statement, parameters, context, executemany):  # noqa: ARG001
        captured.append(str(statement))

    event.listen(engine, "before_cursor_execute", _capture)
    try:
        with session_scope.SqlAlchemyUnitOfWork(engine) as uow:
            items.create(owner_id="owner-1", title="A", description=None, uow=uow)
            items.create(owner_id="owner-2", title="B", description=None, uow=uow)
            captured.clear()
            items.list_rows(
                caller_id="owner-1",
                is_superuser=False,
                skip=0,
                limit=5,
                uow=uow,
            )
            owner_sql = " ".join(s.lower() for s in captured)
            assert "where" in owner_sql
            assert "owner_id" in owner_sql
            assert "limit" in owner_sql
            assert "order by" in owner_sql
            assert " id " in owner_sql.replace("id,", " id ").replace(",id", " id ") or (
                "id desc" in owner_sql or "id)" in owner_sql or ".id" in owner_sql
            )

            captured.clear()
            items.list_rows(
                caller_id="owner-1",
                is_superuser=True,
                skip=0,
                limit=5,
                uow=uow,
            )
            super_sql = " ".join(s.lower() for s in captured)
            assert "limit" in super_sql
            assert "order by" in super_sql
            assert "owner_id" not in super_sql or "where" not in super_sql
            if "where" in super_sql:
                assert "owner_id" not in super_sql
    finally:
        event.remove(engine, "before_cursor_execute", _capture)
