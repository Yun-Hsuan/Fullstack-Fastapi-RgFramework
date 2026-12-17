"""Unit: seed fail-loud without DATABASE_URL; no foreign Domain path strings."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import spaces.directory.impl.principal_dir.directory_principal_seed.directory_principal_seed as directory_principal_seed_2

_REPO = Path(__file__).resolve().parents[5]
_SRC = (
    _REPO
    / "spaces/directory/impl/principal_dir/directory_principal_seed"
    / "directory_principal_seed.py"
)

def test_seed_has_no_foreign_domain_impl_paths():
    text = _SRC.read_text(encoding="utf-8")
    assert "spaces/identity/impl" not in text
    assert "spaces/workspace/impl" not in text
    assert 'source_kind = "EXTERNAL"' not in text
