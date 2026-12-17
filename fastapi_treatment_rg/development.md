# FastAPI Treatment - Development

## Clean grid (project CLIs)

This repo does **not** use host-global `bun` or `uv` as the primary path.
Pinned CLIs live under gitignored `.tools/bin/` (see
`impl/substrate/host_toolchain/tool_pins.env`).

```bash
./scripts/bootstrap_tools.sh
```

Then always call:

- `./scripts/uv ...`  -- project `.tools/bin/uv` only
- `./scripts/bun ...` -- project `.tools/bin/bun` only

Do not `curl | bash` bun into `~/.bun`, and do not rely on `~/.local/bin/uv`.

## Local Development

For local development, run PostgreSQL and Mailpit with Docker Compose, and run
the FastAPI ASGI process and Vite console on the host.

Start supporting services:

```bash
docker compose up -d db mailpit
```

Bootstrap project CLIs (once per machine / after pin bump), install Python
deps, and prepare the database (from repo root):

```bash
./scripts/bootstrap_tools.sh
./scripts/uv sync
./scripts/prestart.sh
```

Start the API (treatment ASGI entry; not baseline `fastapi dev app/main.py`):

```bash
./scripts/serve.sh
```

Equivalent (still project uv only):

```bash
PYTHONPATH="$PWD" ./scripts/uv run uvicorn --factory \
  impl.substrate.compose_runtime.substrate_asgi_factory.substrate_asgi_factory:create_app \
  --reload --host 0.0.0.0 --port 8000
```

In another terminal, from the repo root:

```bash
./scripts/bun install
./scripts/bun run dev
```

(`./scripts/bun run dev` filters the `console-tenant-web` workspace under
`spaces/console_tenant/impl/web_console`.)

Console topology (Phase 6D-C DRAFT): `@S_console_tenant` Domain plane
`@P_web_console` with subplanes `shell` / `auth` / `workspace` / `settings` /
`design` / `api_client`, plus SSOT `@P_console_i18n` locale catalogs
(`bind_web_console_to_console_i18n`). Managed shadcn sidebar kit lives under
censused `design/console_ui_*` sites; Sonner toaster mounts once in
`console_shell_boot` via `console_ui_sonner` + `console_toast_notify`.
`console_app_layout` composes SidebarProvider + Inset + Trigger; AppSidebar is
`collapsible="icon"` with active nav and `console_user_menu` (Settings + Log
out). Authed `/settings` hosts profile / password / danger tabs
(`PATCH|DELETE /api/v1/users/me*`). Guest AuthLayout pages: `/login`,
`/signup`, `/recover-password`, `/reset-password?token=` (bodies via
`console_*_form`); login links Forgot + Sign up. API helpers include
`registerUser` / `recoverPassword` / `resetPassword`. Recovery inbox
roundtrip is covered by Playwright `reset-password.spec.ts` under Full Stack
(Mailpit + SMTP). Authed `/items` uses DataTable with Add/Edit/Delete dialogs
(`PUT|DELETE /api/v1/items/{id}`). Admin Users SPA (`@S_console_admin`) is at
`/admin` (same-origin baked dist; `ADMIN_SPA_REQUIRED=1` on Full Stack).
Platform `@S_tenant` is DRAFT with isolation default `IMPLICIT_SINGLE`
(no RLS / no `tenant_id` schema this wave). Adminer `:8080` is DB UI only,
not a tenant console. record_006/007 residual knife is closed (still DRAFT;
no AUTHORIZED).

URLs:

- Console (Vite): <http://localhost:5173> (login at <http://localhost:5173/login>)
- Admin Users SPA (same origin; proxied to admin Vite `:5174`): <http://localhost:5173/admin>
  (`./scripts/bun run dev` starts both tenant `:5173` and admin `:5174`)
  Theme is shared via `treatment-pkg-js/ui_theme` (`vite-ui-theme`); both SPA
  boots wrap `ThemeProvider` (`UI_THEME_SHARED_BOOT`). SPACE-local skills:
  `spaces/console_tenant/.cursor/skills/craft-ui-theme-seam/` and
  `spaces/console_admin/.cursor/skills/craft-ui-theme-seam/`. Do not use bare
  `:5174` as the browser entry (wrong `/login` origin).
- Backend API: <http://localhost:8000>
- OpenAPI docs: <http://localhost:8000/docs>
- Mailpit: <http://localhost:8025>

