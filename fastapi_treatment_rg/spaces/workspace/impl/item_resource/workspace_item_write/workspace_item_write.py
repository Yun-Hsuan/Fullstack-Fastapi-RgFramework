"""Create / update / delete items; cascade delete_by_owner."""

from __future__ import annotations

from typing import Any


def create_item(
    store: Any,
    *,
    owner_id: str,
    title: str,
    description: str | None,
) -> Any:
    return store.create(owner_id=owner_id, title=title, description=description)


def update_item(
    store: Any,
    *,
    item_id: str,
    caller_id: str,
    is_superuser: bool,
    patch: dict,
) -> Any:
    row = store.get(item_id)
    if row is None:
        return "not_found"
    if not is_superuser and row.owner_id != caller_id:
        return "forbidden"
    return store.update(item_id, patch)


def delete_item(
    store: Any,
    *,
    item_id: str,
    caller_id: str,
    is_superuser: bool,
) -> Any:
    row = store.get(item_id)
    if row is None:
        return "not_found"
    if not is_superuser and row.owner_id != caller_id:
        return "forbidden"
    store.delete(item_id)
    return "ok"


def delete_by_owner(store: Any, *, owner_id: str) -> int:
    return store.delete_by_owner(owner_id)
