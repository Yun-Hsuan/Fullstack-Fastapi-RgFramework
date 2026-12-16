"""FIRST_SUPERUSER seed via same-plane persist and identity-directory connector."""

from __future__ import annotations

import importlib.util
import os
import sys
from pathlib import Path

from sqlalchemy import create_engine

_REPO = Path(__file__).resolve().parents[5]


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


def _load(rel: str):
    path = _REPO / rel
    name = "seed_" + path.stem
    if name in sys.modules:
        return sys.modules[name]
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(rel)
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def _persist():
    return _load(
        "spaces/directory/impl/principal_dir/directory_principal_persist/"
        "directory_principal_persist.py"
    )


def _identity_directory():
    return _load(
        "spaces/conn_identity_directory/impl/transport/"
        "bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
    )


def seed_first_superuser() -> str:
    eng = _require_engine()
    email = os.environ.get("FIRST_SUPERUSER", "admin@example.com")
    password = os.environ.get("FIRST_SUPERUSER_PASSWORD", "changethis")
    principals = _persist().new_principal_store(eng)
    bridge = _identity_directory()
    creds = bridge.dispatch(
        {"routing_key": "new_credential_store", "engine": eng}
    )["store"]
    existing = principals.get_by_email(email)
    if existing is None:
        created = principals.create_profile(
            email=email,
            full_name="Admin",
            is_active=True,
            is_superuser=True,
        )
        if created == "conflict":
            row = principals.get_by_email(email)
            assert row is not None
            principal_id = row.id
        else:
            principal_id = created.id
    else:
        principal_id = existing.id
    # Always upsert credential so FIRST_SUPERUSER_PASSWORD wins after test seeds.
    hashed = bridge.dispatch(
        {"routing_key": "hash_password", "password": password}
    )["hashed_password"]
    bridge.dispatch(
        {
            "routing_key": "upsert_credential",
            "store": creds,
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
