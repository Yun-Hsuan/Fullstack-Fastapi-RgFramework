"""Wrap treatment/baseline ASGI app: SQL log, D2 timing, probe routes.

Tools only. Does not write under fastapi_treatment_rg or baseline trees.
"""

from __future__ import annotations

import argparse
import logging
import os
import re
import sys
import threading
import time
from pathlib import Path
from typing import Any

SUBJECT_ROOTS = {
    "head": Path("/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_treatment_rg"),
    "hot-cold": Path(
        "/home/cloud/workspace/treatment-hot-cold/fastapi_treatment_rg"
    ),
    "baseline": Path(
        "/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_baseline_snapshot/backend"
    ),
}

BASELINE_ENV = Path(
    "/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_baseline_snapshot/.env"
)

UNAVAILABLE = {"checkout_count": "UNAVAILABLE"}

_NORM_WS = re.compile(r"\s+")
_TIMING_LOCK = threading.Lock()
_TIMING: dict[str, Any] = {
    "statements": [],
    "commits": [],
    "commit_t0": None,
}


def _normalize_sql(sql: str) -> str:
    return _NORM_WS.sub(" ", sql.strip())


def _load_dotenv(path: Path) -> None:
    if not path.is_file():
        return
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip())


def _attach_sql_and_timing(sql_log: Path) -> None:
    """SQL text log + in-memory statement/commit timing (D2).

    Do not raise sqlalchemy.engine.Engine to INFO (double-count risk).
    """
    sql_log.parent.mkdir(parents=True, exist_ok=True)
    handler = logging.FileHandler(sql_log, mode="a", encoding="utf-8")
    handler.setLevel(logging.INFO)
    handler.setFormatter(logging.Formatter("%(message)s"))
    probe_log = logging.getLogger("probe_session_discipline.sql")
    probe_log.setLevel(logging.INFO)
    probe_log.handlers.clear()
    probe_log.addHandler(handler)
    probe_log.propagate = False

    try:
        from sqlalchemy import event
        from sqlalchemy.engine import Engine
    except ImportError:
        return

    @event.listens_for(Engine, "before_cursor_execute")
    def _before_cursor(conn, cursor, statement, parameters, context, executemany):  # noqa: ANN001
        context._probe_t0 = time.perf_counter()
        probe_log.info("%s", statement)

    @event.listens_for(Engine, "after_cursor_execute")
    def _after_cursor(conn, cursor, statement, parameters, context, executemany):  # noqa: ANN001
        t0 = getattr(context, "_probe_t0", None)
        if t0 is None:
            return
        duration_ms = (time.perf_counter() - t0) * 1000.0
        with _TIMING_LOCK:
            _TIMING["statements"].append(
                {"sql": _normalize_sql(statement), "duration_ms": round(duration_ms, 6)}
            )

    @event.listens_for(Engine, "begin")
    def _on_begin(conn):  # noqa: ANN001
        with _TIMING_LOCK:
            _TIMING["commit_t0"] = time.perf_counter()

    @event.listens_for(Engine, "commit")
    def _on_commit(conn):  # noqa: ANN001
        with _TIMING_LOCK:
            t0 = _TIMING.get("commit_t0")
            duration_ms = (
                (time.perf_counter() - t0) * 1000.0 if t0 is not None else 0.0
            )
            _TIMING["commits"].append({"duration_ms": round(duration_ms, 6)})
            _TIMING["commit_t0"] = None

    @event.listens_for(Engine, "rollback")
    def _on_rollback(conn):  # noqa: ANN001
        with _TIMING_LOCK:
            _TIMING["commit_t0"] = None


def _timing_reset() -> None:
    with _TIMING_LOCK:
        _TIMING["statements"] = []
        _TIMING["commits"] = []
        _TIMING["commit_t0"] = None


