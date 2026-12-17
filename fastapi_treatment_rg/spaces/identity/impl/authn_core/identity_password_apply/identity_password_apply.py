"""Apply a new password hash for a principal (pwdlib Argon2+Bcrypt)."""

from __future__ import annotations

from typing import Protocol

from pwdlib import PasswordHash
from pwdlib.hashers.argon2 import Argon2Hasher
from pwdlib.hashers.bcrypt import BcryptHasher

password_hash = PasswordHash(
    (
        Argon2Hasher(),
        BcryptHasher(),
    )
)


class CredentialStore(Protocol):
    def set_password_hash(
        self, principal_id: str, hashed_password: str, *, uow: object | None = None
    ) -> None:
        ...


def apply_password(
    principal_id: str,
    new_password: str,
    store: CredentialStore,
    *,
    uow: object | None = None,
) -> bool:
    store.set_password_hash(
        principal_id, password_hash.hash(new_password), uow=uow
    )
    return True