Stop a host `./scripts/serve.sh` before starting the Compose backend (both use
port `8000`). After Cross-Port pytest, re-run `./scripts/prestart.sh` so
`FIRST_SUPERUSER_PASSWORD` matches `.env`. After truncate/pytest also clear the
browser `localStorage` key `access_token` on `http://localhost:5173` and
re-login; a stale JWT yields `GET /api/v1/users/me` `404` `User not found` and
hides the sidebar Account/Settings (`UserMenu`). `SECRET_KEY=changethis` may
log `InsecureKeyLengthWarning` and matches the baseline default (daylight; not
a defect to "fix" in Local DRAFT).

## Full Stack with Docker Compose

Build and migrate, then bring up the stack (proxy, db, adminer, backend, mailpit).
Image bun/uv versions are asserted against
`impl/substrate/host_toolchain/tool_pins.env`.

```bash
docker compose build backend
docker compose run --rm backend bash scripts/prestart.sh
docker compose up -d
```

For sync/rebuild during development (optional):

```bash
docker compose watch
```

URLs:

- Console SPA (built dist on backend): <http://localhost:8000/>
- Admin Users SPA (`/admin`, not Adminer): <http://localhost:8000/admin>
- Backend API: <http://localhost:8000/api/v1/>
- OpenAPI docs: <http://localhost:8000/docs>
- Adminer (DB UI on `:8080`; not the `/admin` SPA): <http://localhost:8080>
- Traefik dashboard: <http://localhost:8090>
- Mailpit: <http://localhost:8025>

Full Stack Compose defaults `FRONTEND_HOST=http://localhost:8000`,
`CONSOLE_SPA_REQUIRED=1`, and `ADMIN_SPA_REQUIRED=1` so image-built tenant and
admin `dist` trees must be present. Local Vite on `:5173` (tenant) / `:5174`
(admin) remains the host-dev path when those env flags are unset and `dist` is
absent; tenant Vite proxies `/admin` to `http://127.0.0.1:5174` so product
Admin stays same-origin on `http://localhost:5173/admin`. Prefer
`http://localhost:5173/admin/` (or Full Stack `:8000/admin`); bare `:5174` is
not the product entry. Adminer `:8080` is DB UI only, not the `/admin` SPA.

Smoke (Docker required):

```bash
bash impl/substrate/ci_gate/smoke_full_stack.sh
```

Playwright hard gate (login / items / admin / signup / reset-password /
user-settings; Docker required; Compose override + baked SPAs):

```bash
bash impl/substrate/ci_gate/run_playwright.sh
```

Deploy ACME (resolver `le`) needs a public `DOMAIN` via
`compose.yml` + `compose.deploy.yml`. Local Full Stack stays HTTP on `:8000`
/ Adminer `:8080` / Traefik `:8090`. CI does not obtain live Let's Encrypt certs.

## Environment

Root `.env` (loaded by `prestart.sh` / `serve.sh` and Compose):

| Key | Role |
|-----|------|
| `DATABASE_URL` | Host Postgres DSN (`localhost:5432`) |
| `POSTGRES_*` | Compose db container |
| `FIRST_SUPERUSER` / `FIRST_SUPERUSER_PASSWORD` | Seeded login user |
| `SECRET_KEY` | JWT signing (`changethis` allowed when `FASTAPI_ENV=development`) |
| `FASTAPI_ENV` | `development` for local work |
| `FRONTEND_HOST` | CORS origin (default `http://localhost:5173`) |
| `EMAILS_FROM_EMAIL` | Enables mail when `SMTP_HOST` is set (Compose override sets `mailpit`) |

Console Vite env (`spaces/console_tenant/impl/web_console/.env` and
`spaces/console_admin/impl/admin_console/.env`):

| Key | Role |
|-----|------|
| `VITE_API_URL` | Browser API base (default `http://localhost:8000`) |

Notes:

- Vite listen port **5173** is set in `vite.config.ts`.
- Packaging: real root `uv.lock` (workspace member `impl/substrate/pkg_python`) and
  root `bun.lock` (workspaces include the console app).
- CLI pins: `impl/substrate/host_toolchain/tool_pins.env` (shared with
  `Dockerfile.backend`).
- Fat Compose recipes and `Dockerfile.backend` live under
  `impl/substrate/compose_runtime/`; root `compose*.yml` files are thin includes.
- Deploy overlay: `docker compose -f compose.yml -f compose.deploy.yml ...`
  (see `deployment-docker-compose.md`).

## What this is not

- Not a repo-root `frontend/` or `backend/` tree (Sec 12).
- Not a full baseline TanStack / openapi-ts / shadcn console port.
- Not `POST /api/v1/private/users/` (Playwright fixtures use admin `POST /users/`).
- Not Jinja / React Email pixel-identical mail HTML (inline templates; functional links IN).
- Not host-global bun/uv as the primary Local path.
- Not a second Postgres for admin (shared Domain SoR via `@S_edge_admin`).
