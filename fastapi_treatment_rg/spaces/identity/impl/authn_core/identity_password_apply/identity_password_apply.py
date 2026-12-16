"""Apply a new password hash for a principal."""

from __future__ import annotations

import hashlib
from typing import Protocol


class CredentialStore(Protocol):
    def set_password_hash(self, principal_id: str, hashed_password: str) -> None:
        ...


def _hash_password(password: str, salt: bytes = b"phase3a-static-salt") -> str:
    digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, 120000)
    return f"pbkdf2${salt.hex()}${digest.hex()}"


def apply_password(
    principal_id: str, new_password: str, store: CredentialStore
) -> bool:
    store.set_password_hash(principal_id, _hash_password(new_password))
    return True
