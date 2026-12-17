from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.identity.impl.authn_core.identity_password_apply.identity_password_apply as identity_password_apply


class _Store:
    def __init__(self) -> None:
        self.hashes: dict[str, str] = {}

    def set_password_hash(
        self, principal_id: str, hashed_password: str, *, uow: object | None = None
    ) -> None:
        del uow
        self.hashes[principal_id] = hashed_password


def test_apply_password() -> None:
    mod = identity_password_apply
    store = _Store()
    assert mod.apply_password("p1", "new", store) is True
    assert "p1" in store.hashes
    assert store.hashes["p1"].startswith("$argon2")
