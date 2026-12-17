"""Lookup principal profile by email/id. Hosts PlatformMemory SoR facet (profile)."""

from __future__ import annotations

from dataclasses import dataclass, field
from datetime import UTC, datetime
from typing import Protocol
from uuid import uuid4


@dataclass(frozen=True)
class PrincipalPublic:
    id: str
    email: str
    is_active: bool
    is_superuser: bool
    full_name: str | None = None


@dataclass
class UserRecord:
    """Backing row. hashed_password is identity SoR facet; profile fields are directory."""

    id: str
    email: str
    hashed_password: str
    is_active: bool = True
    is_superuser: bool = False
    full_name: str | None = None
    created_at: datetime = field(default_factory=lambda: datetime.now(UTC))


class PrincipalStore(Protocol):
    def get_by_email(self, email: str, *, uow: object | None = None) -> PrincipalPublic | None: ...

    def get_by_id(self, principal_id: str, *, uow: object | None = None) -> PrincipalPublic | None: ...


@dataclass
class PlatformMemory:
    """Unit-test Protocol double only. Product path uses SQL adapters (Phase 3E)."""

    by_email: dict[str, UserRecord] = field(default_factory=dict)
    by_id: dict[str, UserRecord] = field(default_factory=dict)

    def get_credential(self, email: str, *, uow: object | None = None) -> tuple[str, str, bool] | None:
        row = self.by_email.get(email)
        if row is None:
            return None
        return row.id, row.hashed_password, row.is_active

    def get_credential_by_id(self, principal_id: str, *, uow: object | None = None) -> tuple[str, str] | None:
        row = self.by_id.get(principal_id)
        if row is None:
            return None
        return row.id, row.hashed_password

    def set_password_hash(self, principal_id: str, hashed_password: str, *, uow: object | None = None) -> None:
        row = self.by_id[principal_id]
        row.hashed_password = hashed_password

    def upsert_credential(
        self, principal_id: str, email: str, hashed_password: str, *, uow: object | None = None
    ) -> None:
        row = self.by_id.get(principal_id)
        if row is None:
            raise KeyError(principal_id)
        if email != row.email:
            del self.by_email[row.email]
            row.email = email
            self.by_email[email] = row
        row.hashed_password = hashed_password

    def update_email(self, principal_id: str, email: str, *, uow: object | None = None) -> None:
        row = self.by_id.get(principal_id)
        if row is None:
            return
        if email != row.email:
            del self.by_email[row.email]
            row.email = email
            self.by_email[email] = row

    def delete_credential(self, principal_id: str, *, uow: object | None = None) -> bool:
        # Memory co-hosts facets; credential delete is a no-op until profile delete.
        return principal_id in self.by_id

    def get_by_email(self, email: str, *, uow: object | None = None) -> PrincipalPublic | None:
        row = self.by_email.get(email)
        if row is None:
            return None
        return PrincipalPublic(
            id=row.id,
            email=row.email,
            is_active=row.is_active,
            is_superuser=row.is_superuser,
            full_name=row.full_name,
        )

    def get_by_id(self, principal_id: str, *, uow: object | None = None) -> PrincipalPublic | None:
        row = self.by_id.get(principal_id)
        if row is None:
            return None
        return PrincipalPublic(
            id=row.id,
            email=row.email,
            is_active=row.is_active,
            is_superuser=row.is_superuser,
            full_name=row.full_name,
        )

    def list_rows(self, skip: int, limit: int, *, uow: object | None = None) -> tuple[list[PrincipalPublic], int]:
        rows = sorted(self.by_id.values(), key=lambda r: r.created_at, reverse=True)
        count = len(rows)
        sliced = rows[skip : skip + limit]
        return (
            [
                PrincipalPublic(
                    id=r.id,
                    email=r.email,
                    is_active=r.is_active,
                    is_superuser=r.is_superuser,
                    full_name=r.full_name,
                )
                for r in sliced
            ],
            count,
        )

    def create_profile(
        self,
        *,
        email: str,
        full_name: str | None,
        is_active: bool,
        is_superuser: bool,
        hashed_password: str,
        principal_id: str | None = None,
        uow: object | None = None,
    ) -> PrincipalPublic | str:
        del uow
        if email in self.by_email:
            return "conflict"
        pid = principal_id or str(uuid4())
        rec = UserRecord(
            id=pid,
            email=email,
            hashed_password=hashed_password,
            is_active=is_active,
            is_superuser=is_superuser,
            full_name=full_name,
        )
        self.by_email[email] = rec
        self.by_id[pid] = rec
        return PrincipalPublic(
            id=rec.id,
            email=rec.email,
            is_active=rec.is_active,
            is_superuser=rec.is_superuser,
            full_name=rec.full_name,
        )

    def update_profile(self, principal_id: str, patch: dict, *, uow: object | None = None) -> PrincipalPublic | str:
        row = self.by_id.get(principal_id)
        if row is None:
            return "not_found"
        if "email" in patch and patch["email"] is not None:
            new_email = patch["email"]
            existing = self.by_email.get(new_email)
            if existing is not None and existing.id != principal_id:
                return "conflict"
            if new_email != row.email:
                del self.by_email[row.email]
                row.email = new_email
                self.by_email[new_email] = row
        if "full_name" in patch:
            row.full_name = patch["full_name"]
        if "is_active" in patch and patch["is_active"] is not None:
            row.is_active = patch["is_active"]
        if "is_superuser" in patch and patch["is_superuser"] is not None:
            row.is_superuser = patch["is_superuser"]
        if "hashed_password" in patch and patch["hashed_password"] is not None:
            row.hashed_password = patch["hashed_password"]
        return PrincipalPublic(
            id=row.id,
            email=row.email,
            is_active=row.is_active,
            is_superuser=row.is_superuser,
            full_name=row.full_name,
        )

    def delete_profile(self, principal_id: str, *, uow: object | None = None) -> bool:
        row = self.by_id.pop(principal_id, None)
        if row is None:
            return False
        self.by_email.pop(row.email, None)
        return True

    def upsert(self, record: UserRecord) -> None:
        self.by_email[record.email] = record
        self.by_id[record.id] = record


def fetch_by_email(email: str, store: PrincipalStore, *, uow: object | None = None) -> PrincipalPublic | None:
    return store.get_by_email(email, uow=uow)


def fetch_by_id(principal_id: str, store: PrincipalStore, *, uow: object | None = None) -> PrincipalPublic | None:
    return store.get_by_id(principal_id, uow=uow)


def new_platform_memory() -> PlatformMemory:
    return PlatformMemory()
