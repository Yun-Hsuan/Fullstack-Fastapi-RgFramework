"""Unit tests for edge_settings_load env mapping."""

from __future__ import annotations

import importlib.util
from pathlib import Path

import pytest

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/edge_public/impl/http_edge/edge_settings_load"
    / "edge_settings_load.py"
)


def _load():
    import sys

    spec = importlib.util.spec_from_file_location("edge_settings_load", _IMPL)
    assert spec is not None and spec.loader is not None
    mod = importlib.util.module_from_spec(spec)
    sys.modules["edge_settings_load"] = mod
    spec.loader.exec_module(mod)
    return mod


def test_emails_enabled_requires_smtp_and_from(monkeypatch):
    mod = _load()
    monkeypatch.setenv("SECRET_KEY", "unit-test-secret-key-32-bytes-ok!")
    monkeypatch.setenv("FASTAPI_ENV", "development")
    monkeypatch.delenv("SMTP_HOST", raising=False)
    monkeypatch.delenv("EMAILS_FROM_EMAIL", raising=False)
    s = mod.load_settings()
    assert s.emails_enabled is False
    monkeypatch.setenv("SMTP_HOST", "smtp.example.com")
    monkeypatch.setenv("EMAILS_FROM_EMAIL", "noreply@example.com")
    s2 = mod.load_settings()
    assert s2.emails_enabled is True


def test_changethis_secret_fails_outside_development(monkeypatch):
    mod = _load()
    monkeypatch.setenv("SECRET_KEY", "changethis")
    monkeypatch.delenv("FASTAPI_ENV", raising=False)
    with pytest.raises(ValueError, match="changethis"):
        mod.load_settings()


def test_no_hardcoded_phase3a_secret_in_impl():
    text = _IMPL.read_text(encoding="ascii")
    assert "phase3a-secret-key-change-me" not in text
