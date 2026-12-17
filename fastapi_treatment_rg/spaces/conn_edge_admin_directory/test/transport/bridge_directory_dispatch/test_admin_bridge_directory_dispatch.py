"""Fail-closed smoke for bridge_directory_dispatch."""
from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import pytest

import spaces.conn_edge_admin_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch_2

