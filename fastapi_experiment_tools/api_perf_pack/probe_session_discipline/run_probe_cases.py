"""Drive Phase 1 probe cases: users_get + users_me_delete.

Tools only. Writes artifacts under out/probe_session_discipline/.
Never edits fastapi_treatment_rg or fastapi_baseline_snapshot.
"""

from __future__ import annotations

import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

PROBE_DIR_BOOT = Path(__file__).resolve().parent
if str(PROBE_DIR_BOOT) not in sys.path:
    sys.path.insert(0, str(PROBE_DIR_BOOT))

from parse_sql_echo import keyword_counts, parse_file, statement_multiset

PACK = Path(__file__).resolve().parents[1]
OUT = PACK / "out" / "probe_session_discipline"
PROBE_DIR = Path(__file__).resolve().parent
HEY = PACK / ".tools" / "hey"
BASE = "http://127.0.0.1:8000"

HEAD_ROOT = Path("/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_treatment_rg")
HOTCOLD_ROOT = Path(
    "/home/cloud/workspace/treatment-hot-cold/fastapi_treatment_rg"
)
BASELINE_BACKEND = Path(
    "/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_baseline_snapshot/backend"
)
BASELINE_ROOT = Path(
    "/home/cloud/workspace/Fullstack-Fastapi-RgFramework/fastapi_baseline_snapshot"
)
SPEC_ROOT = Path("/home/cloud/workspace/Fullstack-Fastapi-RgFramework")
HOTCOLD_REPO = Path("/home/cloud/workspace/treatment-hot-cold")

EXPECTED_HEAD = "b3d26ae9472e0f04aceb080befee9522f33bea7c"
EXPECTED_HOTCOLD = "ca93f3d51149e07c4dba9e91dba6fdafb612f2d5"

N_SERIAL = 20
USER_PASSWORD = "PerfPackUser1"


DELETE_OUT = OUT / "delete_routes"


def _stop(msg: str) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "STOP.txt").write_text(msg + "\n", encoding="utf-8")
    DELETE_OUT.mkdir(parents=True, exist_ok=True)
    (DELETE_OUT / "STOP.txt").write_text(msg + "\n", encoding="utf-8")
    print("STOP:", msg, file=sys.stderr)
    raise SystemExit(2)


def _p50(samples: list[float]) -> float:
    if not samples:
        return 0.0
    ordered = sorted(samples)
    mid = len(ordered) // 2
    if len(ordered) % 2:
        return ordered[mid]
    return (ordered[mid - 1] + ordered[mid]) / 2.0


def _run(cmd: list[str], cwd: Path | None = None, env: dict | None = None) -> None:
    print("+", " ".join(cmd), flush=True)
    subprocess.run(cmd, cwd=cwd, env=env, check=True)


def _git_head(repo: Path) -> str:
    return subprocess.check_output(
        ["git", "-C", str(repo), "rev-parse", "HEAD"], text=True
    ).strip()


def _git_porcelain(repo: Path, pathspec: str) -> str:
    return subprocess.check_output(
        ["git", "-C", str(repo), "status", "--porcelain", "--", pathspec],
        text=True,
    ).strip()


def tree_proof_head() -> None:
    head = _git_head(SPEC_ROOT)
    if head != EXPECTED_HEAD:
        _stop(f"head TREE_PROOF fail: HEAD={head} expected={EXPECTED_HEAD}")
    porc = _git_porcelain(SPEC_ROOT, "fastapi_treatment_rg")
    if porc:
        _stop(f"head TREE_PROOF porcelain not empty:\n{porc}")


def tree_proof_hotcold() -> None:
    head = _git_head(HOTCOLD_REPO)
    if head != EXPECTED_HOTCOLD:
        _stop(f"hot-cold TREE_PROOF fail: HEAD={head} expected={EXPECTED_HOTCOLD}")


def _read_env(root: Path) -> dict[str, str]:
    env_path = root / ".env"
    if not env_path.is_file() and root == BASELINE_BACKEND:
        env_path = BASELINE_ROOT / ".env"
    out: dict[str, str] = {}
    for line in env_path.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        out[k.strip()] = v.strip()
    return out


def _compose(project: str, root: Path, *args: str) -> None:
    _run(["docker", "compose", "-p", project, *args], cwd=root)


def _up_db(project: str, root: Path) -> None:
    _compose(project, root, "down", "-v", "--remove-orphans")
    _compose(project, root, "up", "-d", "db", "mailpit")
    # wait healthy
    for _ in range(60):
        try:
            r = subprocess.run(
                [
                    "docker",
                    "compose",
                    "-p",
                    project,
                    "exec",
                    "-T",
                    "db",
                    "pg_isready",
                    "-U",
                    "postgres",
                ],
                cwd=root,
                capture_output=True,
                text=True,
            )
            if r.returncode == 0:
                return
        except OSError:
            pass
        time.sleep(1)
    _stop(f"db not ready for project {project}")


def _prestart(subject: str, root: Path) -> None:
    env = os.environ.copy()
    env.pop("UV_PROJECT_ENVIRONMENT", None)
    if subject == "baseline":
        env["UV_PROJECT_ENVIRONMENT"] = "/tmp/perf-baseline-venv"
        _run(
            ["uv", "run", "bash", "scripts/prestart.sh"],
            cwd=BASELINE_BACKEND,
            env=env,
        )
        return
    wrap = PACK / "run_with_subject_env.sh"
    label = "treatment-head" if subject == "head" else "treatment-hot-cold"
    _run(
        ["bash", str(wrap), label, "--", "bash", "scripts/prestart.sh"],
        cwd=root,
        env=env,
    )


def _http(
    method: str,
    url: str,
    headers: dict[str, str] | None = None,
    body: bytes | None = None,
    timeout: float = 60.0,
) -> tuple[int, bytes]:
    req = urllib.request.Request(
        url, data=body, headers=headers or {}, method=method
    )
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            return resp.status, resp.read()
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read()


def _json_body(obj: Any) -> tuple[bytes, dict[str, str]]:
    raw = json.dumps(obj).encode("utf-8")
    return raw, {"Content-Type": "application/json"}


