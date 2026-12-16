"""SQL ADAPTER: item SoR in schema s_workspace (owner_id opaque; no user ORM)."""

from __future__ import annotations

import importlib.util
import sys
from datetime import UTC, datetime
from pathlib import Path
from typing import Any
from uuid import uuid4

import os

from sqlalchemy import Engine, create_engine
from sqlmodel import Field, Session, SQLModel, col, select

_REPO = Path(__file__).resolve().parents[5]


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
    path = (
        _REPO
        / "spaces/workspace/impl/item_resource/workspace_item_list"
        / "workspace_item_list.py"
    )
    name = "site_workspace_item_list"
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(str(path))
    mod = sys.modules.get(name)
    if mod is None:
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
    return mod


class ItemRow(SQLModel, table=True):
    __tablename__ = "item"
    __table_args__ = {"schema": "s_workspace", "extend_existing": True}

    id: str = Field(primary_key=True, max_length=36)
    title: str = Field(max_length=255)
    description: str | None = Field(default=None, max_length=255)
    owner_id: str = Field(index=True, max_length=36)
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
        self, *, caller_id: str, is_superuser: bool, skip: int, limit: int
    ) -> tuple[list[Any], int]:
        with Session(self._engine) as session:
            stmt = select(ItemRow).order_by(col(ItemRow.created_at).desc())
            rows = list(session.exec(stmt).all())
            if not is_superuser:
                rows = [r for r in rows if r.owner_id == caller_id]
            count = len(rows)
            sliced = rows[skip : skip + limit]
            return [self.to_public(r) for r in sliced], count

    def get(self, item_id: str) -> Any | None:
        with Session(self._engine) as session:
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
        self, *, owner_id: str, title: str, description: str | None
    ) -> Any:
        with Session(self._engine) as session:
            row = ItemRow(
                id=str(uuid4()),
                title=title,
                description=description,
                owner_id=owner_id,
            )
            session.add(row)
            session.commit()
            session.refresh(row)
            return self.to_public(row)

    def update(self, item_id: str, patch: dict) -> Any | None:
        with Session(self._engine) as session:
            row = session.get(ItemRow, item_id)
            if row is None:
                return None
            if "title" in patch and patch["title"] is not None:
                row.title = patch["title"]
            if "description" in patch:
                row.description = patch["description"]
            session.add(row)
            session.commit()
            session.refresh(row)
            return self.to_public(row)

    def delete(self, item_id: str) -> bool:
        with Session(self._engine) as session:
            row = session.get(ItemRow, item_id)
            if row is None:
                return False
            session.delete(row)
            session.commit()
            return True

    def delete_by_owner(self, owner_id: str) -> int:
        with Session(self._engine) as session:
            rows = list(
                session.exec(
                    select(ItemRow).where(ItemRow.owner_id == owner_id)
                ).all()
            )
            for row in rows:
                session.delete(row)
            session.commit()
            return len(rows)


def new_item_store(engine: Engine | None = None) -> SqlItemStore:
    eng = engine if engine is not None else _require_engine()
    return SqlItemStore(eng)
