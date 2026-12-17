"""Unit mirror for health site."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.edge_public.impl.http_edge.tenant_surface.edge_utils_health.edge_utils_health as edge_utils_health

def test_health_check_symbol():
    mod = edge_utils_health
    assert mod.health_check() is True
