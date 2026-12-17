"""Fail-closed smoke for bridge_access_dispatch."""
from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import pytest

import spaces.conn_edge_admin_access.impl.transport.bridge_access_dispatch.bridge_access_dispatch as bridge_access_dispatch_2

