from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load(rel: str):
    path = _REPO / rel
    name = "site_" + path.stem
    spec = importlib.util.spec_from_file_location(name, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def test_register_and_verify():
    fetch = _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
    reg = _load(
        "spaces/identity/impl/authn_core/identity_credential_register/"
        "identity_credential_register.py"
    )
    store = fetch.PlatformMemory()
    created = store.create_profile(
        email="a@b.c",
        full_name=None,
        is_active=True,
        is_superuser=False,
        hashed_password="pending",
    )
    assert reg.register_credential(store, created.id, "secret") is True
    assert reg.verify_current_password(store, created.id, "secret") is True
    assert reg.verify_current_password(store, created.id, "wrong") is False
