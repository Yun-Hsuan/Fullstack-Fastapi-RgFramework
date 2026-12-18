# Phase 1 FINDINGS -- probe_session_discipline

## 1. Method

- Subjects:
  - `head`: `/home/cloud/workspace/antitrash_spec/fastapi_treatment_rg` at `b3d26ae9472e0f04aceb080befee9522f33bea7c` (TREE_PROOF; porcelain empty)
  - `hot-cold`: `/home/cloud/workspace/treatment-hot-cold/fastapi_treatment_rg` at `ca93f3d51149e07c4dba9e91dba6fdafb612f2d5`
  - `baseline`: `/home/cloud/workspace/antitrash_spec/fastapi_baseline_snapshot/backend` (pool counters UNAVAILABLE by design)
- N serial measured requests: 20
- hey: `-z 10s -c 20` (users_get blast only)
- Launchers (tools only):
  - `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/run_probe_server.py`
  - `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/run_probe_cases.py`
  - `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/parse_sql_echo.py`
- Compose projects: `probe-head`, `probe-baseline`, `probe-hotcold` (db+mailpit; `down -v` between subjects)
- SQL capture: `Engine.before_cursor_execute` -> file log (no product `echo=True`)
- Pool: `GET /__probe__/pool` on wrapped app only; head uses `engine_pool_counters`; hot-cold and baseline return `UNAVAILABLE`

## 2. Artifact index

- `README.md`
- `FINDINGS.md`
- `full_run.log`
- `users_get_run.log` (earlier partial run log; superseded by `full_run.log`)
- `users_get/serial_report.md`
- `users_get/blast_report.md`
- `users_get/sql/head_serial_echo.log`
- `users_get/sql/baseline_serial_echo.log`
- `users_get/pool/head_serial_before.json`
- `users_get/pool/head_serial_after.json`
- `users_get/pool/head_blast_before.json`
- `users_get/pool/head_blast_after.json`
- `users_get/pool/baseline_serial_before.json`
- `users_get/pool/baseline_serial_after.json`
- `users_get/pool/baseline_blast_before.json`
- `users_get/pool/baseline_blast_after.json`
- `users_me_delete/serial_report.md`
- `users_me_delete/sql/head_serial_echo.log`
- `users_me_delete/sql/hotcold_serial_echo.log`
- `users_me_delete/pool/head_serial_before.json`
- `users_me_delete/pool/head_serial_after.json`
- `users_me_delete/pool/hotcold_serial_before.json`
- `users_me_delete/pool/hotcold_serial_after.json`

## 3. users_get measured

Citations: `users_get/serial_report.md`, `users_get/blast_report.md`, `users_get/sql/head_serial_echo.log`, `users_get/pool/head_serial_*.json`, `users_get/pool/head_blast_*.json`.

| metric | head | baseline |
| --- | --- | --- |
| checkouts_per_request (N=20) | **2.0000** | UNAVAILABLE |
| serial SELECT count (window) | 40 (= 2.0 / request) | 40 (= 2.0 / request) |
| serial distinct SQL | 1x principal SELECT (repeated) | 1x `user` SELECT (repeated) |
| blast checkout_delta | 5082 | UNAVAILABLE |
| blast checkin_delta | 5082 | UNAVAILABLE |
| blast approx_rps | 254.10 | 314.50 |

Head serial window SQL (normalized): only

`SELECT s_directory.principal ... FROM s_directory.principal ...` x40

So each measured GET does **two Engine checkouts** and **two principal SELECTs** (same shape). Baseline SQL also shows two SELECTs per request against `"user"`, with pool UNAVAILABLE.

## 4. users_me_delete measured

Citations: `users_me_delete/serial_report.md`, `users_me_delete/sql/head_serial_echo.log`, `users_me_delete/sql/hotcold_serial_echo.log`, `users_me_delete/pool/*`.

Method: per-DELETE pool bracketing (setup signup/login outside each before/after snapshot).

| metric | head | hot-cold |
| --- | --- | --- |
| mean_checkouts_per_delete | **1.0000** (all 20 samples = 1) | UNAVAILABLE (no `app.state.engine` / counters API) |
| SELECT count (20 deletes) | 60 | 60 |
| DELETE count (20 deletes) | 40 | 40 |
| INSERT / UPDATE | 0 / 0 | 0 / 0 |

Per-delete SQL shape (both subjects, identical multiset):

- SELECT principal x2
- SELECT credential by principal_id x1
- DELETE credential x1
- DELETE principal x1

Diff (`users_me_delete/serial_report.md`):

- head-only statements: **none**
- hot-cold-only statements: **none**

Artifacts do **not** support a conclusion that head alone pays an extra dual-SoR DELETE tax relative to hot-cold: both emit credential + principal DELETEs at the same counts.

## 5. Open questions (artifacts do not answer)

- Why Wave4 `users_me_delete` serial_p50 was 19.8 (head) vs 9.3 (hot-cold) when DELETE-window SQL multisets match and head mean checkouts_per_delete is 1.0; pool deltas on hot-cold are UNAVAILABLE, so checkout parity is unproven.
- Whether the two principal SELECTs on `users_get` are necessarily two separate ScopedUow/S1+S3 checkouts with no cache reuse (counters say 2 checkouts; code-path attribution is out of Phase 1 scope).
- Baseline session/checkout discipline under concurrent hey (no counter API).
- Whether login/signup setup cost (outside DELETE brackets) differs between head and hot-cold enough to move end-to-end Wave4 timing (not measured here).

## 6. Phase 2 gate

```text
Phase 1 complete. No fix is authorized from this folder.
A new Cursor plan is required for any product change, drafted only after human review of this FINDINGS.md.
```