def _wait_ready(timeout_s: float = 90.0) -> None:
    deadline = time.time() + timeout_s
    url = BASE + "/api/v1/utils/health-check/"
    while time.time() < deadline:
        try:
            status, _ = _http("GET", url, timeout=5)
            if status == 200:
                return
        except Exception:  # noqa: BLE001
            pass
        time.sleep(0.5)
    _stop("ready gate failed: health-check")


def _login(email: str, password: str) -> str:
    body = urllib.parse.urlencode(
        {"username": email, "password": password}
    ).encode()
    status, payload = _http(
        "POST",
        BASE + "/api/v1/login/access-token",
        headers={"Content-Type": "application/x-www-form-urlencoded"},
        body=body,
    )
    if status != 200:
        raise RuntimeError(f"login failed status={status} body={payload[:200]!r}")
    data = json.loads(payload.decode())
    return data["access_token"]


def _pool() -> dict[str, Any]:
    status, payload = _http("GET", BASE + "/__probe__/pool")
    if status != 200:
        return {"checkout_count": "UNAVAILABLE", "http_status": status}
    return json.loads(payload.decode())


def _write_json(path: Path, obj: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, indent=2) + "\n", encoding="utf-8")


def _banner(sql_log: Path, text: str) -> None:
    sql_log.parent.mkdir(parents=True, exist_ok=True)
    with sql_log.open("a", encoding="utf-8") as fh:
        fh.write(f"\n{text}\n")
        fh.flush()


def _checkout_num(pool: dict[str, Any]) -> int | None:
    v = pool.get("checkout_count")
    if isinstance(v, int):
        return v
    if isinstance(v, float):
        return int(v)
    return None


def _start_server(
    subject: str, sql_log: Path, sql_timing: Path | None = None
) -> subprocess.Popen:
    env = os.environ.copy()
    env.pop("UV_PROJECT_ENVIRONMENT", None)
    env["PATH"] = str(PACK / ".tools") + os.pathsep + env.get("PATH", "")
    py = PROBE_DIR / "run_probe_server.py"
    extra: list[str] = []
    if sql_timing is not None:
        extra.extend(["--sql-timing", str(sql_timing)])
    if subject == "baseline":
        env["UV_PROJECT_ENVIRONMENT"] = "/tmp/perf-baseline-venv"
        cwd = BASELINE_BACKEND
        cmd = [
            "uv",
            "run",
            "--project",
            str(BASELINE_BACKEND),
            "python",
            str(py),
            "--subject",
            subject,
            "--sql-log",
            str(sql_log),
            *extra,
        ]
    elif subject == "head":
        cwd = HEAD_ROOT
        cmd = [
            "bash",
            str(PACK / "run_with_subject_env.sh"),
            "treatment-head",
            "--",
            str(HEAD_ROOT / "scripts" / "uv"),
            "run",
            "python",
            str(py),
            "--subject",
            subject,
            "--sql-log",
            str(sql_log),
            *extra,
        ]
    else:
        cwd = HOTCOLD_ROOT
        cmd = [
            "bash",
            str(PACK / "run_with_subject_env.sh"),
            "treatment-hot-cold",
            "--",
            str(HOTCOLD_ROOT / "scripts" / "uv"),
            "run",
            "python",
            str(py),
            "--subject",
            subject,
            "--sql-log",
            str(sql_log),
            *extra,
        ]
    print("+", " ".join(cmd), flush=True)
    sql_log.parent.mkdir(parents=True, exist_ok=True)
    sql_log.write_text("", encoding="utf-8")
    if sql_timing is not None:
        sql_timing.parent.mkdir(parents=True, exist_ok=True)
        sql_timing.write_text("", encoding="utf-8")
    proc = subprocess.Popen(cmd, cwd=cwd, env=env)
    return proc


def _engine_probe() -> dict[str, Any]:
    status, payload = _http("GET", BASE + "/__probe__/engine")
    if status != 200:
        return {
            "has_app_state_engine": False,
            "engine_id": None,
            "checkout_count": "UNAVAILABLE",
            "http_status": status,
        }
    return json.loads(payload.decode())


def _timing_reset() -> None:
    _http("POST", BASE + "/__probe__/timing/reset", body=b"")


def _timing_slice() -> dict[str, Any]:
    status, payload = _http("GET", BASE + "/__probe__/timing/slice")
    if status != 200:
        return {
            "statements": [],
            "commits": [],
            "statement_ms_sum": 0.0,
            "commit_ms_sum": 0.0,
            "commit_count": 0,
            "http_status": status,
        }
    return json.loads(payload.decode())


def _mint_delete_routes_tree() -> None:
    root = DELETE_OUT
    for case in ("users_me_delete", "users_delete"):
        for sub in ("sql", "sql_timing", "pool", "engine"):
            (root / case / sub).mkdir(parents=True, exist_ok=True)
    readme = """# Phase 2A delete_routes probe

Tools-only re-probe of users_me_delete and users_delete (head vs hot-cold).
Closes D1 wall_ms, D2 statement+COMMIT ms, D3 residual. No product edits.

## Artifact tree

```text
delete_routes/
  README.md
  FINDINGS.md
  users_me_delete/
    serial_report.md
    wall_samples.json
    sql/head_serial_echo.log
    sql/hotcold_serial_echo.log
    sql_timing/head.jsonl
    sql_timing/hotcold.jsonl
    pool/head_serial_before.json
    pool/head_serial_after.json
    pool/hotcold_serial_before.json
    pool/hotcold_serial_after.json
    engine/head_probe.json
    engine/hotcold_probe.json
  users_delete/
    (same layout)
```

## argv

```text
python3 run_probe_cases.py users_me_delete_deep   # Case A
python3 run_probe_cases.py users_delete           # Case B (Phase 2A)
python3 run_probe_cases.py delete_routes          # A then B
```

Probe routes on wrapped app: GET /__probe__/pool, GET /__probe__/engine,
POST /__probe__/timing/reset, GET /__probe__/timing/slice.
"""
    (root / "README.md").write_text(readme, encoding="utf-8")
    pkg_readme = PROBE_DIR / "README.md"
    # keep package README path index updated for delete_routes
    text = pkg_readme.read_text(encoding="utf-8") if pkg_readme.is_file() else ""
    if "delete_routes/" not in text:
        pkg_readme.write_text(
            text.rstrip()
            + "\n\n## Phase 2A delete_routes\n\n"
            + "See `out/probe_session_discipline/delete_routes/README.md`.\n"
            + "argv: `users_me_delete_deep`, `users_delete`, `delete_routes`.\n",
            encoding="utf-8",
        )


