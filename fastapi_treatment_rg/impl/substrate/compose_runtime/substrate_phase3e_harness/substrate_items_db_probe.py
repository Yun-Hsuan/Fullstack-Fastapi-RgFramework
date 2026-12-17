"""Part C diagnose-only probe: items_list/items_get Engine/Session/SQL/pre_ping.

Writes partc_engine_diagnose.txt (+ .sql.txt) beside this module. No product fix.
"""

from __future__ import annotations

import os
import sys
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

_HARNESS_DIR = Path(__file__).resolve().parent
_TREATMENT_ROOT = _HARNESS_DIR.parents[3]
_REPO_ROOT = _TREATMENT_ROOT.parent
_BASELINE_BACKEND = _REPO_ROOT / "fastapi_baseline_snapshot" / "backend"
_BASELINE_ENV = _REPO_ROOT / "fastapi_baseline_snapshot" / ".env"

_DIAGNOSE = _HARNESS_DIR / "partc_engine_diagnose.txt"
_DIAGNOSE_SQL = _HARNESS_DIR / "partc_engine_diagnose.sql.txt"

# Baked anchors from prior remount (do not read experiment_tools).
_ANCHORS = {
    "pre_fix_items_list_blast_p50_head": "124.3",
    "pre_fix_items_get_blast_p50_head": "77.3",
    "pre_fix_items_list_blast_p50_baseline": "96.7",
    "pre_fix_items_get_blast_p50_baseline": "58.5",
}

_NEXT = {
    "SESSION_CHECKOUT_TAX": "reduce Session enter boundaries per request",
    "ENGINE_FANOUT_ON_ROUTE": "shared Engine at composition root",
    "ENGINE_STARTUP_ONLY": "optional hygiene Engine share; not items_* latency justified",
    "POOL_WAIT_CONCURRENT": "concurrent pool study before any Engine merge",
    "NON_DB": "non-DB items_* profile plan",
    "INCONCLUSIVE": "repair probe / re-run diagnose",
}


def _load_env_file(path: Path) -> None:
    if not path.exists():
        return
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip())


def _is_pre_ping(sql: str) -> bool:
    return " ".join(sql.strip().lower().split()) == "select 1"


class _Counters:
    def __init__(self) -> None:
        self.sql: list[tuple[str, str]] = []  # (role, sql)
        self.session_enters = 0
        self.checkouts = 0

    def clear(self) -> None:
        self.sql.clear()
        self.session_enters = 0
        self.checkouts = 0

    def sql_count(self) -> int:
        return len(self.sql)

    def pre_ping_count(self) -> int:
        return sum(1 for _, s in self.sql if _is_pre_ping(s))

    def engines_with_sql(self) -> list[str]:
        roles = sorted({role for role, _ in self.sql})
        return roles


def _role_for_engine(engine: Any, role_map: dict[int, str]) -> str:
    return role_map.get(id(engine), "unknown")


def _attach_sql_listener(
    engine: Any, role: str, counters: _Counters, role_map: dict[int, str]
) -> None:
    from sqlalchemy import event

    role_map[id(engine)] = role

    def before_cursor_execute(
        conn: Any,
        cursor: Any,
        statement: Any,
        parameters: Any,
        context: Any,
        executemany: Any,
    ) -> None:
        bind = getattr(conn, "engine", None) or engine
        r = _role_for_engine(bind, role_map)
        counters.sql.append((r, str(statement)))

    event.listen(engine, "before_cursor_execute", before_cursor_execute)


def _attach_checkout_listener(engine: Any, counters: _Counters) -> None:
    from sqlalchemy import event

    def on_checkout(
        dbapi_conn: Any, connection_record: Any, connection_proxy: Any
    ) -> None:
        counters.checkouts += 1

    event.listen(engine, "checkout", on_checkout)


def _wrap_session_enter(counters: _Counters, watched_ids: set[int]) -> Any:
    from sqlmodel import Session

    original = Session.__enter__

    def wrapped(self: Any) -> Any:
        bind = None
        try:
            bind = self.get_bind()
        except Exception:
            bind = getattr(self, "bind", None)
        if bind is not None and id(bind) in watched_ids:
            counters.session_enters += 1
        return original(self)

    Session.__enter__ = wrapped  # type: ignore[method-assign]
    return original


def _restore_session_enter(original: Any) -> None:
    from sqlmodel import Session

    Session.__enter__ = original  # type: ignore[method-assign]


def _atomic_write(path: Path, text: str) -> None:
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(text, encoding="utf-8")
    tmp.replace(path)


