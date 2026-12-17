"""Site tests for substrate_asgi_factory."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))


import impl.substrate.compose_runtime.substrate_asgi_factory.substrate_asgi_factory as substrate_asgi_factory_2

def _load_factory():
    return substrate_asgi_factory_2
def test_create_app_callable():
    mod = _load_factory()
    assert callable(mod.create_app)

def test_create_app_invokes_load_dotenv(monkeypatch):
    mod = _load_factory()
    calls: list[int] = []
    sentinel = object()

    monkeypatch.setattr(mod, "load_dotenv", lambda: calls.append(1))

    class _FakeBridge:
        def create_asgi_app(self, **_kwargs):
            return sentinel

    monkeypatch.setattr(mod, "_bridge_mod", lambda: _FakeBridge())
    out = mod.create_app()
    assert calls == [1]
    assert out is sentinel