def _stop_server(proc: subprocess.Popen) -> None:
    if proc.poll() is None:
        proc.terminate()
        try:
            proc.wait(timeout=15)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait(timeout=5)


def _fmt_multiset(parsed: dict) -> str:
    lines = [
        f"keyword_counts: {parsed['keyword_counts']}",
        f"distinct_statements: {parsed['distinct']}",
        "",
        "top statements:",
    ]
    for sql, n in parsed["multiset"][:25]:
        lines.append(f"  {n}x  {sql[:200]}")
    return "\n".join(lines)


def run_users_get_subject(subject: str) -> None:
    if subject == "head":
        tree_proof_head()
        root = HEAD_ROOT
        project = "probe-head"
    else:
        root = BASELINE_ROOT
        project = "probe-baseline"

    pool_dir = OUT / "users_get" / "pool"
    sql_dir = OUT / "users_get" / "sql"
    prefix = "head" if subject == "head" else "baseline"
    sql_log = sql_dir / f"{prefix}_serial_echo.log"

    _up_db(project, root if subject == "head" else BASELINE_ROOT)
    _prestart(subject, root if subject == "head" else BASELINE_ROOT)

    proc = _start_server(subject, sql_log)
    try:
        _wait_ready()
        env = _read_env(HEAD_ROOT if subject == "head" else BASELINE_BACKEND)
        email = env["FIRST_SUPERUSER"]
        password = env["FIRST_SUPERUSER_PASSWORD"]
        token = _login(email, password)

        # create target user (not self)
        raw, hdrs = _json_body(
            {
                "email": f"probe-get-target-{int(time.time())}@example.com",
                "password": USER_PASSWORD,
                "full_name": "probe-target",
            }
        )
        status, payload = _http(
            "POST",
            BASE + "/api/v1/users/",
            headers={**hdrs, "Authorization": f"Bearer {token}"},
            body=raw,
        )
        if status not in (200, 201):
            raise RuntimeError(
                f"users create failed status={status} body={payload[:300]!r}"
            )
        target_id = json.loads(payload.decode())["id"]

        # serial
        before = _pool()
        _write_json(pool_dir / f"{prefix}_serial_before.json", before)
        _banner(sql_log, "--- SERIAL BEGIN ---")
        statuses: list[int] = []
        for _ in range(N_SERIAL):
            st, _body = _http(
                "GET",
                BASE + f"/api/v1/users/{target_id}",
                headers={"Authorization": f"Bearer {token}"},
            )
            statuses.append(st)
            if st != 200:
                raise RuntimeError(f"users_get status={st}")
        _banner(sql_log, "--- SERIAL END ---")
        after = _pool()
        _write_json(pool_dir / f"{prefix}_serial_after.json", after)

        b_n = _checkout_num(before)
        a_n = _checkout_num(after)
        if b_n is not None and a_n is not None:
            cpr = (a_n - b_n) / float(N_SERIAL)
            cpr_s = f"{cpr:.4f}"
        else:
            cpr_s = "UNAVAILABLE"

        parsed = parse_file(sql_log, "--- SERIAL BEGIN ---", "--- SERIAL END ---")
        serial_md = OUT / "users_get" / "serial_report.md"
        # append or write section
        section = f"""# users_get serial -- {subject}

- N_requests: {N_SERIAL}
- statuses: {statuses[0]} x{len(statuses)} (all must be 200)
- checkouts_per_request: {cpr_s}
- pool before: `users_get/pool/{prefix}_serial_before.json`
- pool after: `users_get/pool/{prefix}_serial_after.json`
- sql log: `users_get/sql/{prefix}_serial_echo.log`
- checkout before: {before.get("checkout_count")}
- checkout after: {after.get("checkout_count")}

## SQL multiset (serial window)

{_fmt_multiset(parsed)}

"""
        if subject == "head":
            serial_md.write_text(section, encoding="utf-8")
        else:
            prev = serial_md.read_text(encoding="utf-8") if serial_md.is_file() else ""
            serial_md.write_text(prev + "\n" + section, encoding="utf-8")

        # blast
        _banner(sql_log, "--- BLAST BEGIN ---")
        blast_before = _pool()
        _write_json(pool_dir / f"{prefix}_blast_before.json", blast_before)
        hey_url = BASE + f"/api/v1/users/{target_id}"
        hey_cmd = [
            str(HEY),
            "-z",
            "10s",
            "-c",
            "20",
            "-m",
            "GET",
            "-o",
            "csv",
            "-H",
            f"Authorization: Bearer {token}",
            hey_url,
        ]
        print("+", " ".join(hey_cmd), flush=True)
        hey_out = subprocess.run(
            hey_cmd, capture_output=True, text=True, check=False
        )
        blast_after = _pool()
        _write_json(pool_dir / f"{prefix}_blast_after.json", blast_after)
        _banner(sql_log, "--- BLAST END ---")

        bb = _checkout_num(blast_before)
        ba = _checkout_num(blast_after)
        if bb is not None and ba is not None:
            checkout_delta = ba - bb
            checkin_delta = int(blast_after.get("checkin_count", 0)) - int(
                blast_before.get("checkin_count", 0)
            )
            pre_ping_delta = int(blast_after.get("pre_ping_count", 0)) - int(
                blast_before.get("pre_ping_count", 0)
            )
        else:
            checkout_delta = "UNAVAILABLE"
            checkin_delta = "UNAVAILABLE"
            pre_ping_delta = "UNAVAILABLE"

        # approx rps from csv
        approx_rps = "UNAVAILABLE"
        samples = []
        for line in (hey_out.stdout or "").splitlines():
            parts = line.split(",")
            if len(parts) != 8:
                continue
            try:
                samples.append(float(parts[0]))
            except ValueError:
                continue
        if samples:
            approx_rps = f"{len(samples) / 10.0:.2f}"

        blast_section = f"""# users_get blast -- {subject}

- hey: `-z 10s -c 20 -m GET`
- checkout_delta: {checkout_delta}
- checkin_delta: {checkin_delta}
- pre_ping_delta: {pre_ping_delta}
- approx_rps (csv rows / 10s): {approx_rps}
- hey exit: {hey_out.returncode}
- pool before: `users_get/pool/{prefix}_blast_before.json`
- pool after: `users_get/pool/{prefix}_blast_after.json`
- sql log: `users_get/sql/{prefix}_serial_echo.log` (BLAST window)

"""
        blast_md = OUT / "users_get" / "blast_report.md"
        if subject == "head":
            blast_md.write_text(blast_section, encoding="utf-8")
        else:
            prev = blast_md.read_text(encoding="utf-8") if blast_md.is_file() else ""
            blast_md.write_text(prev + "\n" + blast_section, encoding="utf-8")
    finally:
        _stop_server(proc)
        _compose(project, root if subject == "head" else BASELINE_ROOT, "down", "-v")


