"""Site unit: identity-directory connector hash_password forward."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load_bridge():
    path = (
        _REPO
        / "spaces/conn_identity_directory/impl/transport/"
        / "bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
    )
    spec = importlib.util.spec_from_file_location("br_id_dir", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def test_hash_password_forward():
    mod = _load_bridge()
    out = mod.dispatch({"routing_key": "hash_password", "password": "secret"})
    assert "hashed_password" in out
    assert out["hashed_password"] != "secret"
