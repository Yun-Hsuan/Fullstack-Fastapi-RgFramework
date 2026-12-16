"""Unit mirror for admin SPA mount at /admin (no Postgres required)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest
from fastapi import FastAPI
from fastapi.testclient import TestClient

_REPO = Path(__file__).resolve().parents[6]


def _load(rel: str):
    path = _REPO / rel
    spec = importlib.util.spec_from_file_location("site_" + path.stem, path)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    sys.modules[getattr(spec, "name", path.stem)] = mod
    spec.loader.exec_module(mod)
    return mod


@pytest.fixture()
def static_mod():
    return _load(
        "spaces/edge_public/impl/http_edge/tenant_surface/"
        "edge_static_admin/edge_static_admin.py"
    )


def _app_with_health_then_spa(static_mod) -> FastAPI:
    health = _load(
        "spaces/edge_public/impl/http_edge/tenant_surface/"
        "edge_utils_health/edge_utils_health.py"
    )
    app = FastAPI()
    app.include_router(health.build_health_router(), prefix="/api/v1")
    static_mod.mount_admin_spa(app)
    return app


def test_admin_spa_and_health(static_mod, tmp_path, monkeypatch):
    dist = tmp_path / "dist"
    dist.mkdir()
    (dist / "index.html").write_text(
        "<!doctype html><html><body><div id=\"admin-root\">ADMIN_MARKER</div></body></html>",
        encoding="utf-8",
    )
    monkeypatch.setattr(static_mod, "admin_dist_dir", lambda: dist)
    monkeypatch.delenv("ADMIN_SPA_REQUIRED", raising=False)
    client = TestClient(_app_with_health_then_spa(static_mod))
    r = client.get("/admin")
    assert r.status_code == 200
    assert "ADMIN_MARKER" in r.text
    h = client.get("/api/v1/utils/health-check/")
    assert h.status_code == 200
    assert h.json() is True


def test_required_missing_dist_raises(static_mod, tmp_path, monkeypatch):
    missing = tmp_path / "no-dist"
    monkeypatch.setattr(static_mod, "admin_dist_dir", lambda: missing)
    monkeypatch.setenv("ADMIN_SPA_REQUIRED", "1")
    with pytest.raises(RuntimeError, match="ADMIN_SPA_REQUIRED"):
        static_mod.mount_admin_spa(FastAPI())


def test_optional_missing_dist_health_ok(static_mod, tmp_path, monkeypatch):
    missing = tmp_path / "no-dist"
    monkeypatch.setattr(static_mod, "admin_dist_dir", lambda: missing)
    monkeypatch.delenv("ADMIN_SPA_REQUIRED", raising=False)
    client = TestClient(_app_with_health_then_spa(static_mod))
    h = client.get("/api/v1/utils/health-check/")
    assert h.status_code == 200
    assert h.json() is True
