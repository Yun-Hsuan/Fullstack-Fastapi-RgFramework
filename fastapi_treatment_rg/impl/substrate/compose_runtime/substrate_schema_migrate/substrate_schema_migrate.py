"""Alembic migrate runner + fail-loud engine factory. Zero Domain SoR writes."""

from __future__ import annotations

import os
from pathlib import Path

from sqlalchemy import Engine, create_engine, text

_REPO = Path(__file__).resolve().parents[4]
_ALEMBIC_DIR = Path(__file__).resolve().parents[1] / "substrate_alembic_env"


def normalize_database_url(url: str) -> str:
    if url.startswith("postgres://"):
        return "postgresql+psycopg://" + url[len("postgres://") :]
    if url.startswith("postgresql://"):
        return "postgresql+psycopg://" + url[len("postgresql://") :]
    return url


def require_engine() -> Engine:
    raw = os.environ.get("DATABASE_URL")
    if not raw:
        raise RuntimeError(
            "DATABASE_URL is required for product persistence; memory fallback forbidden"
        )
    return create_engine(normalize_database_url(raw), pool_pre_ping=True)


def run_upgrade_head() -> None:
    from alembic import command
    from alembic.config import Config

    ini = _REPO / "alembic.ini"
    cfg = Config(str(ini))
    cfg.set_main_option("script_location", str(_ALEMBIC_DIR))
    command.upgrade(cfg, "head")


def ensure_schemas(engine: Engine | None = None) -> None:
    eng = engine if engine is not None else require_engine()
    schemas = ("s_directory", "s_identity", "s_workspace")
    with eng.begin() as conn:
        for name in schemas:
            conn.execute(text(f"CREATE SCHEMA IF NOT EXISTS {name}"))


def main() -> None:
    ensure_schemas()
    run_upgrade_head()


if __name__ == "__main__":
    main()
