"""List items with owner / superuser filter. Hosts ItemMemory SoR."""

from __future__ import annotations

from dataclasses import dataclass, field
from datetime import UTC, datetime
from uuid import uuid4


@dataclass(frozen=True)
class ItemPublic:
    id: str
    title: str
    description: str | None
    owner_id: str
    created_at: datetime | None


@dataclass
class ItemRecord:
    id: str
    title: str
    description: str | None
    owner_id: str
    created_at: datetime = field(default_factory=lambda: datetime.now(UTC))


@dataclass
class ItemMemory:
    """Unit-test Protocol double only. Product path uses SQL item adapter (Phase 3E)."""

    by_id: dict[str, ItemRecord] = field(default_factory=dict)

    def to_public(self, row: ItemRecord) -> ItemPublic:
        return ItemPublic(
            id=row.id,
            title=row.title,
            description=row.description,
            owner_id=row.owner_id,
            created_at=row.created_at,
        )

    def list_rows(
        self,
        *,
        caller_id: str,
        is_superuser: bool,
        skip: int,
        limit: int,
        uow: object | None = None,
    ) -> tuple[list[ItemPublic], int]:
        del uow
        rows = sorted(self.by_id.values(), key=lambda r: r.created_at, reverse=True)
        if not is_superuser:
            rows = [r for r in rows if r.owner_id == caller_id]
        count = len(rows)
        sliced = rows[skip : skip + limit]
        return [self.to_public(r) for r in sliced], count

    def get(self, item_id: str, *, uow: object | None = None) -> ItemRecord | None:
        del uow
        return self.by_id.get(item_id)

    def create(
        self,
        *,
        owner_id: str,
        title: str,
        description: str | None,
        uow: object | None = None,
    ) -> ItemPublic:
        del uow
        rec = ItemRecord(
            id=str(uuid4()),
            title=title,
            description=description,
            owner_id=owner_id,
        )
        self.by_id[rec.id] = rec
        return self.to_public(rec)

    def update(
        self, item_id: str, patch: dict, *, uow: object | None = None
    ) -> ItemPublic | None:
        del uow
        row = self.by_id.get(item_id)
        if row is None:
            return None
        if "title" in patch and patch["title"] is not None:
            row.title = patch["title"]
        if "description" in patch:
            row.description = patch["description"]
        return self.to_public(row)

    def delete(self, item_id: str, *, uow: object | None = None) -> bool:
        del uow
        return self.by_id.pop(item_id, None) is not None

    def delete_by_owner(self, owner_id: str, *, uow: object | None = None) -> int:
        del uow
        victims = [i for i, r in self.by_id.items() if r.owner_id == owner_id]
        for i in victims:
            del self.by_id[i]
        return len(victims)


def new_item_memory() -> ItemMemory:
    return ItemMemory()


def list_items(
    store: ItemMemory,
    *,
    caller_id: str,
    is_superuser: bool,
    skip: int = 0,
    limit: int = 100,
    uow: object | None = None,
) -> tuple[list[ItemPublic], int]:
    return store.list_rows(
        caller_id=caller_id,
        is_superuser=is_superuser,
        skip=skip,
        limit=limit,
        uow=uow,
    )
