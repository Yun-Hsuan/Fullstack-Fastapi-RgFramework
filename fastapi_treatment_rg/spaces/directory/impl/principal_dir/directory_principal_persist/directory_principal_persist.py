"""SQL ADAPTER: principal profile SoR in schema s_directory (no password hash)."""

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


def _fetch_types():
    path = (
        _REPO
        / "spaces/directory/impl/principal_dir/directory_principal_fetch"
        / "directory_principal_fetch.py"
    )
    name = "site_directory_principal_fetch"
    mod = sys.modules.get(name)
    if mod is None:
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise ImportError(str(path))
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
    return mod


class PrincipalRow(SQLModel, table=True):
    __tablename__ = "principal"
    __table_args__ = {"schema": "s_directory", "extend_existing": True}

    id: str = Field(primary_key=True, max_length=36)
    email: str = Field(index=True, unique=True, max_length=255)
    is_active: bool = True
    is_superuser: bool = False
    full_name: str | None = Field(default=None, max_length=255)
    created_at: datetime = Field(default_factory=lambda: datetime.now(UTC))


class SqlPrincipalStore:
    """Profile SoR. Password hashes live in identity_credential_persist."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def _public(self, row: PrincipalRow) -> Any:
        PrincipalPublic = _fetch_types().PrincipalPublic
        return PrincipalPublic(
            id=row.id,
            email=row.email,
            is_active=row.is_active,
            is_superuser=row.is_superuser,
            full_name=row.full_name,
        )

    def get_by_email(self, email: str) -> Any | None:
        with Session(self._engine) as session:
            row = session.exec(
                select(PrincipalRow).where(PrincipalRow.email == email)
            ).first()
            return None if row is None else self._public(row)

    def get_by_id(self, principal_id: str) -> Any | None:
        with Session(self._engine) as session:
            row = session.get(PrincipalRow, principal_id)
            return None if row is None else self._public(row)

    def list_rows(self, skip: int, limit: int) -> tuple[list[Any], int]:
        with Session(self._engine) as session:
            rows = list(
                session.exec(
                    select(PrincipalRow).order_by(col(PrincipalRow.created_at).desc())
                ).all()
            )
            count = len(rows)
            sliced = rows[skip : skip + limit]
            return [self._public(r) for r in sliced], count

    def create_profile(
        self,
        *,
        email: str,
        full_name: str | None,
        is_active: bool,
        is_superuser: bool,
        hashed_password: str = "",
        principal_id: str | None = None,
    ) -> Any | str:
        del hashed_password  # directory must not persist credentials
        with Session(self._engine) as session:
            existing = session.exec(
                select(PrincipalRow).where(PrincipalRow.email == email)
            ).first()
            if existing is not None:
                return "conflict"
            pid = principal_id or str(uuid4())
            row = PrincipalRow(
                id=pid,
                email=email,
                is_active=is_active,
                is_superuser=is_superuser,
                full_name=full_name,
            )
            session.add(row)
            session.commit()
            session.refresh(row)
            return self._public(row)

    def update_profile(self, principal_id: str, patch: dict) -> Any | str:
        with Session(self._engine) as session:
            row = session.get(PrincipalRow, principal_id)
            if row is None:
                return "not_found"
            if "email" in patch and patch["email"] is not None:
                new_email = patch["email"]
                existing = session.exec(
                    select(PrincipalRow).where(PrincipalRow.email == new_email)
                ).first()
                if existing is not None and existing.id != principal_id:
                    return "conflict"
                row.email = new_email
            if "full_name" in patch:
                row.full_name = patch["full_name"]
            if "is_active" in patch and patch["is_active"] is not None:
                row.is_active = patch["is_active"]
            if "is_superuser" in patch and patch["is_superuser"] is not None:
                row.is_superuser = patch["is_superuser"]
            session.add(row)
            session.commit()
            session.refresh(row)
            return self._public(row)

    def delete_profile(self, principal_id: str) -> bool:
        with Session(self._engine) as session:
            row = session.get(PrincipalRow, principal_id)
            if row is None:
                return False
            session.delete(row)
            session.commit()
            return True


def new_principal_store(engine: Engine | None = None) -> SqlPrincipalStore:
    eng = engine if engine is not None else _require_engine()
    return SqlPrincipalStore(eng)
