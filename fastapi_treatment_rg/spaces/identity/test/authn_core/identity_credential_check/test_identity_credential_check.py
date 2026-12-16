"""Unit tests for credential check."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/identity/impl/authn_core/identity_credential_check/"
        / "identity_credential_check.py"
    )
    spec = importlib.util.spec_from_file_location("cred", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


class _Store:
    def __init__(self, email: str, hashed: str) -> None:
        self.email = email
        self.hashed = hashed

    def get_credential(self, email: str):
        if email != self.email:
            return None
        return ("pid-1", self.hashed, True)

    def set_password_hash(self, principal_id: str, hashed_password: str) -> None:
        self.hashed = hashed_password


def test_check_ok_and_miss():
    mod = _mod()
    store = _Store("a@b.c", mod.hash_password("pw"))
    assert mod.check_credentials("a@b.c", "pw", store) is not None
    assert mod.check_credentials("a@b.c", "no", store) is None
    assert mod.check_credentials("x@y.z", "pw", store) is None
