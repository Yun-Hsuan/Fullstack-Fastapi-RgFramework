"""Fail-closed smoke for bridge_workspace_dispatch."""
from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import pytest

import spaces.conn_edge_admin_workspace.impl.transport.bridge_workspace_dispatch.bridge_workspace_dispatch as bridge_workspace_dispatch_2

