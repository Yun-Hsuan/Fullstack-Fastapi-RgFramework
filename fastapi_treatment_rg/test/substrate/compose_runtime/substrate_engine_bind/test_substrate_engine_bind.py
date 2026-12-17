"""Unit: shared Engine bind metrics and dispose."""

from __future__ import annotations

import os
import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as engine_bind


def test_require_shared_engine_fresh_per_call_and_counters() -> None:
    if not os.environ.get("DATABASE_URL"):
        return
    e1 = engine_bind.require_shared_engine()
    e2 = engine_bind.require_shared_engine()
    assert id(e1) != id(e2)
    counters = engine_bind.engine_pool_counters(e1)
    assert "checkout_count" in counters
    assert "pre_ping_count" in counters
    engine_bind.dispose_engine(e1)
    engine_bind.dispose_engine(e2)


def test_pool_pre_ping_env() -> None:
    if not os.environ.get("DATABASE_URL"):
        return
    os.environ["SQL_POOL_PRE_PING"] = "0"
    try:
        eng = engine_bind.require_shared_engine()
        assert engine_bind.engine_pool_counters(eng)["pool_pre_ping"] is False
        engine_bind.dispose_engine(eng)
    finally:
        os.environ["SQL_POOL_PRE_PING"] = "1"
