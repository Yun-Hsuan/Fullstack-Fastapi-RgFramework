"""Verify email/password credentials (Phase 3A).

Daylight: pbkdf2_hmac stand-in vs baseline pwdlib argon2/bcrypt.
"""

from __future__ import annotations

import hashlib
import hmac
from dataclasses import dataclass
from typing import Protocol


# Argon2-shaped dummy not used; fixed pbkdf2 digest for missing-user path.
_DUMMY_SALT = b"phase3a-dummy-salt"
_DUMMY_HASH = hashlib.pbkdf2_hmac("sha256", b"missing-user", _DUMMY_SALT, 120000)


@dataclass(frozen=True)
class PrincipalRef:
    principal_id: str
    email: str
    is_active: bool


class CredentialStore(Protocol):
    def get_credential(self, email: str) -> tuple[str, str, bool] | None:
        """Return (principal_id, hashed_password, is_active) or None."""

    def set_password_hash(self, principal_id: str, hashed_password: str) -> None:
        """Persist updated password hash (rehash path)."""


def hash_password(password: str, salt: bytes = b"phase3a-static-salt") -> str:
    digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, 120000)
    return f"pbkdf2${salt.hex()}${digest.hex()}"


def _verify(plain: str, hashed: str) -> bool:
    try:
        kind, salt_hex, digest_hex = hashed.split("$", 2)
    except ValueError:
        return False
    if kind != "pbkdf2":
        return False
    salt = bytes.fromhex(salt_hex)
    expected = bytes.fromhex(digest_hex)
    got = hashlib.pbkdf2_hmac("sha256", plain.encode("utf-8"), salt, 120000)
    return hmac.compare_digest(got, expected)


def check_credentials(
    email: str, password: str, store: CredentialStore
) -> PrincipalRef | None:
    row = store.get_credential(email)
    if not row:
        _verify(password, f"pbkdf2${_DUMMY_SALT.hex()}${_DUMMY_HASH.hex()}")
        return None
    principal_id, hashed_password, is_active = row
    if not _verify(password, hashed_password):
        return None
    return PrincipalRef(
        principal_id=principal_id, email=email, is_active=is_active
    )