def _classify(vals: dict[str, Any]) -> tuple[str, str]:
    t_list_se = int(vals["treatment_items_list_session_enters"])
    t_get_se = int(vals["treatment_items_get_session_enters"])
    b_list_se = int(vals["baseline_items_list_session_enters"])
    b_get_se = int(vals["baseline_items_get_session_enters"])
    t_list_pp = int(vals["treatment_items_list_pre_ping_count"])
    t_get_pp = int(vals["treatment_items_get_pre_ping_count"])
    b_list_pp = int(vals["baseline_items_list_pre_ping_count"])
    b_get_pp = int(vals["baseline_items_get_pre_ping_count"])
    t_list_sql = int(vals["treatment_items_list_sql_count"])
    t_get_sql = int(vals["treatment_items_get_sql_count"])
    b_list_sql = int(vals["baseline_items_list_sql_count"])
    b_get_sql = int(vals["baseline_items_get_sql_count"])
    list_eng = [x for x in str(vals["items_list_engines_with_sql"]).split(",") if x]
    get_eng = [x for x in str(vals["items_get_engines_with_sql"]).split(",") if x]
    p_id = vals["principal_engine_id"]
    c_id = vals["cred_engine_id"]
    i_id = vals["item_engine_id"]
    checkout = int(vals["concurrent_hint_items_list_checkout_count"])

    list_tax = (t_list_se > b_list_se) or (t_list_pp > b_list_pp)
    get_tax = (t_get_se > b_get_se) or (t_get_pp > b_get_pp)
    if list_tax and get_tax:
        return (
            "SESSION_CHECKOUT_TAX",
            (
                f"list se/pp {t_list_se}/{t_list_pp} vs {b_list_se}/{b_list_pp}; "
                f"get se/pp {t_get_se}/{t_get_pp} vs {b_get_se}/{b_get_pp}"
            ),
        )

    if len(list_eng) >= 2 and len(get_eng) >= 2:
        return (
            "ENGINE_FANOUT_ON_ROUTE",
            f"list engines={','.join(list_eng)} get engines={','.join(get_eng)}",
        )

    ids_differ = not (p_id == c_id == i_id)
    list_one = len(list_eng) == 1
    get_one = len(get_eng) == 1
    list_near = t_list_se <= b_list_se + 1 and t_list_pp <= b_list_pp + 1
    get_near = t_get_se <= b_get_se + 1 and t_get_pp <= b_get_pp + 1
    if ids_differ and list_one and get_one and list_near and get_near:
        return (
            "ENGINE_STARTUP_ONLY",
            f"boot ids differ; route sql engines list={list_eng} get={get_eng}",
        )

    list_sql_near = t_list_sql <= b_list_sql + 1
    get_sql_near = t_get_sql <= b_get_sql + 1
    serial_parity = list_near and get_near and list_sql_near and get_sql_near
    if (
        serial_parity
        and t_list_se >= 1
        and checkout >= 20 * t_list_se
    ):
        return (
            "POOL_WAIT_CONCURRENT",
            f"serial parity; checkout={checkout} >= 20*{t_list_se}",
        )

    if serial_parity:
        return (
            "NON_DB",
            "session/pre_ping/sql within +1 of baseline on both routes",
        )

    return (
        "INCONCLUSIVE",
        (
            f"no rule matched list_eng={list_eng} get_eng={get_eng} "
            f"se {t_list_se}/{t_get_se} vs {b_list_se}/{b_get_se}"
        ),
    )


