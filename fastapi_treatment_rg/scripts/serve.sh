#!/usr/bin/env bash
# Thin DELEGATE_HUB trampoline into substrate_asgi_factory via project uv.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
# shellcheck disable=SC1091
set -a
[ -f .env ] && . ./.env
set +a
PYTHONPATH="$ROOT" exec "$ROOT/scripts/uv" run uvicorn --factory \
  impl.substrate.compose_runtime.substrate_asgi_factory.substrate_asgi_factory:create_app \
  --reload --host 0.0.0.0 --port 8000
