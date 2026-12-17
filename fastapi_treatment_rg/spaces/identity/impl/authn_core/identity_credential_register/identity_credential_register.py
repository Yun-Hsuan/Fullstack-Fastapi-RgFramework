"""Register credentials and verify current password (pwdlib Argon2+Bcrypt)."""

from __future__ import annotations

from typing import Any

from pwdlib import PasswordHash
from pwdlib.hashers.argon2 import Argon2Hasher
from pwdlib.hashers.bcrypt import BcryptHasher

password_hash = PasswordHash(
    (
        Argon2Hasher(),
        BcryptHasher(),
    )
)


def hash_password(password: str) -> str:
    return password_hash.hash(password)


def verify_password(
    plain_password: str, hashed_password: str
) -> tuple[bool, str | None]:
    return password_hash.verify_and_update(plain_password, hashed_password)


def register_credential(
    store: Any,
    principal_id: str,
    password: str,
    email: str | None = None,
    *,
    uow: Any = None,
) -> bool:
    hashed = hash_password(password)
    upsert = getattr(store, "upsert_credential", None)
    if callable(upsert) and email:
        upsert(principal_id, email, hashed, uow=uow)
        return True
    store.set_password_hash(principal_id, hashed, uow=uow)
    return True


def verify_current_password(
    store: Any, principal_id: str, password: str, *, uow: Any = None
) -> bool:
    row = store.get_credential_by_id(principal_id, uow=uow)
    if row is None:
        return False
    _, hashed = row
    verified, _ = verify_password(password, hashed)
    return verified
