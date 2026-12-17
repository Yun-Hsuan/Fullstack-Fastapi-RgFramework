"""Unit tests for credential check."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.identity.impl.authn_core.identity_credential_check.identity_credential_check as identity_credential_check

def test_check_ok_and_miss():
    mod = _mod()
    store = _Store("a@b.c", mod.hash_password("pw"))
    assert mod.check_credentials("a@b.c", "pw", store) is not None
    assert mod.check_credentials("a@b.c", "no", store) is None
    assert mod.check_credentials("x@y.z", "pw", store) is None