def run_users_me_delete_subject(subject: str) -> None:
    if subject == "head":
        tree_proof_head()
        root = HEAD_ROOT
        project = "probe-head"
        prefix = "head"
        sql_name = "head_serial_echo.log"
    else:
        tree_proof_hotcold()
        root = HOTCOLD_ROOT
        project = "probe-hotcold"
        prefix = "hotcold"
        sql_name = "hotcold_serial_echo.log"

    pool_dir = OUT / "users_me_delete" / "pool"
    sql_log = OUT / "users_me_delete" / "sql" / sql_name

    _up_db(project, root)
    _prestart(subject, root)
    proc = _start_server(subject, sql_log)
    samples: list[float | str] = []
    delete_statuses: list[int] = []
    try:
        _wait_ready()
        for i in range(N_SERIAL):
            email = f"probe-del-{subject.replace('-', '')}-{i}-{int(time.time())}@example.com"
            raw, hdrs = _json_body(
                {
                    "email": email,
                    "password": USER_PASSWORD,
                    "full_name": "probe-del",
                }
            )
            st, body = _http(
                "POST", BASE + "/api/v1/users/signup", headers=hdrs, body=raw
            )
            if st not in (200, 201):
                raise RuntimeError(f"signup failed status={st} body={body[:200]!r}")
            token = _login(email, USER_PASSWORD)

            before = _pool()
            _banner(sql_log, f"--- DELETE BEGIN {i} ---")
            st, body = _http(
                "DELETE",
                BASE + "/api/v1/users/me",
                headers={"Authorization": f"Bearer {token}"},
            )
            _banner(sql_log, f"--- DELETE END {i} ---")
            after = _pool()
            delete_statuses.append(st)
            if st != 200:
                raise RuntimeError(f"delete me failed status={st} body={body[:200]!r}")
            bn = _checkout_num(before)
            an = _checkout_num(after)
            if bn is not None and an is not None:
                samples.append(float(an - bn))
            else:
                samples.append("UNAVAILABLE")

        # aggregate pool bookends (first before / last after already per-delete)
        # also write bookend files as mean of available
        numeric = [s for s in samples if isinstance(s, float)]
        if numeric:
            mean = sum(numeric) / len(numeric)
            mean_s = f"{mean:.4f}"
            _write_json(
                pool_dir / f"{prefix}_serial_before.json",
                {"note": "per-DELETE bracketing; mean over samples", "samples": samples},
            )
            _write_json(
                pool_dir / f"{prefix}_serial_after.json",
                {
                    "mean_checkouts_per_delete": mean,
                    "n": len(numeric),
                    "unavailable": len(samples) - len(numeric),
                },
            )
        else:
            mean_s = "UNAVAILABLE"
            _write_json(
                pool_dir / f"{prefix}_serial_before.json",
                {"checkout_count": "UNAVAILABLE", "samples": samples},
            )
            _write_json(
                pool_dir / f"{prefix}_serial_after.json",
                {"checkout_count": "UNAVAILABLE", "samples": samples},
            )

        # SQL across all DELETE windows
        text = sql_log.read_text(encoding="utf-8", errors="replace")
        windows: list[str] = []
        for i in range(N_SERIAL):
            b = f"--- DELETE BEGIN {i} ---"
            e = f"--- DELETE END {i} ---"
            if b in text and e in text:
                windows.append(text.split(b, 1)[1].split(e, 1)[0])
        joined = "\n".join(windows)
        multi = statement_multiset(joined)
        kc = keyword_counts(multi)
        parsed = {
            "keyword_counts": kc,
            "multiset": multi[:40],
            "distinct": len(multi),
        }

        report_path = OUT / "users_me_delete" / "serial_report.md"
        section = f"""# users_me_delete serial -- {subject}

- N_deletes: {N_SERIAL}
- method: per-DELETE pool bracketing
- statuses: {delete_statuses[0] if delete_statuses else 'n/a'} x{len(delete_statuses)}
- mean_checkouts_per_delete: {mean_s}
- per_delete_samples: {samples}
- pool artifacts: `users_me_delete/pool/{prefix}_serial_before.json`, `users_me_delete/pool/{prefix}_serial_after.json`
- sql log: `users_me_delete/sql/{sql_name}`

## SQL multiset (DELETE windows only)

{_fmt_multiset(parsed)}

"""
        if subject == "head":
            report_path.write_text(section, encoding="utf-8")
        else:
            prev = (
                report_path.read_text(encoding="utf-8") if report_path.is_file() else ""
            )
            # build diff table
            head_kc = {}
            if "keyword_counts:" in prev:
                # re-parse head sql for diff
                head_log = OUT / "users_me_delete" / "sql" / "head_serial_echo.log"
                if head_log.is_file():
                    ht = head_log.read_text(encoding="utf-8", errors="replace")
                    hw = []
                    for i in range(N_SERIAL):
                        b = f"--- DELETE BEGIN {i} ---"
                        e = f"--- DELETE END {i} ---"
                        if b in ht and e in ht:
                            hw.append(ht.split(b, 1)[1].split(e, 1)[0])
                    hm = statement_multiset("\n".join(hw))
                    head_kc = keyword_counts(hm)
                    head_set = {s for s, _ in hm}
                    cold_set = {s for s, _ in multi}
                    head_only = sorted(head_set - cold_set)
                    cold_only = sorted(cold_set - head_set)
                else:
                    head_only = ["(head sql missing)"]
                    cold_only = []
            else:
                head_only = []
                cold_only = []

            diff = f"""
# Diff head vs hot-cold

| metric | head | hot-cold |
| --- | --- | --- |
| mean_checkouts_per_delete | (see head section) | {mean_s} |
| SELECT count | {head_kc.get('SELECT', 'n/a')} | {kc.get('SELECT')} |
| INSERT count | {head_kc.get('INSERT', 'n/a')} | {kc.get('INSERT')} |
| UPDATE count | {head_kc.get('UPDATE', 'n/a')} | {kc.get('UPDATE')} |
| DELETE count | {head_kc.get('DELETE', 'n/a')} | {kc.get('DELETE')} |

## head-only statements

{chr(10).join('- ' + s[:180] for s in head_only) if head_only else '- none'}

## hot-cold-only statements

{chr(10).join('- ' + s[:180] for s in cold_only) if cold_only else '- none'}

"""
            report_path.write_text(prev + "\n" + section + diff, encoding="utf-8")
    finally:
        _stop_server(proc)
        _compose(project, root, "down", "-v")


