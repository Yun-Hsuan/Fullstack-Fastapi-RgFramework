#!/usr/bin/env bash
# Subject env helpers for api_perf_pack remount operators.
# Sourced by run_with_subject_env.sh. No product imports.

SUBJECT_ENV_BASELINE_UV_PROJECT_ENVIRONMENT=/tmp/perf-baseline-venv

subject_env_validate_label() {
  case "${1:-}" in
    baseline|treatment-record-011|treatment-hot-cold|treatment-head)
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}
