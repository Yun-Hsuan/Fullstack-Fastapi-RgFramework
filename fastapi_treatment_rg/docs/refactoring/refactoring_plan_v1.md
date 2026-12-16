# FastAPI Treatment Refactoring Plan v1

Status: FINAL FREEZE (Round 5) + **v1.1** designer intent + **v1.2** substrate toolchain  
Modality: Round 5 was document-only; Phase 2+ mint DRAFT census (no AUTHORIZED in these slices)  
Governing law: RFC 2.0 (`.cursor/rules/rg-01` .. `rg-03`)  
Baseline reference (read-only): `../fastapi_baseline_snapshot/`  
Derivation: five draft/review rounds with roles R1 SaaS architect, R2 IAM/ReBAC, R3 Entitlement/FinOps, R4 RFC 2.0 geometry, R5 Strangler/baseline align

## 1. Goal

Freeze Branch SPACE topology for a Strangler-Fig refactor of the Full Stack FastAPI baseline into an enterprise multi-tenant SaaS shape under RFC 2.0.

This document is the sole Phase-1 deliverable. SPACE census landing requires a separate execution plan after human accept.

## 2. Non-goals

- Minting `proto/`, `spaces/`, `boundary/`, `.prg` / `.rg` / `.trg`, `impl/`, or `test/`
- Copying baseline trees into this treatment group
- Choosing vendors (KMS, IdP, LLM, PSP)
- PLANE / SITE census detail beyond SPACE homes named here
- AUTHORIZED stamps or empty Domain/CONNECTOR shells

## 3. Informal partitions

`Control_Plane` and `Application_Plane` are narrative labels only. They MUST NOT become Domain sites, planes, or SPACES at Branch root.

```mermaid
flowchart TB
  root["repo_root Branch plus B_root"]

  identity["@S_identity"]
  directory["@S_directory"]
  access["@S_access"]
  notify["@S_notify"]
  workspace["@S_workspace"]
  edgePublic["@S_edge_public"]
  audit["@S_audit"]
  types["@S_platform_types"]

  tenant["@S_tenant"]
  secrets["@S_secrets"]
  entitlement["@S_entitlement"]
  meter["@S_meter"]
  edgeAdmin["@S_edge_admin"]
  agentRt["@S_agent_runtime"]

  root --> identity
  root --> directory
  root --> access
  root --> notify
  root --> workspace
  root --> edgePublic
  root --> audit
  root --> types
  root --> tenant
  root --> secrets
  root --> entitlement
  root --> meter
  root --> edgeAdmin
  root --> agentRt
```

## 4. SPACE catalog

### 4.1 Baseline mint-set (strangler phases 2-3)

| space_id | class | Intent |
|---|---|---|
| `@S_identity` | DOMAIN | Authentication SoR; authn-method seam |
| `@S_directory` | DOMAIN | Users, groups, membership; baseline User aggregate |
| `@S_access` | DOMAIN | Authorization PDP; RBAC mode first; authz-model seam |
| `@S_notify` | DOMAIN | Outbound messaging; channel seam |
| `@S_workspace` | DOMAIN | Product vertical; baseline Items aggregate |
| `@S_edge_public` | DOMAIN | Public HTTP edge; inbound webhook plane; baseline admin/superuser routes until cutover |
| `@S_audit` | DOMAIN | Thin audit: identity authentication events only; DUMMY-tolerant until enrich |
| `@S_platform_types` | SSOT | Inert shared types and handles |

### 4.2 Platform mint-set (strangler phase 4)

| space_id | class | Intent |
|---|---|---|
| `@S_tenant` | DOMAIN | Tenant/org registry; isolation-mode seam (baseline = implicit single-tenant) |
| `@S_secrets` | DOMAIN | Secret custody SoR; provider seam; NOT folded into identity |
| `@S_entitlement` | DOMAIN | SKU/plan/feature gates; quota policy ceilings |
| `@S_meter` | DOMAIN | Usage event fabric; remaining projection over events + entitlement policy |
| `@S_edge_admin` | DOMAIN | Admin HTTP edge; cutover superuser admin routes off `@S_edge_public` |

### 4.3 Post-parity

| space_id | class | Intent |
|---|---|---|
| `@S_agent_runtime` | DOMAIN | Agent invocation; model-provider seam; emits `agent_token` usage |

### 4.4 Deferred (named; not early `[[child_spaces]]`)

