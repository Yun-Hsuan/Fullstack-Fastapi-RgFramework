"""Site unit: access connector require_superuser forward."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load_bridge():
    path = (
        _REPO
        / "spaces/conn_edge_public_access/impl/transport/"
        / "bridge_access_dispatch/bridge_access_dispatch.py"
    )
    spec = importlib.util.spec_from_file_location("br_access", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def test_require_superuser_ok():
    mod = _load_bridge()
    out = mod.dispatch(
        {
            "routing_key": "require_superuser",
            "is_superuser": True,
            "is_active": True,
        }
    )
    assert out == {"ok": True}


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
