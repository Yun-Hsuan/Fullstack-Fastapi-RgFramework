"""ADAPTER: bind principal to tenant scope under isolation mode."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_REPO = Path(__file__).resolve().parents[5]


def _load_site(rel: str, name: str):
    path = _REPO / rel
    spec = importlib.util.spec_from_file_location(name, path)
    if spec is None or spec.loader is None:
        raise ImportError(str(path))
    mod = sys.modules.get(name)
    if mod is None:
        mod = importlib.util.module_from_spec(spec)
        sys.modules[name] = mod
        spec.loader.exec_module(mod)
    return mod


def resolve_tenant_scope(principal_id: str) -> str:
    if principal_id == "":
        raise ValueError("empty principal_id")
    iso = _load_site(
        "spaces/tenant/impl/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.py",
        "site_tenant_isolation_mode",
    )
    org = _load_site(
        "spaces/tenant/impl/tenant_registry/tenant_org_registry/tenant_org_registry.py",
        "site_tenant_org_registry",
    )
    mode = iso.resolve_isolation_mode()
    if mode != "IMPLICIT_SINGLE":
        raise RuntimeError(f"unknown isolation mode: {mode}")
    org.ensure_default_tenant()
    return org.get_default_tenant_id()
