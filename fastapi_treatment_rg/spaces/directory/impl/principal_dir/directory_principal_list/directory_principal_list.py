"""List principals (profile SoR)."""

from __future__ import annotations

from typing import Any


def list_principals(
    store: Any, skip: int = 0, limit: int = 100, *, uow: Any = None
) -> tuple[list, int]:
    return store.list_rows(skip=skip, limit=limit, uow=uow)
