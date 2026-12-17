"""Fail-closed smoke for bridge_identity_dispatch."""
from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

import pytest

import spaces.conn_edge_admin_identity.impl.transport.bridge_identity_dispatch.bridge_identity_dispatch as bridge_identity_dispatch_2

