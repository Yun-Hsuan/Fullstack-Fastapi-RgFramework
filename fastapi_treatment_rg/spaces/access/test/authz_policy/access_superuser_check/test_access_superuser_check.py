from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]


def _mod():
    path = (
        _REPO
        / "spaces/access/impl/authz_policy/access_superuser_check/"
        / "access_superuser_check.py"
    )
    spec = importlib.util.spec_from_file_location("acc", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


def test_require_superuser():
    mod = _mod()
    mod.require_superuser(is_superuser=True, is_active=True)
    with pytest.raises(mod.PrivilegeError) as exc:
        mod.require_superuser(is_superuser=False, is_active=True)
    assert exc.value.status_code == 403
