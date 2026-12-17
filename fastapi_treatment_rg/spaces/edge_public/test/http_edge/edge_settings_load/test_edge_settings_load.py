"""Unit tests for edge_settings_load env mapping."""

from __future__ import annotations

import sys
from pathlib import Path

_IMPORT_ROOT = Path(__file__).resolve()
while _IMPORT_ROOT != _IMPORT_ROOT.parent and not (_IMPORT_ROOT / "scripts" / "uv").is_file():
    _IMPORT_ROOT = _IMPORT_ROOT.parent
sys.path.insert(0, str(_IMPORT_ROOT))



import pytest

import spaces.edge_public.impl.http_edge.edge_settings_load.edge_settings_load as edge_settings_load_2

_REPO = Path(__file__).resolve().parents[5]
_IMPL = (
    _REPO
    / "spaces/edge_public/impl/http_edge/edge_settings_load"
    / "edge_settings_load.py"
)

def test_changethis_secret_fails_outside_development(monkeypatch):
    mod = _load()
    monkeypatch.setenv("SECRET_KEY", "changethis")
    monkeypatch.delenv("FASTAPI_ENV", raising=False)
    with pytest.raises(ValueError, match="changethis"):
        mod.load_settings()

def test_no_hardcoded_phase3a_secret_in_impl():
    text = _IMPL.read_text(encoding="ascii")
    assert "phase3a-secret-key-change-me" not in text
