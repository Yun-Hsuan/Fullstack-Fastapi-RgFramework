"""Create/update/delete principal profiles (no password hashing here)."""

from __future__ import annotations

from typing import Any


def create_principal(
    store: Any,
    *,
    email: str,
    full_name: str | None,
    is_active: bool,
    is_superuser: bool,
    hashed_password: str,
    principal_id: str | None = None,
    uow: Any = None,
) -> Any:
    return store.create_profile(
        email=email,
        full_name=full_name,
        is_active=is_active,
        is_superuser=is_superuser,
        hashed_password=hashed_password,
        principal_id=principal_id,
        uow=uow,
    )


def update_principal(
    store: Any, principal_id: str, patch: dict, *, uow: Any = None
) -> Any:
    return store.update_profile(principal_id, patch, uow=uow)


def delete_principal(store: Any, principal_id: str, *, uow: Any = None) -> bool:
    return store.delete_profile(principal_id, uow=uow)
