"""Unit: seed fail-loud without DATABASE_URL; no foreign Domain path strings."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]
_SRC = (
    _REPO
    / "spaces/directory/impl/principal_dir/directory_principal_seed"
    / "directory_principal_seed.py"
)


def _load():
    name = "site_directory_principal_seed_test"
    spec = importlib.util.spec_from_file_location(name, _SRC)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


def test_seed_fail_loud_without_database_url(monkeypatch):
    mod = _load()
    monkeypatch.delenv("DATABASE_URL", raising=False)
    try:
        mod.seed_first_superuser()
        assert False, "expected RuntimeError"
    except RuntimeError as exc:
        assert "DATABASE_URL" in str(exc)


def test_seed_has_no_foreign_domain_impl_paths():
    text = _SRC.read_text(encoding="utf-8")
    assert "spaces/identity/impl" not in text
    assert "spaces/workspace/impl" not in text
    assert 'source_kind = "EXTERNAL"' not in text
