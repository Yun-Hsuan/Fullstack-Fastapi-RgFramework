"""Site tests for substrate_asgi_factory."""

from __future__ import annotations

import importlib.util
from pathlib import Path

_REPO = Path(__file__).resolve().parents[4]
_IMPL = (
    _REPO
    / "impl/substrate/compose_runtime/substrate_asgi_factory"
    / "substrate_asgi_factory.py"
)


def _load_factory():
    spec = importlib.util.spec_from_file_location("substrate_asgi_factory", _IMPL)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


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
