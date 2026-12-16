# Deployment notes (INERT_META)

Thin hub companion. Fat Compose recipes and `Dockerfile.backend` live under
`impl/substrate/compose_runtime/`.

## Local start

See `development.md` (Local Development and Full Stack sections).

## Deploy overlay

```bash
docker compose -f compose.yml -f compose.deploy.yml build backend
docker compose -f compose.yml -f compose.deploy.yml run --rm backend bash scripts/prestart.sh
docker compose -f compose.yml -f compose.deploy.yml up -d
```

Deploy Traefik uses ACME resolver `le` (TLS-ALPN challenge) with
`tls.certresolver=le` on https routers for `${DOMAIN}` and `adminer.${DOMAIN}`.
Set a public `DOMAIN` before production use. GitHub-hosted CI does not obtain
live Let's Encrypt certificates (config parity only).

Not living law; see `docs/refactoring/refactoring_plan_v1.md` section 12.
