from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_fetch_by_email():
    path = (
        _REPO
        / "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        / "directory_principal_fetch.py"
    )
    spec = importlib.util.spec_from_file_location("dir", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)

    class Store:
        def get_by_email(self, email: str):
            if email == "a@b.c":
                return mod.PrincipalPublic("1", "a@b.c", True, False, None)
            return None

        def get_by_id(self, principal_id: str):
            return None

    assert mod.fetch_by_email("a@b.c", Store()) is not None
    assert mod.fetch_by_email("x", Store()) is None
