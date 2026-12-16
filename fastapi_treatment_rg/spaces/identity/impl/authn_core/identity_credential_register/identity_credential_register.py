"""Register credentials and verify current password (pbkdf2 daylight)."""

from __future__ import annotations

import hashlib
import hmac
from typing import Any


def _hash_password(password: str, salt: bytes = b"phase3a-static-salt") -> str:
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


def hash_password(password: str) -> str:
    return _hash_password(password)


def register_credential(
    store: Any, principal_id: str, password: str, email: str | None = None
) -> bool:
    hashed = _hash_password(password)
    upsert = getattr(store, "upsert_credential", None)
    if callable(upsert) and email:
        upsert(principal_id, email, hashed)
        return True
    store.set_password_hash(principal_id, hashed)
    return True


def verify_current_password(store: Any, principal_id: str, password: str) -> bool:
    row = store.get_credential_by_id(principal_id)
    if row is None:
        return False
    _, hashed = row
    return _verify(password, hashed)