def _measure_treatment() -> tuple[dict[str, Any], list[str]]:
    import impl.substrate.compose_runtime.substrate_phase3e_harness.substrate_phase3e_harness as harness
    import impl.substrate.compose_runtime.substrate_schema_migrate.substrate_schema_migrate as migrate
    import spaces.edge_public.impl.http_edge.tenant_surface.edge_login_route.edge_login_route as login
    from fastapi.testclient import TestClient

    harness.ensure_database_url()
    # Ensure schemas/migrations exist, then truncate before product-path app boot.
    migrate.ensure_schemas()
    migrate.run_upgrade_head()
    trunc_engine = migrate.require_engine()
    harness.truncate_all(trunc_engine)
    trunc_engine.dispose()

    app = login.create_phase3a_app()
    store = app.state.store
    creds = app.state.cred_store
    items = app.state.item_store
    eng_p = store._engine
    eng_c = creds._engine
    eng_i = items._engine

    counters = _Counters()
    role_map: dict[int, str] = {}
    _attach_sql_listener(eng_p, "principal", counters, role_map)
    _attach_sql_listener(eng_c, "cred", counters, role_map)
    _attach_sql_listener(eng_i, "item", counters, role_map)
    _attach_checkout_listener(eng_p, counters)
    _attach_checkout_listener(eng_c, counters)
    _attach_checkout_listener(eng_i, counters)
    watched = {id(eng_p), id(eng_c), id(eng_i)}
    orig_enter = _wrap_session_enter(counters, watched)

    sql_log: list[str] = []
    try:
        # Seed without counting toward route metrics.
        counters.clear()
        harness.seed_user(
            store, creds, email="probe@example.com", password="secret123"
        )
        client = TestClient(app)
        tok_r = client.post(
            "/api/v1/login/access-token",
            data={"username": "probe@example.com", "password": "secret123"},
        )
        if tok_r.status_code != 200:
            raise RuntimeError(f"treatment login failed: {tok_r.status_code} {tok_r.text}")
        token = tok_r.json()["access_token"]
        headers = {"Authorization": f"Bearer {token}"}
        created = client.post(
            "/api/v1/items/",
            headers=headers,
            json={"title": "probe-item", "description": "d"},
        )
        if created.status_code != 200:
            raise RuntimeError(
                f"treatment create item failed: {created.status_code} {created.text}"
            )
        item_id = created.json()["id"]

        counters.clear()
        r_list = client.get("/api/v1/items/", headers=headers)
        if r_list.status_code != 200:
            raise RuntimeError(
                f"treatment items_list failed: {r_list.status_code} {r_list.text}"
            )
        list_snap = {
            "session_enters": counters.session_enters,
            "sql_count": counters.sql_count(),
            "pre_ping_count": counters.pre_ping_count(),
            "engines": counters.engines_with_sql(),
            "sql_rows": list(counters.sql),
        }
        sql_log.append("=== treatment items_list ===")
        for role, stmt in list_snap["sql_rows"]:
            sql_log.append(f"{role}\t{stmt}")

        counters.clear()
        r_get = client.get(f"/api/v1/items/{item_id}", headers=headers)
        if r_get.status_code != 200:
            raise RuntimeError(
                f"treatment items_get failed: {r_get.status_code} {r_get.text}"
            )
        get_snap = {
            "session_enters": counters.session_enters,
            "sql_count": counters.sql_count(),
            "pre_ping_count": counters.pre_ping_count(),
            "engines": counters.engines_with_sql(),
            "sql_rows": list(counters.sql),
        }
        sql_log.append("=== treatment items_get ===")
        for role, stmt in get_snap["sql_rows"]:
            sql_log.append(f"{role}\t{stmt}")

        # Concurrent hint on items_list.
        counters.clear()
        deadline = time.monotonic() + 5.0

        def _one_list() -> int:
            rr = client.get("/api/v1/items/", headers=headers)
            return rr.status_code

        with ThreadPoolExecutor(max_workers=20) as pool:
            futures = []
            while time.monotonic() < deadline:
                futures.append(pool.submit(_one_list))
                if len(futures) > 500:
                    # Drain some to avoid unbounded queue.
                    for fut in as_completed(futures[:50]):
                        fut.result()
                    futures = futures[50:]
            for fut in as_completed(futures):
                code = fut.result()
                if code != 200:
                    raise RuntimeError(f"concurrent items_list status {code}")

        checkout_total = counters.checkouts

        out = {
            "principal_engine_id": str(id(eng_p)),
            "cred_engine_id": str(id(eng_c)),
            "item_engine_id": str(id(eng_i)),
            "items_list_engines_with_sql": ",".join(list_snap["engines"]),
            "items_get_engines_with_sql": ",".join(get_snap["engines"]),
            "cred_engine_participates_items_list": str(
                "cred" in list_snap["engines"]
            ).lower(),
            "cred_engine_participates_items_get": str(
                "cred" in get_snap["engines"]
            ).lower(),
            "treatment_items_list_session_enters": str(list_snap["session_enters"]),
            "treatment_items_get_session_enters": str(get_snap["session_enters"]),
            "treatment_items_list_sql_count": str(list_snap["sql_count"]),
            "treatment_items_get_sql_count": str(get_snap["sql_count"]),
            "treatment_items_list_pre_ping_count": str(list_snap["pre_ping_count"]),
            "treatment_items_get_pre_ping_count": str(get_snap["pre_ping_count"]),
            "concurrent_hint_items_list_checkout_count": str(checkout_total),
            "concurrent_hint_pool_wait": "UNAVAILABLE",
        }
        return out, sql_log
    finally:
        _restore_session_enter(orig_enter)


