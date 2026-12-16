#!/usr/bin/env bash
# Full Stack smoke: Adminer :8080, Traefik :8090, health, SPA HTML on :8000/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$ROOT"
# shellcheck disable=SC1091
set -a
[ -f .env ] && . ./.env
set +a

docker compose down -v --remove-orphans || true
docker compose build backend
docker compose run --rm backend bash scripts/prestart.sh
docker compose up -d --wait backend adminer proxy

curl -sf http://localhost:8000/api/v1/utils/health-check/ >/dev/null
curl -sf http://localhost:8000/ | grep -q 'id="root"'
test "$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8080)" = "200"
# Traefik insecure API often 301s / to /dashboard/; follow redirects.
test "$(curl -s -o /dev/null -w '%{http_code}' -L http://localhost:8090/)" = "200"

bash "$ROOT/impl/substrate/ci_gate/run_structural_trip.sh"

docker compose down -v --remove-orphans
echo "smoke_full_stack: OK"