| id | Rule |
|---|---|
| `@S_commerce` | Mint only when external billing SoR and durable reconcile SLA exist; never fold into `@S_meter` |

### 4.5 Not SPACES

| Concern | Home |
|---|---|
| Feature flags | Plane/seam under `@S_entitlement` |
| Inbound webhooks | Plane under `@S_edge_public` |
| Search | Under `@S_workspace` or defer |

### 4.6 Boundaries

| boundary_id | boundary_path |
|---|---|
| `@B_root` | `boundary/` |
| `@B_<space_snake>` | `spaces/<space_snake>/boundary/` for each minted child |

**Admission law:** never mint empty Domain or CONNECTOR outside the phase mint-set; never AUTHORIZE empty shells.

## 5. AAA / ReBAC / FinOps locks

### 5.1 AAA map

| Concern | Owner |
|---|---|
| Authentication | `@S_identity` |
| Authorization PDP | `@S_access` only |
| PEP | Mandatory on `@S_edge_public` and `@S_edge_admin`; optional domain PEP = enforce-only (no local authorize) |
| Accounting (usage) | `@S_meter` |
| Accounting (security events) | `@S_audit` |
| License / feature / quota policy | `@S_entitlement` |
| Admin IAM surface | baseline `@S_edge_public`; cut over to `@S_edge_admin` when minted |

### 5.2 AuthZ evolution

- Baseline: `@S_access` in RBAC mode (`is_superuser`, ownership).
- `is_superuser` maps to `platform_admin`.
- `owner_id` maps to `item#owner` via `@S_workspace` commands.
- ReBAC upgrade only after the baseline Cross-Port parity gate.
- Deny-by-default cross-tenant after `@S_tenant` mints.
- Subject ID: opaque principal id minted at identity registration; reused as directory subject and access subject across RBAC to ReBAC (no remint).

### 5.3 Tuple ownership (single command owner; persist only in access)

| Relation family | Command owner | Persist |
|---|---|---|
| Tenant roles / member | `@S_tenant` | `@S_access` |
| `group#member` | `@S_directory` (membership SoR) | sync-tuples into `@S_access` |
| `item#owner` | `@S_workspace` | `@S_access` |
| `platform_admin` | edge_public superuser paths (baseline); edge_admin after cutover | `@S_access` |

Group strategy default = sync-tuples (idempotent upsert; membership delete implies revoke). Expand-via-userset is an upgrade seam only.

### 5.4 Entitlement vs meter

| Concern | Owner |
|---|---|
| SKU / plan / feature gate / quota policy | `@S_entitlement` |
| Remaining / usage projection | `@S_meter` (pure projection; no dual remaining SoR in entitlement) |
| Seat license count | `@S_entitlement` |
| `seat_second` occupancy | `@S_meter` dimension (NOT a seat-license substitute) |
| `api_call` | Meter dimension; emitter `@S_edge_public` |
| `agent_token` | Meter dimension; emitter `@S_agent_runtime` |
| Invoice / payment | Deferred `@S_commerce` |

### 5.5 Enforcement

| Gate | Placement | Fail mode |
|---|---|---|
| Hard feature / hard quota | Emitters read entitlement (+ meter remaining view) | fail-closed |
| AuthZ check | PEP to PDP `@S_access` | fail-closed |
| Meter emit / soft telemetry | Emitters to meter | fail-open |

Hard-quota consistency under fail-open emit uses reservation / optimistic window plus reconcile (algorithm deferred to `@S_meter` PLANE mint). Soft warn / overage = N/A until commerce.

Meter event schema fields (doc-level): `dimension`, `idempotency_key`, `unit`, `tenant_scope` (implicit single-tenant until `@S_tenant`).

### 5.6 Audit scope

- Baseline thin `@S_audit`: identity authentication / recovery events only.
- Named debt: authz deny/allow audit via `@S_conn_access_audit` at platform phase.

### 5.7 Secrets

- Target SPACE `@S_secrets` (not folded into identity).
- Baseline passwords / sessions stay identity-local adapters.
- Mint `@S_secrets` at platform with `@S_conn_secrets_identity`.

## 6. CONNECTOR_SPACE matrices

Orthography: `@S_conn_<a>_<b>`, `space_class = CONNECTOR`.  
Mesh law: 1-to-1 only; no N-way edge bus; no CONNECTOR to SSOT.

