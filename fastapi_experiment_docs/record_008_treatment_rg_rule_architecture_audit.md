# record_008: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_007. Records 001 through 007 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_008` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_007 scores 0.87 / 0.85 / 0.48 / 0.80 / 0.83 / 0.80 |
| This pass | 0.92 / 0.85 / 0.48 / 0.90 / 0.90 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_007 | This tree |
|------|----------:|----------:|
| `.prg` | 82 | 86 |
| `SPACE_PRG` | 32 | 34 |
| `PLANE_PRG` | 50 | 52 |
| `.rg` / `.trg` pairs | 106 | 108 |
| `[[sites]]` rows | 106 | 108 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 87 | 89 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 31 | 33 |
| `[[intra_plane_edges]]` | 188 | 188 |
| `[header]` `.trg` files | 106 | 108 |
| `source_digest` match | 106/106 | 108/108 |
| Span edges | 304 exact, 47 wrap, 0 miss | 385 exact, 47 wrap, 0 miss |
| `LOCAL` bonds | 212 | 214 |
| `../` in `target_file` | 15 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The five `PORT` role sites stay `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, `console_toast_notify`, and `tenant_isolation_mode`. Child mix is 11 `DOMAIN`, 1 `SSOT`, 21 `CONNECTOR` (record_007 was 11 `DOMAIN`, 1 `SSOT`, 19 `CONNECTOR`). `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Non-local bonds are 218. Every `bond_id` is `LOCAL` (214 rows), a census `[[intra_plane_edges]]` `edge_id` (102 rows), or a connector / space id (116 rows). Zero unknown bond ids. Console edges are 204 exact. The non-console half is 181 exact and 47 wrap. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`.

### B.2 What was added

Two new connector sites. No site from record_007 was removed.

- `@S_conn_edge_public_console_admin`: `bridge_edge_public_console_admin_dispatch`
- `@S_conn_edge_public_console_tenant`: `bridge_edge_public_console_tenant_dispatch`

Ninety-two `.trg` files were rewritten after record_007. `console_data_table.trg` now has three rows: `e001` callee `console_ui_button` with bond `port_console_data_table_to_ui_button`, `e002` callee `console_ui_select`, and `e003` callee `console_ui_table`. Each `target_file` is a repo-root path that exists, including the `.tsx` suffix.

`edge_login_route.trg` `e020` and `e021` now name `spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py`. That file is on disk.

Root `proto/root_space_bind.prg` no longer contains `[[ssot_bindings]]`. `ssot_directory_shared_types` and `ssot_identity_shared_types` are gone.

The 11 `@S_console_admin` `DUMMY.md` site tests are gone. Each of those directories now has a `.test.ts` that asserts the export is a function. Example: `spaces/console_admin/test/admin_console/users/admin_users_panel/admin_users_panel.test.ts` imports `AdminUsersPanel` and expects `typeof` to be `"function"`.

### B.3 Static dist path

`edge_static_admin.py` and `edge_static_console.py` no longer contain `spaces/console_admin/impl` or `spaces/console_tenant/impl`. Each loads a connector with `importlib.util.spec_from_file_location`. The paired `.rg` rows use `source_kind = "CROSS_SPACE_CONNECTOR"`. `edge_static_admin.rg` cites `bond_id = "@S_conn_edge_public_console_admin"`. `edge_static_console.rg` cites `bond_id = "@S_conn_edge_public_console_tenant"`.

`bridge_edge_public_console_admin_dispatch.py` returns `{"status": "ok", "dist_rel": "spaces/console_admin/impl/admin_console/dist"}` when `routing_key` is `static_dist_rel`. The tenant twin returns `spaces/console_tenant/impl/web_console/dist` the same way. `status` is in the closed envelope vocab of Sec. 1.1.2e. `dist_rel` is not. That vocab is `trace_id`, `auth_token`, `retry_count`, `routing_key`, `status`, `deadline`, `idempotency_key`.

## C. Coupling

### C.1 What the new edge does

```mermaid
flowchart LR
  staticAdmin["edge_static_admin"]
  connAdmin["bridge_edge_public_console_admin_dispatch"]
  adminDist["console_admin dist"]
  staticAdmin -->|"CROSS_SPACE_CONNECTOR"| connAdmin
  connAdmin -.->|"return key dist_rel"| adminDist
