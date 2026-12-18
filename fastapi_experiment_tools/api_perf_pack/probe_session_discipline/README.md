# Phase 1 probe_session_discipline (tools only)

Measure Engine checkouts and SQL for `users_get` and `users_me_delete`.
No edits under `fastapi_treatment_rg` or `fastapi_baseline_snapshot`.

## Artifact root

`fastapi_experiment_tools/api_perf_pack/out/probe_session_discipline/`

Published copy of the Phase 1 and Phase 2A summaries: `fastapi_experiment_tools/api_perf_pack/out/archive/probe_session_discipline/`. Raw SQL logs stay in the gitignored artifact root.

```text
out/probe_session_discipline/
  README.md
  FINDINGS.md
  users_get/
    serial_report.md
    blast_report.md
    sql/
      head_serial_echo.log
      baseline_serial_echo.log
    pool/
      head_serial_before.json
      head_serial_after.json
      head_blast_before.json
      head_blast_after.json
      baseline_serial_before.json
      baseline_serial_after.json
      baseline_blast_before.json
      baseline_blast_after.json
  users_me_delete/
    serial_report.md
    sql/
      head_serial_echo.log
      hotcold_serial_echo.log
    pool/
      head_serial_before.json
      head_serial_after.json
      hotcold_serial_before.json
      hotcold_serial_after.json
```

## Scripts

- `run_probe_server.py` -- wrap treatment/baseline app, SQL log, `GET /__probe__/pool`
- `run_probe_cases.py` -- drive serial + hey, write pool JSON and reports
- `parse_sql_echo.py` -- statement multiset helper

## Phase 2 gate

Fix plans are not authorized from this folder until human reviews `FINDINGS.md`.

## Phase 2A delete_routes

See `out/probe_session_discipline/delete_routes/README.md`.
argv: `users_me_delete_deep`, `users_delete`, `delete_routes`.