def _sql_windows_multiset(sql_log: Path) -> tuple[list[tuple[str, int]], dict[str, int]]:
    text = sql_log.read_text(encoding="utf-8", errors="replace")
    windows: list[str] = []
    for i in range(N_SERIAL):
        b = f"--- DELETE BEGIN {i} ---"
        e = f"--- DELETE END {i} ---"
        if b in text and e in text:
            windows.append(text.split(b, 1)[1].split(e, 1)[0])
    multi = statement_multiset("\n".join(windows))
    return multi, keyword_counts(multi)


def _agg_timing(rows: list[dict[str, Any]]) -> dict[str, Any]:
    if not rows:
        return {
            "statement_ms_sum_mean": "UNAVAILABLE",
            "commit_count_mean": "UNAVAILABLE",
            "commit_ms_sum_mean": "UNAVAILABLE",
            "residual_ms_mean": "UNAVAILABLE",
        }
    return {
        "statement_ms_sum_mean": round(
            sum(r["statement_ms_sum"] for r in rows) / len(rows), 4
        ),
        "commit_count_mean": round(
            sum(r["commit_count"] for r in rows) / len(rows), 4
        ),
        "commit_ms_sum_mean": round(
            sum(r["commit_ms_sum"] for r in rows) / len(rows), 4
        ),
        "residual_ms_mean": round(
            sum(r["residual_ms"] for r in rows) / len(rows), 4
        ),
    }


def _write_wall_samples(
    path: Path, subject: str, case: str, samples_ms: list[float]
) -> dict[str, Any]:
    obj = {
        "subject": subject,
        "case": case,
        "n": len(samples_ms),
        "samples_ms": samples_ms,
        "mean_ms": round(sum(samples_ms) / len(samples_ms), 4) if samples_ms else 0.0,
        "p50_ms": round(_p50(samples_ms), 4) if samples_ms else 0.0,
    }
    _write_json(path, obj)
    return obj


def run_delete_me_deep_subject(subject: str, metrics_store: dict[str, Any]) -> None:
    """Phase 2A Case A: users_me_delete with D1-D3."""
    if subject == "head":
        tree_proof_head()
        root = HEAD_ROOT
        project = "probe-del-head"
        prefix = "head"
    else:
        tree_proof_hotcold()
        root = HOTCOLD_ROOT
        project = "probe-del-hotcold"
        prefix = "hotcold"

    case_dir = DELETE_OUT / "users_me_delete"
    sql_log = case_dir / "sql" / f"{prefix}_serial_echo.log"
    timing_path = case_dir / "sql_timing" / f"{prefix}.jsonl"
    pool_dir = case_dir / "pool"
    engine_path = case_dir / "engine" / f"{prefix}_probe.json"

    _up_db(project, root)
    _prestart(subject, root)
    proc = _start_server(subject, sql_log, sql_timing=timing_path)
    checkout_samples: list[float | str] = []
    wall_samples: list[float] = []
    timing_rows: list[dict[str, Any]] = []
    statuses: list[int] = []
    try:
        _wait_ready()
        _write_json(engine_path, _engine_probe())
        timing_path.write_text("", encoding="utf-8")
        for i in range(N_SERIAL):
            email = (
                f"probe2a-me-{prefix}-{i}-{int(time.time() * 1000)}@example.com"
            )
            raw, hdrs = _json_body(
                {
                    "email": email,
                    "password": USER_PASSWORD,
                    "full_name": "probe2a-me",
                }
            )
            st, body = _http(
                "POST", BASE + "/api/v1/users/signup", headers=hdrs, body=raw
            )
            if st not in (200, 201):
                raise RuntimeError(f"signup failed status={st} body={body[:200]!r}")
            token = _login(email, USER_PASSWORD)

            before = _pool()
            _timing_reset()
            _banner(sql_log, f"--- DELETE BEGIN {i} ---")
            t0 = time.perf_counter()
            st, body = _http(
                "DELETE",
                BASE + "/api/v1/users/me",
                headers={"Authorization": f"Bearer {token}"},
            )
            wall_ms = (time.perf_counter() - t0) * 1000.0
            _banner(sql_log, f"--- DELETE END {i} ---")
            slice_ = _timing_slice()
            after = _pool()
            statuses.append(st)
            if st != 200:
                raise RuntimeError(f"delete me failed status={st} body={body[:200]!r}")

            bn = _checkout_num(before)
            an = _checkout_num(after)
            if bn is not None and an is not None:
                checkout_samples.append(float(an - bn))
            else:
                checkout_samples.append("UNAVAILABLE")

            residual = (
                wall_ms - slice_["statement_ms_sum"] - slice_["commit_ms_sum"]
            )
            row = {
                "i": i,
                "wall_ms": round(wall_ms, 6),
                "statements": slice_["statements"],
                "commits": slice_["commits"],
                "statement_ms_sum": slice_["statement_ms_sum"],
                "commit_ms_sum": slice_["commit_ms_sum"],
                "commit_count": slice_["commit_count"],
                "residual_ms": round(residual, 6),
            }
            timing_rows.append(row)
            wall_samples.append(wall_ms)
            with timing_path.open("a", encoding="utf-8") as fh:
                fh.write(json.dumps(row) + "\n")

        numeric = [s for s in checkout_samples if isinstance(s, float)]
        mean_co = sum(numeric) / len(numeric) if numeric else None
        _write_json(
            pool_dir / f"{prefix}_serial_before.json",
            {"method": "per-DELETE", "samples": checkout_samples},
        )
        _write_json(
            pool_dir / f"{prefix}_serial_after.json",
            {
                "mean_checkouts_per_delete": mean_co
                if mean_co is not None
                else "UNAVAILABLE",
                "n": len(numeric),
                "unavailable": len(checkout_samples) - len(numeric),
            },
        )
        wall_obj = _write_wall_samples(
            case_dir / "wall_samples.json"
            if subject == "head"
            else case_dir / f"wall_samples_{prefix}.json",
            subject,
            "users_me_delete",
            wall_samples,
        )
        # merge wall samples into single wall_samples.json after both subjects
        metrics_store[subject] = {
            "wall": wall_obj,
            "wall_samples": wall_samples,
            "checkout_mean": mean_co,
            "checkout_samples": checkout_samples,
            "timing_agg": _agg_timing(timing_rows),
            "statuses": statuses,
        }
        multi, kc = _sql_windows_multiset(sql_log)
        metrics_store[subject]["keyword_counts"] = kc
        metrics_store[subject]["multiset"] = multi
        metrics_store[subject]["sql_log"] = str(sql_log.relative_to(DELETE_OUT))
    finally:
        _stop_server(proc)
        _compose(project, root, "down", "-v")