### 6.1 Baseline connectors

- `@S_conn_identity_directory`
- `@S_conn_identity_notify`
- `@S_conn_identity_access`
- `@S_conn_identity_audit`
- `@S_conn_directory_access`
- `@S_conn_workspace_access`
- `@S_conn_edge_public_identity`
- `@S_conn_edge_public_directory`
- `@S_conn_edge_public_access`
- `@S_conn_edge_public_workspace`
- `@S_conn_edge_public_notify`

### 6.2 Platform connectors

- `@S_conn_tenant_directory`
- `@S_conn_tenant_entitlement`
- `@S_conn_tenant_audit`
- `@S_conn_access_entitlement`
- `@S_conn_access_audit`
- `@S_conn_entitlement_meter`
- `@S_conn_edge_public_entitlement`
- `@S_conn_edge_public_meter`
- `@S_conn_notify_audit`
- `@S_conn_secrets_identity`
- `@S_conn_workspace_entitlement`
- `@S_conn_edge_admin_tenant`
- `@S_conn_edge_admin_directory`
- `@S_conn_edge_admin_access`
- `@S_conn_edge_admin_entitlement`
- `@S_conn_edge_admin_meter`
- `@S_conn_edge_admin_audit`

### 6.3 Agent connectors (phase 5)

- `@S_conn_edge_public_agent_runtime`
- `@S_conn_agent_runtime_meter`
- `@S_conn_agent_runtime_entitlement`
- `@S_conn_agent_runtime_access`

### 6.4 Commerce connectors (only with `@S_commerce`)

- `@S_conn_meter_commerce`
- `@S_conn_edge_admin_commerce`
- `@S_conn_commerce_audit`

## 7. Baseline daylight map

| Route | SPACE deps | Status |
|---|---|---|
| POST `/login/access-token` | identity, edge_public | oracle |
| POST `/login/test-token` | identity, directory, edge_public | oracle |
| POST `/password-recovery/{email}` | identity, notify, edge_public | oracle |
| POST `/reset-password/` | identity, edge_public | oracle |
| POST `/password-recovery-html-content/{email}` | identity, notify, edge_public, access | oracle |
| GET `/users/` | directory, access, edge_public | oracle |
| POST `/users/` (superuser create) | directory, access, notify, edge_public | oracle (email when enabled) |
| GET `/users/me` | directory, edge_public | oracle |
| PATCH `/users/me` | directory, edge_public | oracle |
| PATCH `/users/me/password` | directory, identity, edge_public | oracle |
| DELETE `/users/me` | directory, edge_public | oracle |
| POST `/users/signup` | directory, identity, edge_public | oracle (no notify in baseline) |
| GET `/users/{user_id}` | directory, access, edge_public | oracle |
| PATCH `/users/{user_id}` | directory, access, edge_public | oracle |
| DELETE `/users/{user_id}` | directory, access, edge_public | oracle |
| GET `/items/` | workspace, access, edge_public | oracle |
| GET `/items/{id}` | workspace, access, edge_public | oracle |
| POST `/items/` | workspace, access, edge_public | oracle |
| PUT `/items/{id}` | workspace, access, edge_public | oracle |
| DELETE `/items/{id}` | workspace, access, edge_public | oracle |
| GET `/utils/health-check/` | edge_public | oracle |
| POST `/utils/test-email/` | notify, edge_public | oracle |
| POST `/private/users/` | edge_public | deferred debt |

Explicit non-baseline: no JWT refresh route -- do not invent.

Deferred debt: console SPACES, email templates (`reset_password`, `new_account`, `test_email` Jinja parity), private routes.

Phase 3E closed (DRAFT): Alembic + split SQL SoR (`s_directory.principal`, `s_identity.credential`, `s_workspace.item`); product `create_phase3a_app` binds SQL only (fail-loud without `DATABASE_URL`); Cross-Port on Postgres; `scripts/prestart.sh` migrate+seed.

Phase 3F closed (DRAFT): `@S_console_tenant` minted; thin Vite login under `spaces/console_tenant/impl/web_console/`; edge mounts `/api/v1` + CORS for `http://localhost:5173`; full console UI / `@S_console_admin` still deferred.

