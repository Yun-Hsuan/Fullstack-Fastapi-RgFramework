from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch
import spaces.identity.impl.authn_core.identity_credential_register.identity_credential_register as identity_credential_register

def test_register_and_verify():
    fetch = directory_principal_fetch
    reg = identity_credential_register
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
