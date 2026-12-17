#!/usr/bin/env bash
# Polluted-parent asserts for run_with_subject_env.sh.
set -euo pipefail

PACK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WRAP="${PACK_DIR}/run_with_subject_env.sh"
PY_UNSET='import os,sys; sys.exit(0 if "UV_PROJECT_ENVIRONMENT" not in os.environ else 1)'

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

# 1) Pollute parent intentionally.
export UV_PROJECT_ENVIRONMENT=/tmp/perf-baseline-venv

# 2) Baseline child must print the locked path.
BASE_OUT="$("${WRAP}" baseline -- printenv UV_PROJECT_ENVIRONMENT)"
[[ "${BASE_OUT}" == "/tmp/perf-baseline-venv" ]] || fail "baseline child env got: ${BASE_OUT}"

# 3) treatment-head child must not see the var.
"${WRAP}" treatment-head -- python3 -c "${PY_UNSET}" || fail "treatment-head child still has UV_PROJECT_ENVIRONMENT"

# 4) treatment-record-011 child must not see the var.
"${WRAP}" treatment-record-011 -- python3 -c "${PY_UNSET}" || fail "treatment-record-011 child still has UV_PROJECT_ENVIRONMENT"

# 5) treatment-hot-cold child must not see the var.
"${WRAP}" treatment-hot-cold -- python3 -c "${PY_UNSET}" || fail "treatment-hot-cold child still has UV_PROJECT_ENVIRONMENT"

# 6) Unknown label exits non-zero (plan: exit 2).
set +e
"${WRAP}" not-a-label -- true
EC_UNKNOWN=$?
set -e
[[ "${EC_UNKNOWN}" -eq 2 ]] || fail "unknown label exit=${EC_UNKNOWN} want=2"

# 7) Missing -- exits 2.
set +e
"${WRAP}" baseline true
EC_MISSING=$?
set -e
[[ "${EC_MISSING}" -eq 2 ]] || fail "missing -- exit=${EC_MISSING} want=2"

echo "test_subject_env: ok"
exit 0
