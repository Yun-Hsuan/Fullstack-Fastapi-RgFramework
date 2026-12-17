"""Mount built console SPA at / via FastAPI app.frontend."""

from __future__ import annotations

import os
from pathlib import Path

from fastapi import FastAPI

import spaces.conn_edge_public_console_tenant.impl.transport.bridge_edge_public_console_tenant_dispatch.bridge_edge_public_console_tenant_dispatch as bridge_edge_public_console_tenant_dispatch

_REPO = Path(__file__).resolve().parents[6]
_TENANT_DIST_REL = "spaces/console_tenant/impl/web_console/dist"


def _connector():
    return bridge_edge_public_console_tenant_dispatch


def console_dist_dir() -> Path:
    conn = _connector()
    conn.dispatch({"routing_key": "static_dist_rel"})
    return _REPO / _TENANT_DIST_REL


def mount_console_spa(app: FastAPI) -> None:
    dist = console_dist_dir()
    index = dist / "index.html"
    required = os.environ.get("CONSOLE_SPA_REQUIRED", "0") == "1"
    if not index.is_file():
        if required:
            raise RuntimeError(
                f"CONSOLE_SPA_REQUIRED=1 but console dist missing: {dist}"
            )
        return
    app.frontend("/", directory=str(dist))