Audit knife closed (DRAFT, record_001+record_002 debts): broke substrate<->Domain cycle (migrate site has no Domain SoR); removed edge_login directory Domain load; moved new-account HTML to notify; envelope uses `routing_key`; census PORTs for edge siblings and persist; replaced four DUMMY ADAPTER tests; unmaterialized empty connector/platform_types worlds; rebuilt `.trg` with real CONNECTOR/PORT bonds; fail-closed trip tests for A1/A4. Still DRAFT -- no AUTHORIZED. Phase 4A / `@S_edge_admin` not in this wave.

Root hub hygiene (DRAFT): deleted fat root `_tools/`; harness/rebuild/mint are substrate `host_manifests`; root keeps thin `scripts/prestart.sh` and `scripts/serve.sh` plus inert `development.md`. Vite `node_modules/`/`dist/` under `impl/web_console/` stay gitignored; future `rgc` AST scans of `impl/` MUST default-skip `node_modules/`, `dist/`, `__pycache__/`, `.venv*`.

Record_003 knife closed (DRAFT): removed Branch-root seed Domain loads; `directory_principal_seed` uses same-plane persist + `@S_conn_identity_directory`; `alembic/env.py` and `phase3e_pg_harness.py` have no Domain impl strings; admin-target PORTs live on parent `edge_http_edge.prg`; `.trg` caller_line points at `dispatch` / use sites. Still DRAFT -- no AUTHORIZED.

Phase 3G-3J closed (DRAFT): inhabited five baseline Domain-Domain CONNECTOR shells with fail-loud `bridge_*_dispatch` (no invented routing_keys); minted `platform_shared_dto` + root `[[ssot_bindings]]` for directory/identity; moved `main.tsx` under `console_shell_boot`; dematerialized empty `console_tenant` boundary impl/test. Still DRAFT -- no AUTHORIZED. Ready for Tier-0 review of new bridge `.rg` and root `[[ssot_bindings]]`. Agent stop: no Phase-4 product mint; experiment records untouched.

Phase 4 baseline-only closed (DRAFT): `edge_settings_load` maps env to HTTP `AppSettings` (no global AST settings hub); minted `@S_edge_admin` and promoted `edge_users_admin` / `edge_recover_html`; admin Domain hops via `@S_conn_edge_admin_*`; compose mounts admin routers via `@S_conn_edge_public_edge_admin`. Platform mint-set (`@S_tenant` / secrets / entitlement / meter / ReBAC) still seam-reserved. Still DRAFT -- no AUTHORIZED. Tier-0: review new edge_admin and connector `.rg`, settings PORT, root `[[child_spaces]]`.

Phase 5A console daylight closed (DRAFT): ASGI entry `impl/substrate/compose_runtime/serve_phase3a_app.py` + `scripts/serve.sh`; root `.env` gains `SECRET_KEY` / `FASTAPI_ENV` / `FRONTEND_HOST`; living runbook `development.md`; browser login on existing 3F form then thin `console_items_panel` list/create against `/api/v1/items/`; seed always upserts `FIRST_SUPERUSER` credential. Still DRAFT -- no AUTHORIZED.

Phase 5B substrate ops closed (DRAFT): real root `uv.lock` (workspace `impl/substrate/pkg_python`) and `bun.lock` (console workspace); host `uv sync` / `uv run` for prestart+serve; fat Compose under `compose_runtime/` (db, proxy, adminer, backend, mailpit) with root includes; `Dockerfile.backend` multi-stage bun+uv; Local + Full Stack documented in `development.md`; minimal `ci_gate/test_backend.sh`. Playwright Compose and full CI body fill deferred. Still DRAFT -- no AUTHORIZED.

Phase 5C clean-grid toolchain closed (DRAFT): substrate subplane `host_toolchain` pins bun+uv into project `.tools/bin` via `./scripts/bootstrap_tools.sh`; thin `./scripts/bun` and `./scripts/uv` with no host fallback; `Dockerfile.backend` asserts the same `tool_pins.env`. Still DRAFT -- no AUTHORIZED.

Phase 6A console topology + thin AuthLayout closed (DRAFT): `@S_console_tenant` sole Domain `@P_web_console` with DDD subplanes shell/auth/workspace/settings/design/api_client plus SSOT `@P_console_i18n` (`bind_web_console_to_console_i18n`); TanStack Router + ThemeProvider + AuthLayout `/login`; items at `/items`; openapi-ts OUT; `@S_console_admin` OUT.

