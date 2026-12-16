"""Unit: engine URL normalize + fail-loud without DATABASE_URL."""

from __future__ import annotations

import importlib.util
import os
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[4]


def _load():
    path = (
        _REPO
        / "impl/substrate/compose_runtime/substrate_schema_migrate"
        / "substrate_schema_migrate.py"
    )
    name = "site_substrate_schema_migrate_test"
    spec = importlib.util.spec_from_file_location(name, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def test_normalize_database_url():
    mod = _load()
    assert mod.normalize_database_url("postgresql://x").startswith(
        "postgresql+psycopg://"
    )
    assert mod.normalize_database_url("postgres://x").startswith(
        "postgresql+psycopg://"
    )


def test_require_engine_fail_loud(monkeypatch):
    mod = _load()
    monkeypatch.delenv("DATABASE_URL", raising=False)
    try:
        mod.require_engine()
        assert False, "expected RuntimeError"
    except RuntimeError as exc:
        assert "DATABASE_URL" in str(exc)
