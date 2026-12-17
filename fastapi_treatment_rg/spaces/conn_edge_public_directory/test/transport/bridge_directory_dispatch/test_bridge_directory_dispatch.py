"""Site unit: directory connector fetch_by_email via memory SoR."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.conn_edge_public_directory.impl.transport.bridge_directory_dispatch.bridge_directory_dispatch as bridge_directory_dispatch
import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch

def test_fetch_by_email_roundtrip():
    bridge = bridge_directory_dispatch
    fetch = directory_principal_fetch
    store = fetch.PlatformMemory()
    created = store.create_profile(
        email="dir@example.com",
        full_name="Dir",
        is_active=True,
        is_superuser=False,
        hashed_password="x",
    )
    assert created != "conflict"
    missing = bridge.dispatch(
        {"routing_key": "fetch_by_email", "email": "none@example.com", "store": store}
    )
    assert missing["principal"] is None
    hit = bridge.dispatch(
        {"routing_key": "fetch_by_email", "email": "dir@example.com", "store": store}
    )
    assert hit["principal"]["email"] == "dir@example.com"
    assert hit["principal"]["id"] == created.id
