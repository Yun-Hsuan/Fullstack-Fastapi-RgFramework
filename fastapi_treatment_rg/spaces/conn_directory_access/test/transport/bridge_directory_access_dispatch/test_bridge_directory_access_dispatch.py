"""Fail-closed unit tests for bridge_directory_access_dispatch."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import pytest

import spaces.conn_directory_access.impl.transport.bridge_directory_access_dispatch.bridge_directory_access_dispatch as bridge_directory_access_dispatch_2

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/conn_directory_access/impl/transport/bridge_directory_access_dispatch"
    / "bridge_directory_access_dispatch.py"
)

def test_no_domain_impl_substring():
    text = _IMPL.read_text(encoding="ascii")
    for frag in (
        "spaces/identity/impl",
        "spaces/directory/impl",
        "spaces/notify/impl",
        "spaces/access/impl",
        "spaces/audit/impl",
        "spaces/workspace/impl",
    ):
        assert frag not in text
