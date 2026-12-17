"""DUMMY: pure type aliases need no behavioral assert."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.platform_types.impl.shared_types.platform_shared_dto.platform_shared_dto as platform_shared_dto

# DUMMY: PrincipalId and EmailAddress are inert aliases only;
# no runtime behavior to exercise under Cross-Port parity.

def test_dummy_platform_shared_dto_aliases_exist():
    mod = platform_shared_dto
    
    assert mod.PrincipalId is str
    assert mod.EmailAddress is str
