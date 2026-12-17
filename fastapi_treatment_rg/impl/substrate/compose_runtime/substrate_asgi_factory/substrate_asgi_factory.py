"""ASGI trampoline: uvicorn --factory entry under @P_substrate."""

from __future__ import annotations

import os
from pathlib import Path
from typing import Any

import spaces.conn_substrate_edge_public.impl.transport.bridge_substrate_edge_public_dispatch.bridge_substrate_edge_public_dispatch as bridge_substrate_edge_public_dispatch

_REPO = Path(__file__).resolve().parents[4]


def load_dotenv() -> None:
    """t_init: load repo .env via setdefault (inlined former serve_phase3a_app)."""
    env_path = _REPO / ".env"
    if not env_path.exists():
        return
    for line in env_path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip())


def _bridge_mod():
    return bridge_substrate_edge_public_dispatch


def create_app(**kwargs: Any) -> Any:
    """Return FastAPI app via CONNECTOR_SPACE create_asgi_app."""
    load_dotenv()
    return _bridge_mod().create_asgi_app(**kwargs)
