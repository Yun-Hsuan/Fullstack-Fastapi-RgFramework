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


def test_create_update_delete():
    fetch = _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
    write = _load(
        "spaces/directory/impl/principal_dir/directory_principal_write/"
        "directory_principal_write.py"
    )
    store = fetch.PlatformMemory()
    created = write.create_principal(
        store,
        email="a@b.c",
        full_name="A",
        is_active=True,
        is_superuser=False,
        hashed_password="h",
    )
    assert created.email == "a@b.c"
    assert write.create_principal(
        store,
        email="a@b.c",
        full_name=None,
        is_active=True,
        is_superuser=False,
        hashed_password="h",
    ) == "conflict"
    updated = write.update_principal(
        store, created.id, {"full_name": "B"}
    )
    assert updated.full_name == "B"
    assert write.delete_principal(store, created.id) is True
