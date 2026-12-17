from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import spaces.identity.impl.authn_core.identity_recovery_flow.identity_recovery_flow as identity_recovery_flow

def test_recovery_roundtrip():
    mod = identity_recovery_flow
    tok = mod.issue_recovery_token("u@e.com", "secret")
    assert mod.verify_recovery_token(tok, "secret") == "u@e.com"
    assert mod.verify_recovery_token("bad", "secret") is None
