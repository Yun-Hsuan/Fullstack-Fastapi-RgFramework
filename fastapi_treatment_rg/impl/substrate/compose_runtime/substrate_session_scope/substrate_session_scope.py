"""Opaque UnitOfWork Protocol and SQLAlchemy realization."""

from __future__ import annotations

from typing import Any, Protocol, Self

from sqlalchemy import Engine
from sqlmodel import Session


class UnitOfWork(Protocol):
    def mark_dirty(self) -> None: ...

    def commit(self) -> None: ...

    def rollback(self) -> None: ...

    def __enter__(self) -> Self: ...

    def __exit__(self, *exc: Any) -> None: ...


class SqlAlchemyUnitOfWork:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine
        self._session: Session | None = None
        self._dirty = False

    def mark_dirty(self) -> None:
        self._dirty = True

    @property
    def is_dirty(self) -> bool:
        return self._dirty

    def commit(self) -> None:
        if self._session is not None:
            self._session.commit()

    def rollback(self) -> None:
        if self._session is not None:
            self._session.rollback()

    def __enter__(self) -> SqlAlchemyUnitOfWork:
        self._session = Session(self._engine)
        self._dirty = False
        return self

    def __exit__(self, exc_type: Any, exc: Any, tb: Any) -> None:
        try:
            if self._session is None:
                return
            if exc_type is not None:
                self._session.rollback()
            elif self._dirty:
                self._session.commit()
            else:
                self._session.rollback()
        finally:
            if self._session is not None:
                self._session.close()
                self._session = None


def adapter_session(uow: UnitOfWork) -> Session:
    if not isinstance(uow, SqlAlchemyUnitOfWork):
        raise TypeError("adapter_session requires SqlAlchemyUnitOfWork")
    if uow._session is None:
        raise RuntimeError("UnitOfWork session is not open")
    return uow._session
