"""Fail-closed: edge_login must not load directory Domain impl paths."""

from __future__ import annotations

from pathlib import Path

_REPO = Path(__file__).resolve().parents[6]
_SRC = (
    _REPO
    / "spaces/edge_public/impl/http_edge/tenant_surface/"
    / "edge_login_route/edge_login_route.py"
)


def test_edge_login_has_no_directory_domain_path():
    text = _SRC.read_text(encoding="utf-8")
    assert "spaces/directory/impl" not in text
    assert "directory_principal_fetch" not in text
