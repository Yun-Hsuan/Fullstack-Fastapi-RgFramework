#!/usr/bin/env bash
# Substrate CI recipe: run edge Cross-Port suites with uv.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$ROOT"
# shellcheck disable=SC1091
set -a
[ -f .env ] && . ./.env
set +a
uv run pytest \
  spaces/edge_public/test/http_edge/tenant_surface/ \
  spaces/edge_admin/test/http_admin/ \
  -q
