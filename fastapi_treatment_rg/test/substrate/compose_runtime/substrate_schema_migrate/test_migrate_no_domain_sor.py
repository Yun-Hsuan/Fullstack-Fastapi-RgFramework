"""Fail-closed: substrate migrate site must not load Domain SoR or seed."""

from __future__ import annotations

from pathlib import Path

_REPO = Path(__file__).resolve().parents[4]
_SRC = (
    _REPO
    / "impl/substrate/compose_runtime/substrate_schema_migrate/"
    / "substrate_schema_migrate.py"
)


def test_migrate_site_has_no_domain_sor():
    text = _SRC.read_text(encoding="utf-8")
    for line in text.splitlines():
        if line.lstrip().startswith("#"):
            continue
        assert "spaces/" not in line
        assert "create_profile" not in line
        assert "seed_first_superuser" not in line
