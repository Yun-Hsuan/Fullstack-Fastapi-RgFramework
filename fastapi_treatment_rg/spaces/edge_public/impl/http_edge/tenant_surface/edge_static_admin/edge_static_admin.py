"""Mount built admin SPA at /admin via FastAPI app.frontend."""

from __future__ import annotations

import importlib.util
import os
import sys
from pathlib import Path

from fastapi import FastAPI

_REPO = Path(__file__).resolve().parents[6]
_CONN_IMPL = (
    _REPO
    / "spaces/conn_edge_public_console_admin/impl/transport"
    / "bridge_edge_public_console_admin_dispatch"
    / "bridge_edge_public_console_admin_dispatch.py"
)
_ADMIN_DIST_REL = "spaces/console_admin/impl/admin_console/dist"


def _connector():
    name = "site_bridge_edge_public_console_admin_dispatch"
    mod = sys.modules.get(name)
    if mod is not None:
        return mod
    spec = importlib.util.spec_from_file_location(name, _CONN_IMPL)
    if spec is None or spec.loader is None:
        raise ImportError(str(_CONN_IMPL))
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def admin_dist_dir() -> Path:
    conn = _connector()
    conn.dispatch({"routing_key": "static_dist_rel"})
    return _REPO / _ADMIN_DIST_REL


def mount_admin_spa(app: FastAPI) -> None:
    dist = admin_dist_dir()
    index = dist / "index.html"
    required = os.environ.get("ADMIN_SPA_REQUIRED", "0") == "1"
    if not index.is_file():
        if required:
            raise RuntimeError(
                f"ADMIN_SPA_REQUIRED=1 but admin dist missing: {dist}"
            )
        return
    app.frontend("/admin", directory=str(dist))
