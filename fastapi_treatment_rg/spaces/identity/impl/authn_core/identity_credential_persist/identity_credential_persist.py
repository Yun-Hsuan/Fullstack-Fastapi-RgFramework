"""SQL ADAPTER: credential SoR in schema s_identity (no profile fields)."""

from __future__ import annotations

import os

from sqlalchemy import Engine, create_engine
from sqlmodel import Field, SQLModel, select

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope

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


class CredentialRow(SQLModel, table=True):
    __tablename__ = "credential"
    __table_args__ = {"schema": "s_identity", "extend_existing": True}

    principal_id: str = Field(primary_key=True, max_length=36)
    email: str = Field(index=True, unique=True, max_length=255)
    hashed_password: str = Field(max_length=255)


class SqlCredentialStore:
    """Credential SoR. is_active is not owned here; login re-checks directory."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def get_credential(
        self, email: str, *, uow: UnitOfWork
    ) -> tuple[str, str, bool] | None:
        session = session_scope.adapter_session(uow)
        row = session.exec(
            select(CredentialRow).where(CredentialRow.email == email)
        ).first()
        if row is None:
            return None
        return row.principal_id, row.hashed_password, True

    def get_credential_by_id(
        self, principal_id: str, *, uow: UnitOfWork
    ) -> tuple[str, str] | None:
        session = session_scope.adapter_session(uow)
        row = session.get(CredentialRow, principal_id)
        if row is None:
            return None
        return row.principal_id, row.hashed_password

    def set_password_hash(
        self, principal_id: str, hashed_password: str, *, uow: UnitOfWork
    ) -> None:
        session = session_scope.adapter_session(uow)
        row = session.get(CredentialRow, principal_id)
        if row is None:
            raise KeyError(principal_id)
        row.hashed_password = hashed_password
        session.add(row)
        session.flush()
        uow.mark_dirty()

    def upsert_credential(
        self,
        principal_id: str,
        email: str,
        hashed_password: str,
        *,
        uow: UnitOfWork,
    ) -> None:
        session = session_scope.adapter_session(uow)
        row = session.get(CredentialRow, principal_id)
        if row is None:
            session.add(
                CredentialRow(
                    principal_id=principal_id,
                    email=email,
                    hashed_password=hashed_password,
                )
            )
        else:
            row.email = email
            row.hashed_password = hashed_password
            session.add(row)
        session.flush()
        uow.mark_dirty()

    def update_email(self, principal_id: str, email: str, *, uow: UnitOfWork) -> None:
        session = session_scope.adapter_session(uow)
        row = session.get(CredentialRow, principal_id)
        if row is None:
            return
        row.email = email
        session.add(row)
        session.flush()
        uow.mark_dirty()

    def delete_credential(self, principal_id: str, *, uow: UnitOfWork) -> bool:
        session = session_scope.adapter_session(uow)
        row = session.get(CredentialRow, principal_id)
        if row is None:
            return False
        session.delete(row)
        session.flush()
        uow.mark_dirty()
        return True


def new_credential_store(engine: Engine | None = None) -> SqlCredentialStore:
    eng = engine if engine is not None else _require_engine()
    return SqlCredentialStore(eng)