def _measure_baseline() -> tuple[dict[str, Any], list[str]]:
    """Run baseline half in a Python 3.14 subprocess (baseline models need 3.14)."""
    import json
    import subprocess

    helper = _HARNESS_DIR / "_baseline_items_db_probe_worker.py"
    out_json = _HARNESS_DIR / "partc_baseline_probe.json"
    out_sql = _HARNESS_DIR / "partc_baseline_probe.sql.txt"
    py = Path("/tmp/perf-baseline-venv/bin/python")
    if not py.is_file():
        raise RuntimeError("baseline venv missing: /tmp/perf-baseline-venv/bin/python")

    env = os.environ.copy()
    # Prefer treatment DATABASE_URL already loaded; fill gaps from baseline .env.
    _load_env_file(_BASELINE_ENV)
    for key in (
        "DATABASE_URL",
        "SECRET_KEY",
        "PROJECT_NAME",
        "FIRST_SUPERUSER",
        "FIRST_SUPERUSER_PASSWORD",
        "FASTAPI_ENV",
    ):
        if key in os.environ:
            env[key] = os.environ[key]
    env["PARTC_BASELINE_JSON"] = str(out_json)
    env["PARTC_BASELINE_SQL"] = str(out_sql)
    env["PYTHONPATH"] = str(_BASELINE_BACKEND)

    proc = subprocess.run(
        [str(py), str(helper)],
        cwd=str(_BASELINE_BACKEND),
        env=env,
        capture_output=True,
        text=True,
    )
    if proc.returncode != 0:
        raise RuntimeError(
            f"baseline worker failed rc={proc.returncode} stderr={proc.stderr[-2000:]}"
        )
    data = json.loads(out_json.read_text(encoding="utf-8"))
    sql_lines = out_sql.read_text(encoding="utf-8").splitlines()
    return data, sql_lines


def main() -> int:
    started = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    if str(_TREATMENT_ROOT) not in sys.path:
        sys.path.insert(0, str(_TREATMENT_ROOT))

    try:
        t_vals, t_sql = _measure_treatment()
        b_vals, b_sql = _measure_baseline()
    except Exception as exc:
        import traceback

        print(f"PROBE_FAILED={exc!r}", file=sys.stderr)
        traceback.print_exc()
        return 1

    vals: dict[str, Any] = {}
    vals.update(t_vals)
    vals.update(b_vals)
    vals.update(_ANCHORS)

    primary, evidence = _classify(vals)
    next_cand = _NEXT[primary]
    finished = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    diagnose_abs = str(_DIAGNOSE.resolve())

    lines = [
        f"probe_started={started}",
        f"principal_engine_id={vals['principal_engine_id']}",
        f"cred_engine_id={vals['cred_engine_id']}",
        f"item_engine_id={vals['item_engine_id']}",
        f"items_list_engines_with_sql={vals['items_list_engines_with_sql']}",
        f"items_get_engines_with_sql={vals['items_get_engines_with_sql']}",
        f"cred_engine_participates_items_list={vals['cred_engine_participates_items_list']}",
        f"cred_engine_participates_items_get={vals['cred_engine_participates_items_get']}",
        f"treatment_items_list_session_enters={vals['treatment_items_list_session_enters']}",
        f"treatment_items_get_session_enters={vals['treatment_items_get_session_enters']}",
        f"treatment_items_list_sql_count={vals['treatment_items_list_sql_count']}",
        f"treatment_items_get_sql_count={vals['treatment_items_get_sql_count']}",
        f"treatment_items_list_pre_ping_count={vals['treatment_items_list_pre_ping_count']}",
        f"treatment_items_get_pre_ping_count={vals['treatment_items_get_pre_ping_count']}",
        f"baseline_items_list_session_enters={vals['baseline_items_list_session_enters']}",
        f"baseline_items_get_session_enters={vals['baseline_items_get_session_enters']}",
        f"baseline_items_list_sql_count={vals['baseline_items_list_sql_count']}",
        f"baseline_items_get_sql_count={vals['baseline_items_get_sql_count']}",
        f"baseline_items_list_pre_ping_count={vals['baseline_items_list_pre_ping_count']}",
        f"baseline_items_get_pre_ping_count={vals['baseline_items_get_pre_ping_count']}",
        f"concurrent_hint_items_list_checkout_count={vals['concurrent_hint_items_list_checkout_count']}",
        f"concurrent_hint_pool_wait={vals['concurrent_hint_pool_wait']}",
        f"pre_fix_items_list_blast_p50_head={_ANCHORS['pre_fix_items_list_blast_p50_head']}",
        f"pre_fix_items_get_blast_p50_head={_ANCHORS['pre_fix_items_get_blast_p50_head']}",
        f"pre_fix_items_list_blast_p50_baseline={_ANCHORS['pre_fix_items_list_blast_p50_baseline']}",
        f"pre_fix_items_get_blast_p50_baseline={_ANCHORS['pre_fix_items_get_blast_p50_baseline']}",
        f"primary_class={primary}",
        f"evidence={evidence}",
        f"next_plan_candidate={next_cand}",
        f"probe_finished={finished}",
        f"DIAGNOSE_FILE={diagnose_abs}",
    ]
    _atomic_write(_DIAGNOSE, "\n".join(lines) + "\n")
    _atomic_write(_DIAGNOSE_SQL, "\n".join(t_sql + b_sql) + "\n")
    print(f"DIAGNOSE_FILE={diagnose_abs}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
