"""Unit tests for credential check (pwdlib Argon2+Bcrypt)."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))

from pwdlib.hashers.bcrypt import BcryptHasher

import spaces.identity.impl.authn_core.identity_credential_check.identity_credential_check as identity_credential_check


class _Store:
    def __init__(
        self, email: str, hashed_password: str, principal_id: str = "p1"
    ) -> None:
        self.email = email
        self.principal_id = principal_id
        self.hashes: dict[str, str] = {principal_id: hashed_password}
        self.by_email: dict[str, tuple[str, str, bool]] = {
            email: (principal_id, hashed_password, True)
        }

    def get_credential(
        self, email: str, *, uow: object | None = None
    ) -> tuple[str, str, bool] | None:
        del uow
        row = self.by_email.get(email)
        if row is None:
            return None
        principal_id, _, is_active = row
        return (principal_id, self.hashes[principal_id], is_active)

    def set_password_hash(
        self, principal_id: str, hashed_password: str, *, uow: object | None = None
    ) -> None:
        del uow
        self.hashes[principal_id] = hashed_password


def test_check_ok_and_miss() -> None:
    mod = identity_credential_check
    hashed = mod.hash_password("pw")
    assert hashed.startswith("$argon2")
    store = _Store("a@b.c", hashed)
    ref, _updated = mod.check_credentials("a@b.c", "pw", store)
    assert ref is not None
    ref2, _ = mod.check_credentials("a@b.c", "no", store)
    assert ref2 is None
    ref3, _ = mod.check_credentials("x@y.z", "pw", store)
    assert ref3 is None


def test_check_bcrypt_upgrades_to_argon2() -> None:
    mod = identity_credential_check
    bcrypt_hash = BcryptHasher().hash("pw")
    assert bcrypt_hash.startswith("$2")
    store = _Store("a@b.c", bcrypt_hash)
    ref, updated = mod.check_credentials("a@b.c", "pw", store)
    assert ref is not None
    assert updated is not None
    store.set_password_hash("p1", updated)
    assert store.hashes["p1"].startswith("$argon2")
