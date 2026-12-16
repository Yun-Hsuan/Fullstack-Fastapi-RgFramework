from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def test_mint_and_decode():
    path = (
        _REPO
        / "spaces/identity/impl/authn_core/identity_token_mint/"
        / "identity_token_mint.py"
    )
    spec = importlib.util.spec_from_file_location("tok", path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    import sys
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    token = mod.mint_access_token("abc", 30, "secret")
    assert mod.decode_access_token(token, "secret") == "abc"
