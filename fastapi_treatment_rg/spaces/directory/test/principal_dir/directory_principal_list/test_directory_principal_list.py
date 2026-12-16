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


def test_list_principals():
    fetch = _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
    listing = _load(
        "spaces/directory/impl/principal_dir/directory_principal_list/"
        "directory_principal_list.py"
    )
    store = fetch.PlatformMemory()
    store.create_profile(
        email="a@b.c",
        full_name=None,
        is_active=True,
        is_superuser=False,
        hashed_password="x",
    )
    rows, count = listing.list_principals(store, 0, 10)
    assert count == 1
    assert rows[0].email == "a@b.c"
