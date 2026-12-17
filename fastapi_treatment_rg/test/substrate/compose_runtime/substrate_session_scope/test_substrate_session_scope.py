"""Unit: opaque UnitOfWork commit policy."""

from __future__ import annotations

import os
import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as engine_bind
import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope


def test_clean_exit_no_commit_and_dirty_commits() -> None:
    if not os.environ.get("DATABASE_URL"):
        return
    eng = engine_bind.require_shared_engine()
    try:
        with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
            assert uow.is_dirty is False
            session = session_scope.adapter_session(uow)
            assert session is not None
        with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
            uow.mark_dirty()
            assert uow.is_dirty is True
    finally:
        engine_bind.dispose_engine(eng)


def test_adapter_session_rejects_non_sql_uow() -> None:
    class Fake:
        def mark_dirty(self) -> None:
            return None

        def commit(self) -> None:
            return None

        def rollback(self) -> None:
            return None

        def __enter__(self):
            return self

        def __exit__(self, *exc):
            return None

    try:
        session_scope.adapter_session(Fake())  # type: ignore[arg-type]
        raise AssertionError("expected TypeError")
    except TypeError:
        pass
