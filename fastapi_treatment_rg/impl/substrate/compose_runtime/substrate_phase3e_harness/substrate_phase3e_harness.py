"""Shared Postgres harness for Cross-Port tests (substrate site)."""

from __future__ import annotations

import importlib.util
import os
import sys
import threading
from pathlib import Path
from typing import Any

from sqlalchemy import text

_REPO = Path(__file__).resolve().parents[4]
_LINK_LOCK = threading.Lock()


def _link_module(rel: str) -> Any:
    """Bind one peer once. The module key is the repo-relative path."""
    path = _REPO / rel
    name = "peer:" + rel
    with _LINK_LOCK:
        mod = sys.modules.get(name)
        if mod is not None:
            return mod
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise ImportError(rel)
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
        return mod


def ensure_database_url() -> str:
    if "DATABASE_URL" not in os.environ:
        env_path = _REPO / ".env"
        if env_path.exists():
            for line in env_path.read_text(encoding="utf-8").splitlines():
                line = line.strip()
                if not line or line.startswith("#") or "=" not in line:
                    continue
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())
    raw = os.environ.get("DATABASE_URL")
    if not raw:
        raise RuntimeError("DATABASE_URL required for Phase 3E Cross-Port tests")
    return raw


def truncate_all(engine: Any) -> None:
    with engine.begin() as conn:
        conn.execute(text("TRUNCATE TABLE s_workspace.item CASCADE"))
        conn.execute(text("TRUNCATE TABLE s_identity.credential CASCADE"))
        conn.execute(text("TRUNCATE TABLE s_directory.principal CASCADE"))


def _directory_bridge():
    return _link_module(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    )


def _identity_bridge():
    return _link_module(
        "spaces/conn_edge_public_identity/impl/transport/"
        "bridge_identity_dispatch/bridge_identity_dispatch.py"
    )


def _workspace_bridge():
    return _link_module(
        "spaces/conn_edge_public_workspace/impl/transport/"
        "bridge_workspace_dispatch/bridge_workspace_dispatch.py"
    )


def build_sql_stores() -> tuple[Any, Any, Any, Any]:
    """Return (engine, principal_store, credential_store, item_store)."""
    ensure_database_url()
    migrate = _link_module(
        "impl/substrate/compose_runtime/substrate_schema_migrate/"
        "substrate_schema_migrate.py"
    )
    engine = migrate.require_engine()
    truncate_all(engine)
    principals = _directory_bridge().dispatch(
        {"routing_key": "new_store", "engine": engine}
    )["store"]
    creds = _identity_bridge().dispatch(
        {"routing_key": "new_credential_store", "engine": engine}
    )["store"]
    items = _workspace_bridge().dispatch(
        {"routing_key": "new_store", "engine": engine}
    )["store"]
    return engine, principals, creds, items


def seed_user(
    principals: Any,
    creds: Any,
    *,
    email: str,
    password: str,
    is_active: bool = True,
    is_superuser: bool = False,
    full_name: str | None = None,
) -> str:
    created = principals.create_profile(
        email=email,
        full_name=full_name,
        is_active=is_active,
        is_superuser=is_superuser,
    )
    assert created != "conflict", email
    hashed = _identity_bridge().dispatch(
        {"routing_key": "hash_password", "password": password}
    )["hashed_password"]
    creds.upsert_credential(created.id, email, hashed)
    return created.id
