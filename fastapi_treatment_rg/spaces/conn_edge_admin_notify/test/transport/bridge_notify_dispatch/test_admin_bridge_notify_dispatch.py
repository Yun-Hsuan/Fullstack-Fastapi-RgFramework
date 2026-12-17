"""Fail-closed smoke for bridge_notify_dispatch."""
from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import pytest

import spaces.conn_edge_admin_notify.impl.transport.bridge_notify_dispatch.bridge_notify_dispatch as bridge_notify_dispatch_2

