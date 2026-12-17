from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch
import spaces.directory.impl.principal_dir.directory_principal_write.directory_principal_write as directory_principal_write

def test_create_update_delete():
    fetch = directory_principal_fetch
    write = directory_principal_write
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
