"""SQL ADAPTER: principal profile SoR in schema s_directory (no password hash)."""

from __future__ import annotations

import os
from datetime import UTC, datetime
from typing import Any
from uuid import uuid4

from sqlalchemy import Engine, Index, create_engine, func
from sqlmodel import Field, SQLModel, col, select

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch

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


def _fetch_types():
    return directory_principal_fetch


class PrincipalRow(SQLModel, table=True):
    __tablename__ = "principal"
    __table_args__ = (
        Index("ix_s_directory_principal_created_id", "created_at", "id"),
        {"schema": "s_directory", "extend_existing": True},
    )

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

    def get_by_email(self, email: str, *, uow: UnitOfWork) -> Any | None:
        session = session_scope.adapter_session(uow)
        row = session.exec(
            select(PrincipalRow).where(PrincipalRow.email == email)
        ).first()
        return None if row is None else self._public(row)

    def get_by_id(self, principal_id: str, *, uow: UnitOfWork) -> Any | None:
        session = session_scope.adapter_session(uow)
        row = session.get(PrincipalRow, principal_id)
        return None if row is None else self._public(row)

    def list_rows(
        self, skip: int, limit: int, *, uow: UnitOfWork
    ) -> tuple[list[Any], int]:
        session = session_scope.adapter_session(uow)
        order = (col(PrincipalRow.created_at).desc(), col(PrincipalRow.id).desc())
        count = int(
            session.exec(select(func.count()).select_from(PrincipalRow)).one()
        )
        rows = list(
            session.exec(
                select(PrincipalRow).order_by(*order).offset(skip).limit(limit)
            ).all()
        )
        return [self._public(r) for r in rows], count

    def create_profile(
        self,
        *,
        uow: UnitOfWork,
        email: str,
        full_name: str | None,
        is_active: bool,
        is_superuser: bool,
        hashed_password: str = "",
        principal_id: str | None = None,
    ) -> Any | str:
        del hashed_password
        session = session_scope.adapter_session(uow)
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
        session.flush()
        session.refresh(row)
        uow.mark_dirty()
        return self._public(row)

    def update_profile(
        self, principal_id: str, patch: dict, *, uow: UnitOfWork
    ) -> Any | str:
        session = session_scope.adapter_session(uow)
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
        session.flush()
        session.refresh(row)
        uow.mark_dirty()
        return self._public(row)

    def delete_profile(self, principal_id: str, *, uow: UnitOfWork) -> bool:
        session = session_scope.adapter_session(uow)
        row = session.get(PrincipalRow, principal_id)
        if row is None:
            return False
        session.delete(row)
        session.flush()
        uow.mark_dirty()
        return True


def new_principal_store(engine: Engine | None = None) -> SqlPrincipalStore:
    eng = engine if engine is not None else _require_engine()
    return SqlPrincipalStore(eng)
