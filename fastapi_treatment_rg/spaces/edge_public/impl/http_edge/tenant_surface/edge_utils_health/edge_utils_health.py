"""HTTP ADAPTER: GET /utils/health-check/ baseline parity."""

from __future__ import annotations

from fastapi import APIRouter


def health_check() -> bool:
    return True


def build_health_router() -> APIRouter:
    router = APIRouter(prefix="/utils", tags=["utils"])

    @router.get("/health-check/")
    async def _health() -> bool:
        return health_check()

    return router
