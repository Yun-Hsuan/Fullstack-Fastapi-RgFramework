"""SQL ADAPTER: item SoR in schema s_workspace (owner_id opaque; no user ORM)."""

from __future__ import annotations

import os
from datetime import UTC, datetime
from typing import Any
from uuid import uuid4

from sqlalchemy import Engine, Index, create_engine, func
from sqlmodel import Field, SQLModel, col, select

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.workspace.impl.item_resource.workspace_item_list.workspace_item_list as workspace_item_list

UnitOfWork = session_scope.UnitOfWork


def _normalize_database_url(url: str) -> str:
    if url.startswith("postgres://"):
        return "postgresql+psycopg://" + url[len("postgres://") :]
    if url.startswith("postgresql://"):
        return "postgresql+psycopg://" + url[len("postgresql://") :]
    return url


def _require_engine() -> Engine:
    raw = os.environ.get("DATABASE_URL")
    if not raw:
        raise RuntimeError(
            "DATABASE_URL is required for product persistence; memory fallback forbidden"
        )
    return create_engine(_normalize_database_url(raw), pool_pre_ping=True)


def _list_types():
    return workspace_item_list


class ItemRow(SQLModel, table=True):
    __tablename__ = "item"
    __table_args__ = (
        Index("ix_s_workspace_item_owner_created_id", "owner_id", "created_at", "id"),
        {"schema": "s_workspace", "extend_existing": True},
    )

    id: str = Field(primary_key=True, max_length=36)
    title: str = Field(max_length=255)
    description: str | None = Field(default=None, max_length=255)
    owner_id: str = Field(max_length=36)
    created_at: datetime = Field(default_factory=lambda: datetime.now(UTC))


class SqlItemStore:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def to_public(self, row: ItemRow) -> Any:
        ItemPublic = _list_types().ItemPublic
        return ItemPublic(
            id=row.id,
            title=row.title,
            description=row.description,
            owner_id=row.owner_id,
            created_at=row.created_at,
        )

    def list_rows(
        self,
        *,
        uow: UnitOfWork,
        caller_id: str,
        is_superuser: bool,
        skip: int,
        limit: int,
    ) -> tuple[list[Any], int]:
        session = session_scope.adapter_session(uow)
        order = (col(ItemRow.created_at).desc(), col(ItemRow.id).desc())
        count_stmt = select(func.count()).select_from(ItemRow)
        list_stmt = select(ItemRow).order_by(*order).offset(skip).limit(limit)
        if not is_superuser:
            count_stmt = count_stmt.where(ItemRow.owner_id == caller_id)
            list_stmt = list_stmt.where(ItemRow.owner_id == caller_id)
        count = int(session.exec(count_stmt).one())
        rows = list(session.exec(list_stmt).all())
        return [self.to_public(r) for r in rows], count

    def get(self, item_id: str, *, uow: UnitOfWork) -> Any | None:
        session = session_scope.adapter_session(uow)
        row = session.get(ItemRow, item_id)
        if row is None:
            return None
        ItemRecord = _list_types().ItemRecord
        return ItemRecord(
            id=row.id,
            title=row.title,
            description=row.description,
            owner_id=row.owner_id,
            created_at=row.created_at,
        )

    def create(
        self, *, uow: UnitOfWork, owner_id: str, title: str, description: str | None
    ) -> Any:
        session = session_scope.adapter_session(uow)
        row = ItemRow(
            id=str(uuid4()),
            title=title,
            description=description,
            owner_id=owner_id,
        )
        session.add(row)
        session.flush()
        session.refresh(row)
        uow.mark_dirty()
        return self.to_public(row)

    def update(self, item_id: str, patch: dict, *, uow: UnitOfWork) -> Any | None:
        session = session_scope.adapter_session(uow)
        row = session.get(ItemRow, item_id)
        if row is None:
            return None
        if "title" in patch and patch["title"] is not None:
            row.title = patch["title"]
        if "description" in patch:
            row.description = patch["description"]
        session.add(row)
        session.flush()
        session.refresh(row)
        uow.mark_dirty()
        return self.to_public(row)

    def delete(self, item_id: str, *, uow: UnitOfWork) -> bool:
        session = session_scope.adapter_session(uow)
        row = session.get(ItemRow, item_id)
        if row is None:
            return False
        session.delete(row)
        session.flush()
        uow.mark_dirty()
        return True

    def delete_by_owner(self, owner_id: str, *, uow: UnitOfWork) -> int:
        session = session_scope.adapter_session(uow)
        rows = list(
            session.exec(select(ItemRow).where(ItemRow.owner_id == owner_id)).all()
        )
        for row in rows:
            session.delete(row)
        session.flush()
        uow.mark_dirty()
        return len(rows)


def new_item_store(engine: Engine | None = None) -> SqlItemStore:
    eng = engine if engine is not None else _require_engine()
    return SqlItemStore(eng)
