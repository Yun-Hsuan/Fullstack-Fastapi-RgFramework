#!/usr/bin/env bash
# Full Stack Playwright: login + items hard-acceptance under boundary/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$ROOT"
# shellcheck disable=SC1091
set -a
[ -f .env ] && . ./.env
set +a

mkdir -p boundary/impl/playwright/blob-report boundary/impl/playwright/test-results

# Force CI mode so Playwright uses workers=1 (avoids parallel createUser races).
export CI=1
export BUILDKIT_PROGRESS=plain

docker compose build --progress=plain backend playwright
docker compose run --rm backend bash scripts/prestart.sh
docker compose up -d --wait backend mailpit
docker compose run --rm -e CI=1 playwright bunx playwright test --fail-on-flaky-tests --trace=retain-on-failure
docker compose down -v --remove-orphans
echo "run_playwright: OK"
