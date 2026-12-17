"""Unit: engine URL normalize + fail-loud without DATABASE_URL."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import os

import impl.substrate.compose_runtime.substrate_schema_migrate.substrate_schema_migrate as substrate_schema_migrate

def test_require_engine_fail_loud(monkeypatch):
    mod = _load()
    monkeypatch.delenv("DATABASE_URL", raising=False)
    try:
        mod.require_engine()
        assert False, "expected RuntimeError"
    except RuntimeError as exc:
        assert "DATABASE_URL" in str(exc)
