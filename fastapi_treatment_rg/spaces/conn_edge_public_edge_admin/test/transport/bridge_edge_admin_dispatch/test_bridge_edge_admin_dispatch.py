"""Fail-closed unit for public-edge-admin compose bridge."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import pytest

import spaces.conn_edge_public_edge_admin.impl.transport.bridge_edge_admin_dispatch.bridge_edge_admin_dispatch as bridge_edge_admin_dispatch

