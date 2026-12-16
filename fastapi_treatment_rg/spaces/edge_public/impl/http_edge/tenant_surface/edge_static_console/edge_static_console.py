"""Mount built console SPA at / via FastAPI app.frontend."""

from __future__ import annotations

import importlib.util
import os
import sys
from pathlib import Path

from fastapi import FastAPI

_REPO = Path(__file__).resolve().parents[6]
_CONN_IMPL = (
    _REPO
    / "spaces/conn_edge_public_console_tenant/impl/transport"
    / "bridge_edge_public_console_tenant_dispatch"
    / "bridge_edge_public_console_tenant_dispatch.py"
)
_TENANT_DIST_REL = "spaces/console_tenant/impl/web_console/dist"


def _connector():
    name = "site_bridge_edge_public_console_tenant_dispatch"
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
