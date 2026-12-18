# Phase 2A FINDINGS -- delete_routes

## 1. Method

- Subjects:
  - `head`: `/home/cloud/workspace/antitrash_spec/fastapi_treatment_rg` at `b3d26ae9472e0f04aceb080befee9522f33bea7c` (TREE_PROOF; porcelain empty)
  - `hot-cold`: `/home/cloud/workspace/treatment-hot-cold/fastapi_treatment_rg` at `ca93f3d51149e07c4dba9e91dba6fdafb612f2d5`
- N = 20 measured DELETEs per subject per case (setup signup/create/login outside wall timer)
- Compose projects: `probe-del-head`, `probe-del-hotcold` (db+mailpit; `down -v` between subjects)
- Launchers:
  - `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/run_probe_server.py`
  - `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/run_probe_cases.py` (`delete_routes`)
- D1: client `perf_counter` around DELETE HTTP only -> `wall_samples.json`
- D2: `before/after_cursor_execute` statement ms + Engine commit listener -> `sql_timing/*.jsonl`; SQL text banners -> `sql/*.log`
- D3: `residual_ms = wall_ms - statement_ms_sum - commit_ms_sum` (includes client RTT + ASGI)
- Pool: `GET /__probe__/pool` per-DELETE bracketing; Engine: `GET /__probe__/engine`
- Serial only (no hey)

## 2. Artifact index

- `README.md`
- `FINDINGS.md`
- `full_run.log`
- `users_me_delete/serial_report.md`
- `users_me_delete/wall_samples.json`
- `users_me_delete/sql/head_serial_echo.log`
- `users_me_delete/sql/hotcold_serial_echo.log`
- `users_me_delete/sql_timing/head.jsonl`
- `users_me_delete/sql_timing/hotcold.jsonl`
- `users_me_delete/pool/head_serial_before.json`
- `users_me_delete/pool/head_serial_after.json`
- `users_me_delete/pool/hotcold_serial_before.json`
- `users_me_delete/pool/hotcold_serial_after.json`
- `users_me_delete/engine/head_probe.json`
- `users_me_delete/engine/hotcold_probe.json`
- `users_delete/serial_report.md`
- `users_delete/wall_samples.json`
- `users_delete/sql/head_serial_echo.log`
- `users_delete/sql/hotcold_serial_echo.log`
- `users_delete/sql_timing/head.jsonl`
- `users_delete/sql_timing/hotcold.jsonl`
- `users_delete/pool/head_serial_before.json`
- `users_delete/pool/head_serial_after.json`
- `users_delete/pool/hotcold_serial_before.json`
- `users_delete/pool/hotcold_serial_after.json`
- `users_delete/engine/head_probe.json`
- `users_delete/engine/hotcold_probe.json`

## 3. users_me_delete measured

Citation: `users_me_delete/serial_report.md`, `users_me_delete/wall_samples.json`, `users_me_delete/sql_timing/*.jsonl`.

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | 17.9721 | 18.9656 |
| wall_ms mean | 17.3035 | 19.6249 |
| checkouts_per_delete mean | 1.0 | UNAVAILABLE |
| statement_ms_sum mean | 3.6294 | 7.8971 |
| commit_count mean | 1.0 | 2.0 |
| commit_ms_sum mean | 5.6808 | 6.5125 |
| residual_ms mean | 7.9933 | 5.2153 |
| SELECT count (20 deletes) | 60 | 60 |
| DELETE count (20 deletes) | 40 | 40 |

SQL multiset identical (credential DELETE + principal DELETE both sides). head-only statements: **none**.

Isolated wall: head is **not** slower than hot-cold (p50 18.0 vs 19.0). Wave4 serial_p50 gap (19.8 vs 9.3) **did not reproduce** on this isolated DELETE probe.

## 4. users_delete measured

Citation: `users_delete/serial_report.md`, `users_delete/wall_samples.json`, `users_delete/pool/head_serial_after.json`.

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | 25.2182 | 31.699 |
| wall_ms mean | 26.9861 | 30.7853 |
| checkouts_per_delete mean | **2.0** | UNAVAILABLE |
| statement_ms_sum mean | 11.4104 | 9.968 |
| commit_count mean | 1.0 | 3.0 |
| commit_ms_sum mean | 13.4514 | 9.1454 |
| residual_ms mean | 2.1243 | 11.6719 |
| SELECT count (20 deletes) | 100 | 100 |
| DELETE count (20 deletes) | 40 | 40 |

SQL multiset identical (includes workspace item SELECT by owner + credential/principal DELETEs). head-only: **none**.

Isolated wall: head **faster** than hot-cold on this probe (p50 25.2 vs 31.7).

## 5. Hypothesis verdicts H1-H6

| ID | Verdict | Evidence |
| --- | --- | --- |
| H1 | **Pass** | `users_delete` head mean checkouts = 2.0 (`users_delete/pool/head_serial_after.json`, `serial_report.md`) |
| H2 | **Fail** | `users_me_delete` wall p50 head 17.97 **not** >> hot-cold 18.97 (`users_me_delete/serial_report.md`) |
| H2b | **Pass** | Isolated DELETE wall gap absent; Wave4 `users_me_delete` 19.8 vs 9.3 is not explained as DELETE-path SQL/checkout tax on this re-probe -- treat as pack/setup/env or other non-isolated factor until a new plan measures Wave4-shaped setup |
| H3 | **Pass** (topology differs; not root-cause) | head `has_app_state_engine: true` (`users_me_delete/engine/head_probe.json`); hot-cold `false` (`.../hotcold_probe.json`) |
| H4 | **Fail** (reject dual-SoR tax claim) | both subjects emit credential + principal DELETE; head-only statements = none (`serial_report.md` both cases) |
| H5 | **Fail** / N/A for me-delete wall gap | no head>>hot-cold wall gap on me-delete; residual mean head 8.0 vs cold 5.2 does not create a net wall win for cold |
| H6 | **Inconclusive as Wave4 cause** | me-delete: commit_ms similar (5.7 vs 6.5); statement_ms cold higher (7.9 vs 3.6). users_delete: head one commit (13.5 ms sum) vs cold three commits (9.1 ms sum); wall still favors head. Neither shows head uniquely dominated by a slow single statement vs cold |

## 6. Open questions (artifacts do not answer)

- Why Wave4 pack `users_me_delete` serial_p50 was 19.8 (head) vs 9.3 (hot-cold) when isolated DELETE walls are comparable or favor head -- need Wave4-shaped setup measurement (signup Argon2 / ordering / cold start) in a **new** plan if still required.
- Whether hot-cold commit_count 2 (me-delete) / 3 (users_delete) vs head 1 is the structural Session-per-call difference; not proven as Wave4 latency cause.
- Residual_ms still includes client RTT + ASGI; no product spans to name a Python line.
- `users_get` double-checkout product work remains deferred (out of this folder).

## 7. Phase 2B gate

```text
Phase 2A complete. No product fix is authorized from this folder.
A new Cursor plan is required for any treatment change, drafted only after human review of this FINDINGS.md.
users_get product work stays deferred until that review.
```