```

The static adapter no longer hardcodes the other SPACE dist directory. It asks the connector. The connector owns the path string and returns it under `dist_rel`. The tenant static adapter uses the same shape with `@S_conn_edge_public_console_tenant`.

`directory_principal_seed` still reaches persist through `port_directory_seed_to_persist`. Admin HTTP still mounts through `@S_conn_edge_public_edge_admin`. The console and admin SSOT bindings stay on their own SPACES.

### C.2 Closed relative to record_007

- Fifteen `target_file` values that contained `../`. The scan is now 0.
- The empty `console_data_table` edge table. The import of `console_ui_button` is spanned, and so are `console_ui_select` and `console_ui_table`.
- `edge_login_route.trg` `e020` and `e021` naming a missing `bridge_edge_admin.py`.
- Eleven executable admin adapters whose only test file was `DUMMY.md`.
- Root `ssot_directory_shared_types` and `ssot_identity_shared_types`.
- The two static adapters embedding another SPACE `impl/` dist path. That string now sits in the connector return value.

### C.3 Debts still open

1. Forty-seven wrap rows remain, all on the non-console half. Caller-token misses stay 0.

2. `edge_static_admin.trg` `e003` names `spaces/conn_edge_public_console_admin/impl/transport/bridge_console_admin_dispatch/bridge_console_admin_dispatch.py`. That path is not a file. The impl loads `bridge_edge_public_console_admin_dispatch.py`. `edge_static_console.trg` `e003` names `bridge_console_tenant_dispatch.py`. The file on disk is `bridge_edge_public_console_tenant_dispatch.py`. The caller line for `dispatch` is exact. The target path is not an audit path.

3. Both new connectors write `dist_rel` on the return dict. That key is outside the Sec. 1.1.2e envelope vocab. The value is still another SPACE `impl/` dist path. It is now owned by the connector rather than by the edge adapter.

4. `scripts/serve.sh` still passes `--app-dir spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route` to uvicorn. `hub_root_serve` now says `target_plane = "@P_http_edge"`. Root `[[planes]]` still lists only `@P_substrate`. `@P_http_edge` is not on that census. The old mismatch was `target_plane = "@P_substrate"` while the script named edge impl. The plane name now matches the script directory, and the plane is still not registered on the SPACE that owns the hub row.

5. `alembic/env.py`, `phase3e_pg_harness.py`, and the mint scripts remain outside a census site. `serve_phase3a_app.py` still does not load Domain impl. `rebuild_phase3a_trg.py` still decodes as ASCII. `platform_shared_dto` is still the inert-alias `DUMMY` note in `test_platform_shared_dto.py`. `boundary/test/playwright/DUMMY.md` stays the Compose-driven note. `spaces/console_admin/test/admin_i18n/DUMMY.md` stays. `@P_admin_i18n` still has no `[[sites]]` row, so that note is not one of the site dummies. Pytest was not re-run. `development.md`, `docs/refactoring/refactoring_plan_v1.md`, and generated Playwright `test-results` / `blob-report` were not scored.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_007, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.92**

record_007: 0.87.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 108/108. Caller-token misses are 0. Exact spans rose from 304 to 385. The `../` targets, the data-table hole, the login targets, and the direct dist paths are closed. The static adapters declare `CROSS_SPACE_CONNECTOR`.

**Gaps:** Forty-seven edges are wraps. Two static `e003` targets name a missing file. Both connectors return `dist_rel`. Those keep the score under 0.95.

### D.2 Draft Iteration Autonomy -- **0.85**

record_007: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The rewritten `.trg` files, the two new connector sites, and the eleven new admin tests stay `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.48**

record_007: 0.48. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** No new checker fails a wrong `target_file` stem, a `dist_rel` return key, or a hub `target_plane` that is absent from root `[[planes]]`. Playwright under `boundary/` is still product browser acceptance.

### D.4 Mirror and Dummy Compliance -- **0.90**

record_007: 0.80.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 108 of 108 site directories have both impl and test. The 11 admin adapters now have export tests instead of `DUMMY.md`.

**What stayed lawful:** The platform alias note is still the inert-alias case. The boundary Compose note still inhabits `boundary/test/playwright/`. `@P_admin_i18n` still has a plane-level `DUMMY.md` and no site row.

**Gaps:** `serve_phase3a_app.py`, `alembic/env.py`, the harness, and the mint scripts still sit outside a site directory. The score does not clear 0.95.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.90**

record_007: 0.83.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** 108 of 108 `.trg` files use `[header]` and 12-key rows. `../` is gone. Every `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The root SSOT rows that named planes outside root `[[planes]]` are gone.

**Gaps:** Two `target_file` values name connector files that are not on disk. `hub_root_serve` names `@P_http_edge`, and root `[[planes]]` does not register that id.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_007: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_007 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.87 | 0.92 | `../` targets, the data-table hole, the login targets, and the direct dist paths closed. Wraps, two bad `e003` paths, and `dist_rel` remain. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Rebuild stays `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.48 | 0.48 | No checker for the remaining structural debts. |
| Mirror and Dummy Compliance | 0.80 | 0.90 | 108/108 directories exist. Eleven admin `DUMMY.md` files became export tests. |
| Skill Dispatch and Schema Hit Rate | 0.83 | 0.90 | Every `.trg` is `[header]`. `../` is gone. Every bond classifies. Two target paths and the hub plane id remain. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The console span index no longer uses `../`. Digests match. The data-table imports and the login connector targets resolve to files. The admin adapters have site tests. The static dist path is behind a `CROSS_SPACE_CONNECTOR` row. The two root SSOT rows that named foreign planes are gone.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- 47 non-console edges are still wraps
- `edge_static_admin.trg` `e003` and `edge_static_console.trg` `e003` name connector files that are not on disk
- both new connectors return `dist_rel`, which is outside the closed envelope vocab
- `hub_root_serve` names `@P_http_edge` while root `[[planes]]` lists only `@P_substrate`, and `scripts/serve.sh` still passes that edge impl directory as `--app-dir`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Point `edge_static_admin.trg` `e003` at `spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py`. Point `edge_static_console.trg` `e003` at `spaces/conn_edge_public_console_tenant/impl/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.py`. Accept: both `target_file` values are files on disk.

2. Stop both connector `dispatch` functions from writing `dist_rel` unless Tier 0 registers that envelope key. Accept: the return dict keys are a subset of the Sec. 1.1.2e vocab.

3. Retarget the 47 wrap rows so `callee_symbol` sits on `caller_line`. Accept: the non-console wrap count is 0, or each remaining wrap is named in the next record.

4. Register `@P_http_edge` on the SPACE that owns `hub_root_serve`, or set that hub back to `@P_substrate` only when `scripts/serve.sh` no longer contains `spaces/edge_public/impl`. Accept: `target_plane` on `hub_root_serve` is a `plane_id` in that same `SPACE_PRG` `[[planes]]` table.