def _timing_slice() -> dict[str, Any]:
    with _TIMING_LOCK:
        statements = list(_TIMING["statements"])
        commits = list(_TIMING["commits"])
        _TIMING["statements"] = []
        _TIMING["commits"] = []
        _TIMING["commit_t0"] = None
    statement_ms_sum = round(sum(s["duration_ms"] for s in statements), 6)
    commit_ms_sum = round(sum(c["duration_ms"] for c in commits), 6)
    return {
        "statements": statements,
        "commits": commits,
        "statement_ms_sum": statement_ms_sum,
        "commit_ms_sum": commit_ms_sum,
        "commit_count": len(commits),
    }


def _pool_payload(app: Any) -> dict[str, Any]:
    engine = getattr(getattr(app, "state", None), "engine", None)
    if engine is None:
        return dict(UNAVAILABLE)
    try:
        import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as bind

        return bind.engine_pool_counters(engine)
    except Exception as exc:  # noqa: BLE001
        return {
            "checkout_count": "UNAVAILABLE",
            "reason": type(exc).__name__,
        }


def _engine_payload(app: Any) -> dict[str, Any]:
    engine = getattr(getattr(app, "state", None), "engine", None)
    if engine is None:
        return {
            "has_app_state_engine": False,
            "engine_id": None,
            "checkout_count": "UNAVAILABLE",
        }
    out: dict[str, Any] = {
        "has_app_state_engine": True,
        "engine_id": hex(id(engine)),
    }
    try:
        import impl.substrate.compose_runtime.substrate_engine_bind.substrate_engine_bind as bind

        counters = bind.engine_pool_counters(engine)
        out["checkout_count"] = counters.get("checkout_count", "UNAVAILABLE")
        out["counters"] = counters
    except Exception as exc:  # noqa: BLE001
        out["checkout_count"] = "UNAVAILABLE"
        out["reason"] = type(exc).__name__
    return out


def _build_app(subject: str) -> Any:
    root = SUBJECT_ROOTS[subject]
    os.chdir(root)
    sys.path.insert(0, str(root))

    if subject == "baseline":
        _load_dotenv(BASELINE_ENV)
        _load_dotenv(root / ".env")
        from app.main import app  # type: ignore

        return app

    _load_dotenv(root / ".env")
    try:
        from impl.substrate.compose_runtime.substrate_asgi_factory.substrate_asgi_factory import (
            create_app,
        )

        return create_app()
    except Exception:
        from spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route import (
            create_phase3a_app,
        )

        return create_phase3a_app()


def _mount_probe(app: Any) -> None:
    from fastapi import FastAPI
    from fastapi.responses import JSONResponse

    if not isinstance(app, FastAPI):
        raise TypeError("probe expects FastAPI app")

    @app.get("/__probe__/pool", tags=["probe"])
    def probe_pool() -> JSONResponse:
        return JSONResponse(_pool_payload(app))

    @app.get("/__probe__/engine", tags=["probe"])
    def probe_engine() -> JSONResponse:
        return JSONResponse(_engine_payload(app))

    @app.post("/__probe__/timing/reset", tags=["probe"])
    def probe_timing_reset() -> JSONResponse:
        _timing_reset()
        return JSONResponse({"ok": True})

    @app.get("/__probe__/timing/slice", tags=["probe"])
    def probe_timing_slice() -> JSONResponse:
        return JSONResponse(_timing_slice())


def main() -> int:
    parser = argparse.ArgumentParser(description="Probe ASGI server")
    parser.add_argument(
        "--subject",
        required=True,
        choices=sorted(SUBJECT_ROOTS),
    )
    parser.add_argument(
        "--sql-log",
        required=True,
        help="Absolute or relative path for SQL echo log",
    )
    parser.add_argument(
        "--sql-timing",
        default="",
        help="Unused path marker (timing drained via /__probe__/timing/slice)",
    )
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8000)
    args = parser.parse_args()

    sql_log = Path(args.sql_log).resolve()
    _attach_sql_and_timing(sql_log)
    app = _build_app(args.subject)
    _mount_probe(app)

    import uvicorn

    uvicorn.run(app, host=args.host, port=args.port, log_level="warning")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
