"""Site unit: access connector require_superuser forward."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_edge_public_access.impl.transport.bridge_access_dispatch.bridge_access_dispatch as bridge_access_dispatch

def test_require_superuser_forbidden():
    mod = _load_bridge()
    out = mod.dispatch(
        {
            "routing_key": "require_superuser",
            "is_superuser": False,
            "is_active": True,
        }
    )
    assert out["ok"] is False
    assert out["status_code"] == 403
