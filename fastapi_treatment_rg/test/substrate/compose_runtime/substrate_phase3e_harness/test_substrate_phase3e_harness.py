"""Site tests for substrate_phase3e_harness."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as substrate_phase3e_harness_2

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
    mod = substrate_phase3e_harness_2
    monkeypatch.setenv("DATABASE_URL", "postgresql+psycopg://u:p@localhost/db")
    assert mod.ensure_database_url().startswith("postgresql")
