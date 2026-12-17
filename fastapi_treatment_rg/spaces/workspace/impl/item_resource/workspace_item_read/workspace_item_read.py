"""Read one item with ownership gate."""

from __future__ import annotations

from typing import Any


def read_item(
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
    return store.to_public(row)
