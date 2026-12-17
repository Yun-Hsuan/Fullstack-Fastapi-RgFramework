"""App-owned shared Engine factory; env pool knobs; checkout metrics."""

from __future__ import annotations

import os
import time
from typing import Any
from weakref import WeakKeyDictionary

from sqlalchemy import Engine, create_engine, event

_METRICS: WeakKeyDictionary[Engine, dict[str, Any]] = WeakKeyDictionary()


def _normalize_database_url(url: str) -> str:
    if url.startswith("postgres://"):
        return "postgresql+psycopg://" + url[len("postgres://") :]
    if url.startswith("postgresql://"):
        return "postgresql+psycopg://" + url[len("postgresql://") :]
    return url


def _env_bool(name: str, default: bool) -> bool:
    raw = os.environ.get(name)
    if raw is None:
        return default
    return raw.strip() in {"1", "true", "True", "yes", "YES"}


def _env_int(name: str, default: int) -> int:
    raw = os.environ.get(name)
    if raw is None or raw.strip() == "":
        return default
    return int(raw)


def require_shared_engine() -> Engine:
    """Mint a new Engine from current DATABASE_URL (app-owned; not process-global)."""
    raw = os.environ.get("DATABASE_URL")
    if not raw:
        raise RuntimeError(
            "DATABASE_URL is required for product persistence; memory fallback forbidden"
        )
    pre_ping = _env_bool("SQL_POOL_PRE_PING", True)
    engine = create_engine(
        _normalize_database_url(raw),
        pool_pre_ping=pre_ping,
        pool_size=_env_int("SQL_POOL_SIZE", 5),
        max_overflow=_env_int("SQL_MAX_OVERFLOW", 10),
        pool_timeout=_env_int("SQL_POOL_TIMEOUT", 30),
        pool_recycle=_env_int("SQL_POOL_RECYCLE", -1),
    )
    metrics: dict[str, Any] = {
        "checkout_count": 0,
        "checkin_count": 0,
        "checkout_duration_ms_sum": 0.0,
        "pre_ping_count": 0,
        "pool_pre_ping": pre_ping,
        "_checkout_t0": None,
    }
    _METRICS[engine] = metrics

    @event.listens_for(engine, "checkout")
    def _on_checkout(dbapi_conn, connection_record, connection_proxy) -> None:  # noqa: ARG001
        metrics["checkout_count"] += 1
        metrics["_checkout_t0"] = time.perf_counter()

    @event.listens_for(engine, "checkin")
    def _on_checkin(dbapi_conn, connection_record) -> None:  # noqa: ARG001
        metrics["checkin_count"] += 1
        t0 = metrics.get("_checkout_t0")
        if t0 is not None:
            metrics["checkout_duration_ms_sum"] += (time.perf_counter() - t0) * 1000.0
            metrics["_checkout_t0"] = None

    @event.listens_for(engine, "before_cursor_execute")
    def _on_sql(conn, cursor, statement, parameters, context, executemany) -> None:  # noqa: ARG001
        s = (statement or "").strip().lower().replace(" ", "")
        if s.startswith("select1") or s == "select1":
            metrics["pre_ping_count"] += 1

    return engine


def dispose_engine(engine: Engine) -> None:
    engine.dispose()
    _METRICS.pop(engine, None)


def engine_pool_counters(engine: Engine) -> dict[str, Any]:
    metrics = _METRICS.get(engine) or {}
    return {
        "checkout_count": int(metrics.get("checkout_count", 0)),
        "checkin_count": int(metrics.get("checkin_count", 0)),
        "checkout_duration_ms_sum": float(metrics.get("checkout_duration_ms_sum", 0.0)),
        "pre_ping_count": int(metrics.get("pre_ping_count", 0)),
        "pool_pre_ping": bool(metrics.get("pool_pre_ping", False)),
    }
