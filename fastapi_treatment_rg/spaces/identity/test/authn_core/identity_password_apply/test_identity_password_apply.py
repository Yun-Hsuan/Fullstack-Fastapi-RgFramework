from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


class _Store:
    def __init__(self) -> None:
        self.hashes: dict[str, str] = {}

    def set_password_hash(self, principal_id: str, hashed_password: str) -> None:
        self.hashes[principal_id] = hashed_password


def test_apply_password():
    path = (
        _REPO
        / "spaces/identity/impl/authn_core/identity_password_apply/"
        / "identity_password_apply.py"
    )
    spec = importlib.util.spec_from_file_location("pw", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    store = _Store()
    assert mod.apply_password("p1", "new", store) is True
    assert "p1" in store.hashes
