#!/usr/bin/env bash
# Fail-closed structural Trip on the live tree (not Playwright).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$ROOT"
"$ROOT/scripts/uv" run python boundary/impl/structural_trip/run_all.py
echo "run_structural_trip: OK"
