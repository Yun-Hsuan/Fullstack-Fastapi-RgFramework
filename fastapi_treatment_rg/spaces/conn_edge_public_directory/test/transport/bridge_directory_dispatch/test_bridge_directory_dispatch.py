"""Site unit: directory connector fetch_by_email via memory SoR."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    spec = importlib.util.spec_from_file_location("site_" + path.stem, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def test_fetch_by_email_roundtrip():
    bridge = _load(
        "spaces/conn_edge_public_directory/impl/transport/"
        "bridge_directory_dispatch/bridge_directory_dispatch.py"
    )
    fetch = _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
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
