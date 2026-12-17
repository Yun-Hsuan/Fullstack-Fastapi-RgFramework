#!/usr/bin/env bash
# Thin DELEGATE_HUB trampoline into substrate migrate then directory seed via project uv.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
# shellcheck disable=SC1091
set -a
[ -f .env ] && . ./.env
set +a
# Host uses scripts/uv (.tools pin); container image has uv on PATH.
if [[ -x "$ROOT/.tools/bin/uv" ]]; then
  UV="$ROOT/scripts/uv"
else
  UV="uv"
fi
PYTHONPATH="$ROOT" "$UV" run python impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py
PYTHONPATH="$ROOT" "$UV" run python spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py
