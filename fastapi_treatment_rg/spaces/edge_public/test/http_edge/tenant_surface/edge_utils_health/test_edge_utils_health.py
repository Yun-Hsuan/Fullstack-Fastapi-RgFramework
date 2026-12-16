"""Unit mirror for health site."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[6]


def test_health_check_symbol():
    path = (
        _REPO
        / "spaces/edge_public/impl/http_edge/tenant_surface/"
        / "edge_utils_health/edge_utils_health.py"
    )
    spec = importlib.util.spec_from_file_location("health", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    assert mod.health_check() is True
