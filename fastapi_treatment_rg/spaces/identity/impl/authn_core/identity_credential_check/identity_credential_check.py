"""Verify email/password credentials (pwdlib Argon2+Bcrypt, baseline-aligned)."""

from __future__ import annotations

from dataclasses import dataclass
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

# Baseline crud.DUMMY_HASH — missing-user timing posture.
DUMMY_HASH = (
    "$argon2id$v=19$m=65536,t=3,p=4$MjQyZWE1MzBjYjJlZTI0Yw"
    "$YTU4NGM5ZTZmYjE2NzZlZjY0ZWY3ZGRkY2U2OWFjNjk"
)


@dataclass(frozen=True)
class PrincipalRef:
    principal_id: str
    email: str
    is_active: bool


class CredentialStore(Protocol):
    def get_credential(
        self, email: str, *, uow: object | None = None
    ) -> tuple[str, str, bool] | None:
        """Return (principal_id, hashed_password, is_active) or None."""

    def set_password_hash(
        self, principal_id: str, hashed_password: str, *, uow: object | None = None
    ) -> None:
        """Persist updated password hash (rehash path)."""


def hash_password(password: str) -> str:
    return password_hash.hash(password)


def verify_password(
    plain_password: str, hashed_password: str
) -> tuple[bool, str | None]:
    return password_hash.verify_and_update(plain_password, hashed_password)


def check_credentials(
    email: str,
    password: str,
    store: CredentialStore,
    *,
    uow: object | None = None,
) -> tuple[PrincipalRef | None, str | None]:
    """Return (principal_ref, updated_hash). Caller applies updated_hash in a short UoW.

    Password verify runs while uow may still be open for the get; callers that must
    not hold UoW across Argon2 should load the hash under a short UoW, then call
    verify_password separately. Login edge uses bridge-level short TX for rehash.
    """
    row = store.get_credential(email, uow=uow)
    if not row:
        verify_password(password, DUMMY_HASH)
        return None, None
    principal_id, hashed_password, is_active = row
    verified, updated_password_hash = verify_password(password, hashed_password)
    if not verified:
        return None, None
    return (
        PrincipalRef(principal_id=principal_id, email=email, is_active=is_active),
        updated_password_hash,
    )
