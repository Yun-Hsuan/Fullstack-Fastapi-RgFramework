from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.identity.impl.authn_core.identity_token_mint.identity_token_mint as identity_token_mint

def test_mint_and_decode():
    mod = identity_token_mint
    token = mod.mint_access_token("abc", 30, "secret")
    assert mod.decode_access_token(token, "secret") == "abc"