Phase 6B console visual parity Auth + App shell (DRAFT): parent-owned PORT edges on `console_web_console.prg`; sites `console_brand_logo` / `console_appearance_menu` / `console_site_footer` / `console_app_sidebar` / `console_app_layout`; five public images under `spaces/console_tenant/impl/web_console/public/assets/images/`; teal design tokens; `/login` logo+Appearance menu+footer; authed `/` + `/items` inside sidebar layout with `readCurrentUser` (`GET /api/v1/users/me`); Dockerfile console-build asserts favicon COPY; Admin/Sonner OUT. Still DRAFT -- no AUTHORIZED.

Phase 6C managed sidebar kit into shell/layout (DRAFT): censused design sites `console_style_merge` + `console_ui_{button,input,skeleton,separator,sheet,tooltip,dropdown,avatar,sidebar}` (packages radix/cva/clsx/twMerge managed, not banned); shell `console_user_menu` Log out only; `console_app_layout` uses SidebarProvider+Inset+Trigger; AppSidebar `collapsible="icon"` with nav isActive; ItemsPanel page logout stripped; Settings/Admin still OUT. Still DRAFT -- no AUTHORIZED.

Phase 6D Part A Sonner + Settings (DRAFT): design sites `console_ui_sonner` / `console_toast_notify` / `console_ui_tabs` / `console_ui_dialog` / `console_ui_label`; settings sites `console_settings_page` / `console_profile_edit` / `console_password_change` / `console_account_delete`; Toaster mounted once in `console_shell_boot`; `/settings` under AppLayout; User menu Settings + Log out; `updateCurrentUser` / `updatePasswordMe` / `deleteCurrentUser` on `console_auth_token`. Part B auth bodies, Part C items edit/delete, Part D `@S_console_admin` remain OUT. Still DRAFT -- no AUTHORIZED.

Phase 6D Part B auth bodies (DRAFT): auth sites `console_signup_form` / `console_recover_form` / `console_reset_form`; shell mounts `/signup` `/recover-password` `/reset-password?token=`; login Forgot + Sign up links; `registerUser` / `recoverPassword` / `resetPassword` on `console_auth_token`. Part C items edit/delete and Part D `@S_console_admin` remain OUT. Still DRAFT -- no AUTHORIZED.

Phase 6D Part C items DataTable edit/delete (DRAFT): design `console_ui_table` / `console_ui_select` / `console_data_table`; workspace `console_item_create` / `console_item_edit` / `console_item_delete` / `console_item_actions`; panel hub rewritten; `updateItem` PUT + `deleteItem` DELETE on `console_auth_token`. Part D `@S_console_admin` remains OUT. Still DRAFT -- no AUTHORIZED.

### Phase 6B living visual inventory

