"""Create / update / delete items; cascade delete_by_owner."""

from __future__ import annotations

from typing import Any


def create_item(
    store: Any,
    *,
    owner_id: str,
    title: str,
    description: str | None,
    uow: Any = None,
) -> Any:
    return store.create(
        owner_id=owner_id, title=title, description=description, uow=uow
    )


def update_item(
    store: Any,
    *,
    item_id: str,
    caller_id: str,
    is_superuser: bool,
    patch: dict,
    uow: Any = None,
) -> Any:
    row = store.get(item_id, uow=uow)
    if row is None:
        return "not_found"
    if not is_superuser and row.owner_id != caller_id:
        return "forbidden"
    return store.update(item_id, patch, uow=uow)


def delete_item(
    store: Any,
    *,
    item_id: str,
    caller_id: str,
    is_superuser: bool,
    uow: Any = None,
) -> Any:
    row = store.get(item_id, uow=uow)
    if row is None:
        return "not_found"
    if not is_superuser and row.owner_id != caller_id:
        return "forbidden"
    store.delete(item_id, uow=uow)
    return "ok"


def delete_by_owner(store: Any, *, owner_id: str, uow: Any = None) -> int:
    return store.delete_by_owner(owner_id, uow=uow)
