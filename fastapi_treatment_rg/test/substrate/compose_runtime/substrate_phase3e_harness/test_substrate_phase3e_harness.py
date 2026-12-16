"""Site tests for substrate_phase3e_harness."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[4]
_IMPL = (
    _REPO
    / "impl/substrate/compose_runtime/substrate_phase3e_harness"
    / "substrate_phase3e_harness.py"
)
_FORBIDDEN = (
    "spaces/directory/impl",
    "spaces/identity/impl",
    "spaces/workspace/impl",
)


def test_harness_has_no_domain_impl_paths():
    text = _IMPL.read_text(encoding="utf-8")
    for needle in _FORBIDDEN:
        assert needle not in text


def test_ensure_database_url_importable(monkeypatch):
    monkeypatch.setenv("DATABASE_URL", "postgresql+psycopg://u:p@localhost/db")
    spec = importlib.util.spec_from_file_location("substrate_phase3e_harness", _IMPL)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    assert mod.ensure_database_url().startswith("postgresql")
