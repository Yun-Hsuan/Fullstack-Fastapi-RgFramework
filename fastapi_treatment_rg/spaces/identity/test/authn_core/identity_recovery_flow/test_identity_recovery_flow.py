from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_recovery_roundtrip():
    path = (
        _REPO
        / "spaces/identity/impl/authn_core/identity_recovery_flow/"
        / "identity_recovery_flow.py"
    )
    spec = importlib.util.spec_from_file_location("rec", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    tok = mod.issue_recovery_token("u@e.com", "secret")
    assert mod.verify_recovery_token(tok, "secret") == "u@e.com"
    assert mod.verify_recovery_token("bad", "secret") is None
