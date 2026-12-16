"""ASGI trampoline: uvicorn --factory entry under @P_substrate."""

from __future__ import annotations

import importlib.util
import os
import sys
from pathlib import Path
from typing import Any

_REPO = Path(__file__).resolve().parents[4]
_BRIDGE = (
    _REPO
    / "spaces/conn_substrate_edge_public/impl/transport"
    / "bridge_substrate_edge_public_dispatch"
    / "bridge_substrate_edge_public_dispatch.py"
)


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
    name = "site_bridge_substrate_edge_public_dispatch"
    mod = sys.modules.get(name)
    if mod is not None:
        return mod
    spec = importlib.util.spec_from_file_location(name, _BRIDGE)
    if spec is None or spec.loader is None:
        raise ImportError(str(_BRIDGE))
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def create_app(**kwargs: Any) -> Any:
    """Return FastAPI app via CONNECTOR_SPACE create_asgi_app."""
    load_dotenv()
    return _bridge_mod().create_asgi_app(**kwargs)
