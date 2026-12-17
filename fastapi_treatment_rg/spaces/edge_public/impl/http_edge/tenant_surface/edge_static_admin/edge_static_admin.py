"""Mount built admin SPA at /admin via FastAPI app.frontend."""

from __future__ import annotations

import os
from pathlib import Path

from fastapi import FastAPI

import spaces.conn_edge_public_console_admin.impl.transport.bridge_edge_public_console_admin_dispatch.bridge_edge_public_console_admin_dispatch as bridge_edge_public_console_admin_dispatch

_REPO = Path(__file__).resolve().parents[6]
_ADMIN_DIST_REL = "spaces/console_admin/impl/admin_console/dist"


def _connector():
    return bridge_edge_public_console_admin_dispatch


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
