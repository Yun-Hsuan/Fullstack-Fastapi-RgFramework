"""Tenant-scope assert; live mode IMPLICIT_SINGLE only this Part."""

from __future__ import annotations


def assert_same_tenant(
    scope_a: str | None,
    scope_b: str | None,
    *,
    mode: str,
) -> None:
    if mode != "IMPLICIT_SINGLE":
        raise RuntimeError(f"unknown isolation mode: {mode}")
    if scope_a is None or scope_b is None or scope_a == "" or scope_b == "":
        return
    if scope_a == scope_b:
        return
    raise PermissionError("cross-tenant deny")
