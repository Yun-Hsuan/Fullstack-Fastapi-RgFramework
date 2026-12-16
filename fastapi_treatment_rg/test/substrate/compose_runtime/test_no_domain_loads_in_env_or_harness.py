"""Fail-closed: alembic env and pg harness must not load Domain impl paths."""

from __future__ import annotations

from pathlib import Path

_REPO = Path(__file__).resolve().parents[3]
_FILES = [
    _REPO / "impl/substrate/compose_runtime/substrate_alembic_env/env.py",
    _REPO / "impl/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.py",
]
_FORBIDDEN = (
    "spaces/directory/impl",
    "spaces/identity/impl",
    "spaces/workspace/impl",
)


def test_env_and_harness_have_no_domain_impl_paths():
    for path in _FILES:
        text = path.read_text(encoding="utf-8")
        for needle in _FORBIDDEN:
            assert needle not in text, f"{path.name} contains {needle}"