def finalize_delete_me_deep(metrics_store: dict[str, Any]) -> None:
    case_dir = DELETE_OUT / "users_me_delete"
    # merge wall samples: plan wants one wall_samples.json -- store both subjects
    head_w = metrics_store.get("head", {}).get("wall_samples", [])
    cold_w = metrics_store.get("hot-cold", {}).get("wall_samples", [])
    _write_json(
        case_dir / "wall_samples.json",
        {
            "case": "users_me_delete",
            "n": N_SERIAL,
            "head": {
                "samples_ms": head_w,
                "mean_ms": round(sum(head_w) / len(head_w), 4) if head_w else None,
                "p50_ms": round(_p50(head_w), 4) if head_w else None,
            },
            "hot-cold": {
                "samples_ms": cold_w,
                "mean_ms": round(sum(cold_w) / len(cold_w), 4) if cold_w else None,
                "p50_ms": round(_p50(cold_w), 4) if cold_w else None,
            },
        },
    )
    for extra in ("wall_samples_head.json", "wall_samples_hotcold.json"):
        p = case_dir / extra
        if p.is_file():
            p.unlink()

    def _cell(subject: str, key: str) -> Any:
        m = metrics_store.get(subject, {})
        if key == "wall_p50":
            return m.get("wall", {}).get("p50_ms", "UNAVAILABLE")
        if key == "wall_mean":
            return m.get("wall", {}).get("mean_ms", "UNAVAILABLE")
        if key == "checkout":
            v = m.get("checkout_mean")
            return round(v, 4) if isinstance(v, float) else "UNAVAILABLE"
        agg = m.get("timing_agg", {})
        return agg.get(key, "UNAVAILABLE")

    head_kc = metrics_store.get("head", {}).get("keyword_counts", {})
    cold_kc = metrics_store.get("hot-cold", {}).get("keyword_counts", {})
    head_set = {s for s, _ in metrics_store.get("head", {}).get("multiset", [])}
    cold_set = {s for s, _ in metrics_store.get("hot-cold", {}).get("multiset", [])}
    head_only = sorted(head_set - cold_set)
    cold_only = sorted(cold_set - head_set)

    report = f"""# users_me_delete Phase 2A serial

- N_deletes: {N_SERIAL}
- method: per-DELETE pool bracketing + D1 wall + D2 sql_timing + D3 residual
- paths: `users_me_delete/wall_samples.json`, `users_me_delete/sql_timing/*.jsonl`, `users_me_delete/sql/*.log`, `users_me_delete/pool/*`, `users_me_delete/engine/*`

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | {_cell('head', 'wall_p50')} | {_cell('hot-cold', 'wall_p50')} |
| wall_ms mean | {_cell('head', 'wall_mean')} | {_cell('hot-cold', 'wall_mean')} |
| checkouts_per_delete mean | {_cell('head', 'checkout')} | {_cell('hot-cold', 'checkout')} |
| statement_ms_sum mean | {_cell('head', 'statement_ms_sum_mean')} | {_cell('hot-cold', 'statement_ms_sum_mean')} |
| commit_count mean | {_cell('head', 'commit_count_mean')} | {_cell('hot-cold', 'commit_count_mean')} |
| commit_ms_sum mean | {_cell('head', 'commit_ms_sum_mean')} | {_cell('hot-cold', 'commit_ms_sum_mean')} |
| residual_ms mean | {_cell('head', 'residual_ms_mean')} | {_cell('hot-cold', 'residual_ms_mean')} |
| SELECT count (N deletes) | {head_kc.get('SELECT', 'n/a')} | {cold_kc.get('SELECT', 'n/a')} |
| DELETE count (N deletes) | {head_kc.get('DELETE', 'n/a')} | {cold_kc.get('DELETE', 'n/a')} |

## SQL multiset head

{_fmt_multiset({'keyword_counts': head_kc, 'distinct': len(metrics_store.get('head', {}).get('multiset', [])), 'multiset': metrics_store.get('head', {}).get('multiset', [])[:40]})}

## SQL multiset hot-cold

{_fmt_multiset({'keyword_counts': cold_kc, 'distinct': len(metrics_store.get('hot-cold', {}).get('multiset', [])), 'multiset': metrics_store.get('hot-cold', {}).get('multiset', [])[:40]})}

## head-only statements

{chr(10).join('- ' + s[:180] for s in head_only) if head_only else '- none'}

## hot-cold-only statements

{chr(10).join('- ' + s[:180] for s in cold_only) if cold_only else '- none'}
"""
    (case_dir / "serial_report.md").write_text(report, encoding="utf-8")


