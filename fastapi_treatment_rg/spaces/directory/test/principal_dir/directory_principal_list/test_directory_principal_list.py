from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch
import spaces.directory.impl.principal_dir.directory_principal_list.directory_principal_list as directory_principal_list

def test_list_principals():
    fetch = directory_principal_fetch
    listing = directory_principal_list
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
