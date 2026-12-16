"""Site tests for substrate_alembic_env."""

from __future__ import annotations

from pathlib import Path

_REPO = Path(__file__).resolve().parents[4]
_ENV = _REPO / "impl/substrate/compose_runtime/substrate_alembic_env/env.py"
_FORBIDDEN = (
    "spaces/directory/impl",
    "spaces/identity/impl",
    "spaces/workspace/impl",
)


def test_env_has_no_domain_impl_paths():
    text = _ENV.read_text(encoding="utf-8")
    for needle in _FORBIDDEN:
        assert needle not in text


def test_env_exports_expected_symbols():
    text = _ENV.read_text(encoding="utf-8")
    assert "def get_url" in text
    assert "def run_migrations_offline" in text
    assert "def run_migrations_online" in text
