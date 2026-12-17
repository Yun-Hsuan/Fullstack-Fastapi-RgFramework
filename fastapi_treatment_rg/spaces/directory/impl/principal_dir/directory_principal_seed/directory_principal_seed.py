"""FIRST_SUPERUSER seed via same-plane persist and identity-directory connector."""

from __future__ import annotations

import os

from sqlalchemy import create_engine

import impl.substrate.compose_runtime.substrate_session_scope.substrate_session_scope as session_scope
import spaces.conn_identity_directory.impl.transport.bridge_identity_directory_dispatch.bridge_identity_directory_dispatch as bridge_identity_directory_dispatch
import spaces.directory.impl.principal_dir.directory_principal_persist.directory_principal_persist as directory_principal_persist

def _normalize_database_url(url: str) -> str:
    if url.startswith("postgres://"):
        return "postgresql+psycopg://" + url[len("postgres://") :]
    if url.startswith("postgresql://"):
        return "postgresql+psycopg://" + url[len("postgresql://") :]
    return url

def _require_engine():
    raw = os.environ.get("DATABASE_URL")
    if not raw:
        raise RuntimeError(
            "DATABASE_URL is required for product persistence; memory fallback forbidden"
        )
    return create_engine(_normalize_database_url(raw), pool_pre_ping=True)

def _persist():
    return directory_principal_persist

def _identity_directory():
    return bridge_identity_directory_dispatch

def seed_first_superuser() -> str:
    eng = _require_engine()
    email = os.environ.get("FIRST_SUPERUSER", "admin@example.com")
    password = os.environ.get("FIRST_SUPERUSER_PASSWORD", "changethis")
    principals = _persist().new_principal_store(eng)
    bridge = _identity_directory()
    creds = bridge.dispatch(
        {"routing_key": "new_credential_store", "engine": eng}
    )["store"]
    with session_scope.SqlAlchemyUnitOfWork(eng) as uow:
        existing = principals.get_by_email(email, uow=uow)
        if existing is None:
            created = principals.create_profile(
                email=email,
                full_name="Admin",
                is_active=True,
                is_superuser=True,
                uow=uow,
            )
            if created == "conflict":
                row = principals.get_by_email(email, uow=uow)
                assert row is not None
                principal_id = row.id
            else:
                principal_id = created.id
        else:
            principal_id = existing.id
    hashed = bridge.dispatch(
        {"routing_key": "hash_password", "password": password}
    )["hashed_password"]
    bridge.dispatch(
        {
            "routing_key": "upsert_credential",
            "store": creds,
            "engine": eng,
            "principal_id": principal_id,
            "email": email,
            "hashed_password": hashed,
        }
    )
    return principal_id

def main() -> str:
    return seed_first_superuser()

if __name__ == "__main__":
    print(main())