| Surface | Baseline oracle | Treatment path |
|---|---|---|
| favicon | `frontend/public/assets/images/favicon.png` | `spaces/console_tenant/impl/web_console/public/assets/images/favicon.png` |
| logo dark-text | `fastapi-logo.svg` | `.../public/assets/images/fastapi-logo.svg` |
| logo light-text | `fastapi-logo-light.svg` | `.../public/assets/images/fastapi-logo-light.svg` |
| icon | `fastapi-icon.svg` | `.../public/assets/images/fastapi-icon.svg` |
| icon light | `fastapi-icon-light.svg` | `.../public/assets/images/fastapi-icon-light.svg` |
| Logo site | `Common/Logo.tsx` | `impl/web_console/design/console_brand_logo/console_brand_logo.tsx` |
| Appearance | `Common/Appearance.tsx` | `impl/web_console/design/console_appearance_menu/console_appearance_menu.tsx` |
| Footer | `Common/Footer.tsx` | `impl/web_console/design/console_site_footer/console_site_footer.tsx` |
| AuthLayout | `Common/AuthLayout.tsx` | `impl/web_console/design/console_auth_layout/console_auth_layout.tsx` |
| App layout | `_layout.tsx` | `impl/web_console/shell/console_app_layout/console_app_layout.tsx` |
| Sidebar | `Sidebar/AppSidebar.tsx` | `impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx` |
| users/me | `useAuth` user query | `api_client/console_auth_token.readCurrentUser` |
| Admin | `_layout/admin.tsx` | OUT (Part D) |
| Sonner | `main.tsx` toaster | `design/console_ui_sonner` + `console_toast_notify`; mounted in shell boot |
| Settings | `_layout/settings.tsx` + UserSettings/* | `settings/console_settings_page` + profile/password/delete sites |
| Sidebar kit | `components/ui/sidebar.tsx` | `design/console_ui_sidebar/console_ui_sidebar.tsx` (+ sibling `console_ui_*`) |
| User menu | `Sidebar/User.tsx` | `shell/console_user_menu/console_user_menu.tsx` (Settings + Log out) |

### Parity exit checklist (phase 3)

- HTTP status codes match baseline oracles
- `is_superuser` gates
- `owner_id` create and filter on items
- `/users/me*` and `/users/signup`
- login / recovery / reset
- utils health-check and test-email

**Ban:** Cross-Port "parity" claims for ReBAC, license, meter, or agent features without baseline fixtures (those have no baseline oracle).

## 8. Strangler phases

1. Doc accept (this file)
2. Minimal census = baseline mint-set only
3. Baseline vertical slice + Cross-Port parity gate
4. Platform census expand + ReBAC upgrade + `@S_edge_admin` cutover
5. `@S_agent_runtime`
6. `@S_commerce` when external SoR exists
7. `@S_console_tenant` / `@S_console_admin`

## 9. Extensibility seams

Craft seams (not Layer 1 nouns). Keep thin seams at `|R|=1` when the axis is extensible:

- Authn method (`@S_identity`)
- Authz model (`@S_access`)
- Group to userset strategy (`@S_directory` / `@S_access`)
- Meter dimensions (`@S_meter`)
- Entitlement evaluator (`@S_entitlement`)
- Notify channel (`@S_notify`)
- Model provider (`@S_agent_runtime`)
- Tenant isolation mode (`@S_tenant`)
- Secrets provider (`@S_secrets`)
- HTTP trust boundary (`@S_edge_public` `@P_http_edge`: `tenant_surface` | `admin_surface`)

Do not encode technology names in `@S_` / `@P_` ids.

## 10. Next execution gate

Phase 1 (this freeze) is accepted. Phase 2 mints DRAFT baseline census only (no AUTHORIZED). Phase 3 owns sites, ORM adapters, and Cross-Port parity.

Observable baseline parity remains mandatory for oracle rows in section 7; enterprise platform SPACES stay daylit as greenfield until their own oracles exist.

---

## 11. v1.1 Designer intent (Phase 2) -- not Layer 1 table census

Round-5 topology `@S_` ids are unchanged. The following is **human designer placement** into functional planes. Schema / table / ORM are **not** Layer 1 census nouns; they enter owning Domain planes when sites appear (typically persistence ADAPTER sites). Topology does not leave persistence in a void; it leaves **which plane hosts which SoR** to the designer.

### 11.1 Admin HTTP seam inside `@S_edge_public`

Under `@S_edge_public` sole top plane `@P_http_edge`, Phase 2 declares two DDD `[[subplanes]]`:

| Subplane region | Routes (baseline daylight) | Phase 4 fate |
|---|---|---|
| `tenant_surface` | login, me, signup, items, utils, non-superuser paths | stays on `@S_edge_public` |
| `admin_surface` | superuser-gated users admin; password-recovery-html-content | **promote** into `@S_edge_admin` |

Router seam: outer `t_runtime` include-router registry; fail-loud (no speculative default dumping unknown admin traffic into `tenant_surface`). This split is an optional architect seam, not a Layer 1 requirement.

### 11.2 Persistence placement map (lands in functional planes later)

| SPACE | Owns persistence (designer intent) | Must not own |
|---|---|---|
| `@S_identity` | credentials, sessions, recovery tokens | user profile fields, items |
| `@S_directory` | user profile, groups, membership | password hashes, items |
| `@S_access` | RBAC bindings / relation tuples | user/item SoR |
| `@S_notify` | outbound outbox only | user/item SoR |
| `@S_workspace` | items | users/credentials |
| `@S_audit` | authn audit events | product SoR |
| `@S_edge_public` | none (HTTP adapters) | any business table |
| `@S_platform_types` | none (inert types) | any table |
| `@S_conn_*` | ephemeral transport only | SoR tables |

Logical namespace convention when DDL appears: `s_<space_snake>` (physical one-DB-many-schemas is an ops choice).

**Forbidden by designer mandate:** shared ORM mapped classes across Domain SPACES; write joins onto foreign SoR tables; one shared SoR `models.py`.

**Allowed:** SSOT inert types only; foreign aggregates only via `@S_conn_*` envelopes.

**Consistency:** local ACID inside the owning plane's persistence adapter; cross-SPACE = local commit + connector command (no distributed 2PC default).

Baseline User split (daylight): credentials -> `@S_identity` plane adapters; profile -> `@S_directory` plane adapters; HTTP may still look unified in Phase 3.

---

## 12. v1.2 Substrate toolchain and Devex (Branch-root hubs)

### 12.1 Law

- Repo-root toolchain files MUST be `[[root_entry_hubs]]`: `DELEGATE_HUB` or `INERT_META`.
- `DELEGATE_HUB` is a thin trampoline only; 1-way into `impl/<target_plane>/` on the **same** SPACE; no inline control-flow (`ERR_HUB_AST_VIOLATION`).
- Branch-root DELEGATE_HUB `target_plane` is **`@P_substrate` only** (many hub files, one lobby plane).
- Hubs bind to `@P_`, never to a SITE CKA, never to a child SPACE plane.
- Competing roots `frontend/`, `backend/`, `src/` at treatment root are forbidden (`ERR_IMPL_PROTO_LAYOUT_VIOLATION`).
- `@P_substrate` designer intent: build / packaging / CI orchestration only; **zero** product SoR tables. `plane_class = "DOMAIN"` in the closed enum; not a product Domain SPACE.

### 12.2 Hub cardinality

| Layer | Cardinality |
|---|---|
| Branch-root hub files | Many (compose, pyproject, package.json, workflows, locks, docs) |
| DELEGATE_HUB target_plane on Branch | One: `@P_substrate` |
| Substrate internal subplanes | Many: `pkg_python`, `pkg_js`, `compose_runtime`, `ci_gate` |
| Child Domain SPACES | Each owns its own SPACE_PRG downward; not second root-hub sinks |

### 12.3 Hub registry (Branch root)

| Root path | hub_kind | target_plane |
|---|---|---|
| `compose.yml` | DELEGATE_HUB | `@P_substrate` |
| `compose.override.yml` | DELEGATE_HUB | `@P_substrate` |
| `compose.deploy.yml` | DELEGATE_HUB | `@P_substrate` |
| `pyproject.toml` | DELEGATE_HUB | `@P_substrate` |
| `package.json` | DELEGATE_HUB | `@P_substrate` |
| `.github/workflows/*.yml` (each baseline workflow name) | DELEGATE_HUB | `@P_substrate` |
| `.gitignore` | INERT_META | NONE |
| `uv.lock` | INERT_META | NONE |
| `bun.lock` | INERT_META | NONE |
| `deployment-docker-compose.md` | INERT_META | NONE |

### 12.4 Baseline path -> treatment home

| Baseline path | Treatment home |
|---|---|
| compose*.yml | Root thin hub; recipes under `impl/substrate/compose_runtime/` (later) |
| `pyproject.toml` / `uv.lock` / `backend/pyproject.toml` | Root uv hub + `impl/substrate/pkg_python/`; Domain code in `spaces/*/impl/` |
| `backend/Dockerfile` | `impl/substrate/` image emitters packaging child SPACE impl trees |
| `backend/app/...` | Strangle into Domain SPACE impl trees (Phase 3+) |
| `package.json` / bun workspaces | Root hub + `impl/substrate/pkg_js/` |
| `frontend/**` (Vite) | `spaces/console_tenant/impl/web_console/**` when `@S_console_tenant` minted -- **not** repo-root `frontend/` |
| `packages/react-email/**` | Notify packaging ADAPTER or console email templates; no wild unregistered `packages/` |
| `.github/workflows/*` | Root hubs; steps call `impl/substrate/ci_gate/` |

### 12.5 Extensibility seams (substrate)

- Package manager Python (uv behind substrate ADAPTER)
- Package manager JS (bun behind substrate ADAPTER)
- Container orchestration (compose flavors as named realizations; fail-loud, no silent default)
- CI vendor (workflow hub -> substrate ci recipes)
- Frontend bundler (Vite behind `@S_console_tenant` when minted -- not substrate SoR)

### 12.6 Deferred

- Playwright specs beyond login/items/admin (signup / reset / settings)
- push/PR auto Playwright matrix (workflow_dispatch only today)
- Live Let's Encrypt issuance inside GitHub-hosted CI (deploy config parity only)
- AUTHORIZED stamps
- Dual admin/tenant Postgres remains OUT (shared Domain SoR)
- `POST /api/v1/private/users/` remains OUT (baseline private route; items/admin E2E fixtures use admin `POST /api/v1/users/`)

### 12.7 Part A Full Stack deploy daylight (DRAFT)

Closed intent (DRAFT): `edge_static_console` mounts console `dist` via `app.frontend("/")` after `/api/v1` routers; Compose `postgres:18`, Full Stack `FRONTEND_HOST` default `http://localhost:8000`, `CONSOLE_SPA_REQUIRED=1`; smoke proves `:8080` Adminer, `:8090` Traefik, health, and SPA `id="root"`. Still DRAFT -- no AUTHORIZED.

### 12.8 Part B ACME TLS + Playwright login/items (DRAFT)

Closed intent (DRAFT): deploy overlay wires Traefik ACME resolver `le` + https `tls.certresolver=le`; Compose override `playwright` service + `impl/substrate/ci_gate/run_playwright.sh` + `workflow_dispatch` body; hard-acceptance specs under `boundary/impl/playwright/` for login + items (adminApi fixture, not private route); console welcome / Save / Title / Invalid email assertion surfaces aligned. Still DRAFT -- no AUTHORIZED.

### 12.9 Part C `@S_console_admin` /admin Users SPA (DRAFT)

Closed intent (DRAFT): mint `@S_console_admin` with `@P_admin_console` + SSOT `@P_admin_i18n`; dual SPA at `/admin` (`base: "/admin/"`, `ADMIN_SPA_REQUIRED=1`, `edge_static_admin` mounts before tenant `/`); hand client to existing `@S_edge_admin` `/api/v1/users*`; tenant sidebar hard `<a href="/admin">` for superusers; Playwright `admin.spec.ts` (12 cases, adminApi fixture). Shared Domain SoR one Postgres; dual admin DB OUT; Adminer `:8080` is not `/admin`. Still DRAFT -- no AUTHORIZED.

### 12.10 Part E `@S_tenant` isolation seam (DRAFT)

Closed intent (DRAFT): mint Domain `@S_tenant` (`@P_tenant_registry`) with sites `tenant_isolation_mode` / `tenant_org_registry` / `tenant_member_bind`; live isolation token `IMPLICIT_SINGLE` only; `DEFAULT_TENANT_ID = "default"` in-memory org registry (no Alembic / no `tenant_id` column). CONNECTOR_SPACES `@S_conn_tenant_directory` + `@S_conn_edge_admin_tenant` fail-loud empty routing_keys. `@S_access` site `access_tenant_scope` unit-callable only (no edge PEP wire; no new access PORT edges). `@S_secrets` / `@S_entitlement` / `@S_meter` OUT. Dual Postgres OUT. Part D AUTHORIZED freeze later. Still DRAFT -- no AUTHORIZED.

### 12.11 record_006/007 residual knife (DRAFT)

Closed intent (DRAFT): close open debts from experiment records 006/007 -- rebuild TS `.trg` without `../` target_file; span `console_data_table` -> `console_ui_button`; fix `edge_login_route` bridge targets; delete illicit root `ssot_*_shared_types`; retarget `hub_root_serve` to `@P_http_edge`; mint `@S_conn_edge_public_console_admin` / `@S_conn_edge_public_console_tenant` for SPA dist; replace 11 admin ADAPTER `DUMMY.md` with bun:test export asserts. Wrap-edge mass rewrite and alembic census OUT (Part D). Still DRAFT -- no AUTHORIZED.

### 12.12 Part D Structural Trip + census + Envelope + ASGI trampoline (DRAFT)

Closed intent (DRAFT): Boundary Trip fail-closed checkers under `boundary/impl/structural_trip/` + `impl/substrate/ci_gate/run_structural_trip.sh` (wired into `smoke_full_stack.sh`); non-console `.trg` wrap=0 via `rebuild_phase3a_trg.py` stem/dispatch fixes; promote `substrate_alembic_env` / `substrate_phase3e_harness` / `substrate_asgi_factory` sites on `@P_substrate`; CONNECTOR_SPACE `forward_static_dist` + Envelope `status` only (no `dist_rel` key); restore `hub_root_serve.target_plane=@P_substrate` with uvicorn `substrate_asgi_factory:create_app` on host/image/compose. Playwright remains product accept. Zero AUTHORIZED.
