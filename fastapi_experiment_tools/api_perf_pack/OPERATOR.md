# API perf pack operator notes

English ASCII. Living operator rules for remount measurement. Not product law.

Every subject uvicorn or uv run for a remount must be launched through run_with_subject_env.sh.

Label baseline sets UV_PROJECT_ENVIRONMENT=/tmp/perf-baseline-venv in the child so fastapi_baseline_snapshot stays free of a local .venv.

Labels treatment-record-011, treatment-hot-cold, and treatment-head unset UV_PROJECT_ENVIRONMENT in the child via env -u.

Part A does not remount the three-way pack; later remount waves must use this wrapper.

Historical daylight for the shell leak that polluted treatment uvicorn logs is recorded in `out/archive/wave2/compare.md` (report_version 2). Parent shells may stay polluted after baseline; isolation is the child process started by `run_with_subject_env.sh`.

Usage:

```text
./run_with_subject_env.sh <label> -- <command> [args...]
```

Closed labels: `baseline`, `treatment-record-011`, `treatment-hot-cold`, `treatment-head`.

Proof: `bash test_subject_env.sh` must exit 0.
