from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.directory.impl.principal_dir.directory_principal_fetch.directory_principal_fetch as directory_principal_fetch

def test_fetch_by_email():
    mod = directory_principal_fetch

    class Store:
        def get_by_email(self, email: str):
            if email == "a@b.c":
                return mod.PrincipalPublic("1", "a@b.c", True, False, None)
            return None

        def get_by_id(self, principal_id: str):
            return None

    assert mod.fetch_by_email("a@b.c", Store()) is not None
    assert mod.fetch_by_email("x", Store()) is None
