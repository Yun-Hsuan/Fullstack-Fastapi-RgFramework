"""ADAPTER: bind principal to tenant scope under isolation mode."""

from __future__ import annotations

import spaces.tenant.impl.tenant_registry.tenant_isolation_mode.tenant_isolation_mode as tenant_isolation_mode
import spaces.tenant.impl.tenant_registry.tenant_org_registry.tenant_org_registry as tenant_org_registry


def resolve_tenant_scope(principal_id: str) -> str:
    if principal_id == "":
        raise ValueError("empty principal_id")
    iso = tenant_isolation_mode
    org = tenant_org_registry
    mode = iso.resolve_isolation_mode()
    if mode != "IMPLICIT_SINGLE":
        raise RuntimeError(f"unknown isolation mode: {mode}")
    org.ensure_default_tenant()
    return org.get_default_tenant_id()