def run_users_delete_deep_subject(subject: str, metrics_store: dict[str, Any]) -> None:
    """Phase 2A Case B: admin users_delete with D1-D3."""
    if subject == "head":
        tree_proof_head()
        root = HEAD_ROOT
        project = "probe-del-head"
        prefix = "head"
        env_root = HEAD_ROOT
    else:
        tree_proof_hotcold()
        root = HOTCOLD_ROOT
        project = "probe-del-hotcold"
        prefix = "hotcold"
        env_root = HOTCOLD_ROOT

    case_dir = DELETE_OUT / "users_delete"
    sql_log = case_dir / "sql" / f"{prefix}_serial_echo.log"
    timing_path = case_dir / "sql_timing" / f"{prefix}.jsonl"
    pool_dir = case_dir / "pool"
    engine_path = case_dir / "engine" / f"{prefix}_probe.json"

    _up_db(project, root)
    _prestart(subject, root)
    proc = _start_server(subject, sql_log, sql_timing=timing_path)
    checkout_samples: list[float | str] = []
    wall_samples: list[float] = []
    timing_rows: list[dict[str, Any]] = []
    statuses: list[int] = []
    try:
        _wait_ready()
        _write_json(engine_path, _engine_probe())
        timing_path.write_text("", encoding="utf-8")
        env = _read_env(env_root)
        token_s = _login(env["FIRST_SUPERUSER"], env["FIRST_SUPERUSER_PASSWORD"])

        for i in range(N_SERIAL):
            email = (
                f"probe2a-adm-{prefix}-{i}-{int(time.time() * 1000)}@example.com"
            )
            raw, hdrs = _json_body(
                {
                    "email": email,
                    "password": USER_PASSWORD,
                    "full_name": "probe2a-adm",
                }
            )
            st, body = _http(
                "POST",
                BASE + "/api/v1/users/",
                headers={**hdrs, "Authorization": f"Bearer {token_s}"},
                body=raw,
            )
            if st not in (200, 201):
                raise RuntimeError(
                    f"admin create failed status={st} body={body[:200]!r}"
                )
            target_id = json.loads(body.decode())["id"]

            before = _pool()
            _timing_reset()
            _banner(sql_log, f"--- DELETE BEGIN {i} ---")
            t0 = time.perf_counter()
            st, body = _http(
                "DELETE",
                BASE + f"/api/v1/users/{target_id}",
                headers={"Authorization": f"Bearer {token_s}"},
            )
            wall_ms = (time.perf_counter() - t0) * 1000.0
            _banner(sql_log, f"--- DELETE END {i} ---")
            slice_ = _timing_slice()
            after = _pool()
            statuses.append(st)
            if st != 200:
                raise RuntimeError(
                    f"users_delete failed status={st} body={body[:200]!r}"
                )

            bn = _checkout_num(before)
            an = _checkout_num(after)
            if bn is not None and an is not None:
                checkout_samples.append(float(an - bn))
            else:
                checkout_samples.append("UNAVAILABLE")

            residual = (
                wall_ms - slice_["statement_ms_sum"] - slice_["commit_ms_sum"]
            )
            row = {
                "i": i,
                "wall_ms": round(wall_ms, 6),
                "statements": slice_["statements"],
                "commits": slice_["commits"],
                "statement_ms_sum": slice_["statement_ms_sum"],
                "commit_ms_sum": slice_["commit_ms_sum"],
                "commit_count": slice_["commit_count"],
                "residual_ms": round(residual, 6),
            }
            timing_rows.append(row)
            wall_samples.append(wall_ms)
            with timing_path.open("a", encoding="utf-8") as fh:
                fh.write(json.dumps(row) + "\n")

        numeric = [s for s in checkout_samples if isinstance(s, float)]
        mean_co = sum(numeric) / len(numeric) if numeric else None
        _write_json(
            pool_dir / f"{prefix}_serial_before.json",
            {"method": "per-DELETE", "samples": checkout_samples},
        )
        _write_json(
            pool_dir / f"{prefix}_serial_after.json",
            {
                "mean_checkouts_per_delete": mean_co
                if mean_co is not None
                else "UNAVAILABLE",
                "n": len(numeric),
                "unavailable": len(checkout_samples) - len(numeric),
            },
        )
        wall_obj = {
            "subject": subject,
            "case": "users_delete",
            "n": len(wall_samples),
            "samples_ms": wall_samples,
            "mean_ms": round(sum(wall_samples) / len(wall_samples), 4),
            "p50_ms": round(_p50(wall_samples), 4),
        }
        multi, kc = _sql_windows_multiset(sql_log)
        metrics_store[subject] = {
            "wall": wall_obj,
            "wall_samples": wall_samples,
            "checkout_mean": mean_co,
            "checkout_samples": checkout_samples,
            "timing_agg": _agg_timing(timing_rows),
            "statuses": statuses,
            "keyword_counts": kc,
            "multiset": multi,
        }
    finally:
        _stop_server(proc)
        _compose(project, root, "down", "-v")


def finalize_users_delete_deep(metrics_store: dict[str, Any]) -> None:
    case_dir = DELETE_OUT / "users_delete"
    head_w = metrics_store.get("head", {}).get("wall_samples", [])
    cold_w = metrics_store.get("hot-cold", {}).get("wall_samples", [])
    _write_json(
        case_dir / "wall_samples.json",
        {
            "case": "users_delete",
            "n": N_SERIAL,
            "head": {
                "samples_ms": head_w,
                "mean_ms": round(sum(head_w) / len(head_w), 4) if head_w else None,
                "p50_ms": round(_p50(head_w), 4) if head_w else None,
            },
            "hot-cold": {
                "samples_ms": cold_w,
                "mean_ms": round(sum(cold_w) / len(cold_w), 4) if cold_w else None,
                "p50_ms": round(_p50(cold_w), 4) if cold_w else None,
            },
        },
    )

    def _cell(subject: str, key: str) -> Any:
        m = metrics_store.get(subject, {})
        if key == "wall_p50":
            return m.get("wall", {}).get("p50_ms", "UNAVAILABLE")
        if key == "wall_mean":
            return m.get("wall", {}).get("mean_ms", "UNAVAILABLE")
        if key == "checkout":
            v = m.get("checkout_mean")
            return round(v, 4) if isinstance(v, float) else "UNAVAILABLE"
        agg = m.get("timing_agg", {})
        return agg.get(key, "UNAVAILABLE")

    head_kc = metrics_store.get("head", {}).get("keyword_counts", {})
    cold_kc = metrics_store.get("hot-cold", {}).get("keyword_counts", {})
    head_set = {s for s, _ in metrics_store.get("head", {}).get("multiset", [])}
    cold_set = {s for s, _ in metrics_store.get("hot-cold", {}).get("multiset", [])}
    head_only = sorted(head_set - cold_set)
    cold_only = sorted(cold_set - head_set)

    report = f"""# users_delete Phase 2A serial

- N_deletes: {N_SERIAL}
- method: per-DELETE pool bracketing + D1 wall + D2 sql_timing + D3 residual
- paths: `users_delete/wall_samples.json`, `users_delete/sql_timing/*.jsonl`, `users_delete/sql/*.log`, `users_delete/pool/*`, `users_delete/engine/*`

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | {_cell('head', 'wall_p50')} | {_cell('hot-cold', 'wall_p50')} |
| wall_ms mean | {_cell('head', 'wall_mean')} | {_cell('hot-cold', 'wall_mean')} |
| checkouts_per_delete mean | {_cell('head', 'checkout')} | {_cell('hot-cold', 'checkout')} |
| statement_ms_sum mean | {_cell('head', 'statement_ms_sum_mean')} | {_cell('hot-cold', 'statement_ms_sum_mean')} |
| commit_count mean | {_cell('head', 'commit_count_mean')} | {_cell('hot-cold', 'commit_count_mean')} |
| commit_ms_sum mean | {_cell('head', 'commit_ms_sum_mean')} | {_cell('hot-cold', 'commit_ms_sum_mean')} |
| residual_ms mean | {_cell('head', 'residual_ms_mean')} | {_cell('hot-cold', 'residual_ms_mean')} |
| SELECT count (N deletes) | {head_kc.get('SELECT', 'n/a')} | {cold_kc.get('SELECT', 'n/a')} |
| DELETE count (N deletes) | {head_kc.get('DELETE', 'n/a')} | {cold_kc.get('DELETE', 'n/a')} |

## SQL multiset head

{_fmt_multiset({'keyword_counts': head_kc, 'distinct': len(metrics_store.get('head', {}).get('multiset', [])), 'multiset': metrics_store.get('head', {}).get('multiset', [])[:40]})}

## SQL multiset hot-cold

{_fmt_multiset({'keyword_counts': cold_kc, 'distinct': len(metrics_store.get('hot-cold', {}).get('multiset', [])), 'multiset': metrics_store.get('hot-cold', {}).get('multiset', [])[:40]})}

## head-only statements

{chr(10).join('- ' + s[:180] for s in head_only) if head_only else '- none'}

## hot-cold-only statements

{chr(10).join('- ' + s[:180] for s in cold_only) if cold_only else '- none'}
"""
    (case_dir / "serial_report.md").write_text(report, encoding="utf-8")


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    readme_src = PROBE_DIR / "README.md"
    if readme_src.is_file():
        (OUT / "README.md").write_text(
            readme_src.read_text(encoding="utf-8"), encoding="utf-8"
        )

    os.environ["PATH"] = str(PACK / ".tools") + os.pathsep + os.environ.get("PATH", "")

    cases = sys.argv[1:] or ["delete_routes"]

    # Phase 1 legacy
    if "users_get" in cases or "users_get_head" in cases:
        print("=== Case 1 users_get head ===", flush=True)
        run_users_get_subject("head")
    if "users_get" in cases or "users_get_baseline" in cases:
        print("=== Case 1 users_get baseline ===", flush=True)
        run_users_get_subject("baseline")
    if "users_me_delete" in cases or "users_me_delete_head" in cases:
        print("=== Case 2 users_me_delete head ===", flush=True)
        run_users_me_delete_subject("head")
    if "users_me_delete" in cases or "users_me_delete_hotcold" in cases:
        print("=== Case 2 users_me_delete hot-cold ===", flush=True)
        run_users_me_delete_subject("hot-cold")

    # Phase 2A
    run_a = "delete_routes" in cases or "users_me_delete_deep" in cases
    run_b = "delete_routes" in cases or (
        "users_delete" in cases and "users_delete" not in ("")
    )
    # disambiguate: bare users_delete means Phase 2A Case B when delete_routes or explicit
    if "users_delete" in cases:
        run_b = True
    if "users_me_delete_deep" in cases:
        run_a = True

    if run_a or run_b:
        _mint_delete_routes_tree()

    if run_a:
        store_a: dict[str, Any] = {}
        print("=== Phase 2A Case A users_me_delete head ===", flush=True)
        run_delete_me_deep_subject("head", store_a)
        print("=== Phase 2A Case A users_me_delete hot-cold ===", flush=True)
        run_delete_me_deep_subject("hot-cold", store_a)
        finalize_delete_me_deep(store_a)

    if run_b:
        store_b: dict[str, Any] = {}
        print("=== Phase 2A Case B users_delete head ===", flush=True)
        run_users_delete_deep_subject("head", store_b)
        print("=== Phase 2A Case B users_delete hot-cold ===", flush=True)
        run_users_delete_deep_subject("hot-cold", store_b)
        finalize_users_delete_deep(store_b)

    print("cases complete", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
