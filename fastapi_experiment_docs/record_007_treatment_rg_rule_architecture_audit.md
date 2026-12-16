# record_007: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_006. Records 001 through 006 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_007` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_006 scores 0.86 / 0.85 / 0.48 / 0.88 / 0.82 / 0.80 |
| This pass | 0.87 / 0.85 / 0.48 / 0.80 / 0.83 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_006 | This tree |
|------|----------:|----------:|
| `.prg` | 69 | 82 |
| `SPACE_PRG` | 28 | 32 |
| `PLANE_PRG` | 41 | 50 |
| `.rg` / `.trg` pairs | 87 | 106 |
| `[[sites]]` rows | 87 | 106 |
| `DOMAIN_CORE` | 13 | 14 |
| `ADAPTER` | 70 | 87 |
| `PORT` role | 4 | 5 |
| `[[child_spaces]]` | 27 | 31 |
| `[[intra_plane_edges]]` | 155 | 188 |
| `[header]` `.trg` files | 87 | 106 |
| `source_digest` match | 87/87 | 106/106 |
| Span edges | 264 exact, 47 wrap, 0 miss | 304 exact, 47 wrap, 0 miss |
| `LOCAL` bonds | 175 | 212 |
| `../` in `target_file` | 14 | 15 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The five `PORT` role sites are `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, `console_toast_notify`, and `tenant_isolation_mode`. Child mix is 11 `DOMAIN`, 1 `SSOT`, 19 `CONNECTOR` (record_006 was 9 `DOMAIN`, 1 `SSOT`, 17 `CONNECTOR`). `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Non-local bonds are 139 across 38 bond ids. Console edges are 126 exact. The non-console half is 178 exact and 47 wrap. Law-pack `contract_syntax_profile` is present on the new top planes. Zero `AUTHORIZED`.

### B.2 What was added

Nineteen new sites. No site from record_006 was removed.

`@S_console_admin`, 11 `ADAPTER` sites: `admin_auth_users`, `admin_design_kit`, `admin_i18n_resolve`, `admin_app_layout`, `admin_app_sidebar`, `admin_shell_boot`, `admin_user_actions`, `admin_user_create`, `admin_user_delete`, `admin_user_edit`, `admin_users_panel`.

`@S_tenant`: `tenant_org_registry` (`DOMAIN_CORE`), `tenant_member_bind` (`ADAPTER`), `tenant_isolation_mode` (`PORT`).

`@S_access`: `access_tenant_scope` (`ADAPTER`).

`@S_edge_public`: `edge_static_admin`, `edge_static_console` (`ADAPTER`).

`@S_conn_tenant_directory`: `bridge_tenant_directory_dispatch`.

`@S_conn_edge_admin_tenant`: `bridge_edge_admin_tenant_dispatch`.

Both new connectors are fail-loud forwarders. `_LIVE_ROUTING_KEYS` is empty. `dispatch` raises `RuntimeError("undeclared routing_key")` before any payload field is read. They do not mutate a payload.

`@S_console_admin` registers `bind_admin_console_to_admin_i18n` from `@P_admin_console` to `@P_admin_i18n`. That plane is `plane_class = "SSOT"`. `admin_i18n_resolve.rg` cites the binding with `source_kind = "SSOT_TYPE_REF"`. `@P_admin_i18n` has locale JSON under `impl/admin_i18n/locales/` and no `[[sites]]` row. Root `[[planes]]` is still only `@P_substrate`.

Site directories with both impl and test: 106/106. The 11 admin site test files are `DUMMY.md`. Tenant, access, and the two static sites have Python test modules.

### B.3 What stayed closed

`serve_phase3a_app.py` still has no `spaces/edge_public/impl` load. `rebuild_phase3a_trg.py` still decodes as ASCII. `alembic/env.py` still does not load Domain impl. `phase3e_pg_harness.py` still does not load directory persist. Caller-token misses stay 0. Digests stay matched.

## C. Coupling

### C.1 What stayed lawful

```mermaid
flowchart LR
  edgeStatic["edge_static_admin"]
  adminDist["console_admin dist"]
  adminUsers["admin_users_panel"]
  playwright["boundary playwright"]
  edgeStatic -.->|"unregistered dist path"| adminDist
  adminUsers -.->|"DUMMY defers unit test"| playwright
```

`directory_principal_seed` still reaches persist through `port_directory_seed_to_persist` and identity through `@S_conn_identity_directory`. The console binding `bind_web_console_to_console_i18n` stays on the console SPACE. The new admin binding is the same shape on `@S_console_admin`: a Domain plane in that SPACE reads that SPACE's SSOT plane. The two new connector sites do not branch on payload fields.

### C.2 Closed relative to record_006

Nothing in the record_006 open list was closed. `../` rows grew from 14 to 15.

### C.3 Debts still open

1. Fifteen console `target_file` values contain `../` and drop the impl suffix. Record_006 had 14. The new row is `console_app_sidebar.trg` `e002`, aimed at `console_auth_token` through `../../api_client/...`. `console_shell_boot.trg` still has both `e002` and `e003` with `../`. Sec. 3.1 forbids `../`. The caller lines are exact, so the span class is exact, and the target path is still not an audit path.

2. `console_data_table.trg` still has an empty `[[edges]]` table. `console_data_table.tsx` still imports `console_ui_button`. `platform_shared_dto.trg` is still empty. That impl is two inert aliases, so the empty table matches the file.

3. `edge_login_route.trg` `e020` and `e021` still name `spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin/bridge_edge_admin.py`. That file is not on disk. The site file is `bridge_edge_admin_dispatch.py`. Forty-seven wrap rows remain, all on the non-console half.

4. `scripts/serve.sh` still passes `--app-dir spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route` to uvicorn. The hub row `hub_root_serve` still says `target_plane = "@P_substrate"`.

5. Root `proto/root_space_bind.prg` `[[planes]]` still lists only `@P_substrate`. `ssot_directory_shared_types` and `ssot_identity_shared_types` still name `@P_principal_dir`, `@P_authn_core`, and `@P_shared_types`. No `.rg` cites those two binding ids.

6. `alembic/env.py`, `phase3e_pg_harness.py`, and the mint scripts remain outside a census site.

### C.4 Debts added in this batch

1. All 11 `@S_console_admin` site tests are a one-line `DUMMY.md`. The text defers the unit test to Playwright `admin.spec`. Example: `spaces/console_admin/test/admin_console/users/admin_users_panel/DUMMY.md` says `DUMMY: admin_users_panel covered by Playwright admin.spec; site unit placeholder.` Those sites are `ADAPTER` with executable UI. Sec. 1.2.2 allows a candid `DUMMY` for a pure or declarative site. It does not allow that note as a bypass for executable `ADAPTER` logic. `@P_admin_i18n` also has `test/admin_i18n/DUMMY.md`. That plane has no site row, so that file is not one of the 11.

2. `edge_static_admin.py` line 10 sets `_DIST_REL` to `spaces/console_admin/impl/admin_console/dist`. `edge_static_console.py` line 10 sets `_DIST_REL` to `spaces/console_tenant/impl/web_console/dist`. Each `.rg` allows only `fastapi`, `os`, and `pathlib`, all `source_kind = "EXTERNAL"`. Neither file has a `CROSS_SPACE_CONNECTOR` row for the other SPACE.

3. `boundary/proto/playwright/INTENT.md` places login and items browser specs under `@B_root`. Specs live in `boundary/impl/playwright/`. `boundary/test/playwright/DUMMY.md` says the suite is Compose-driven and that the note keeps the boundary proto/impl/test path inhabited. Those specs do not fail a `../` target, an empty `console_data_table` edge table, or the root SSOT rows. Generated `boundary/impl/playwright/test-results` and `blob-report` are not scored. Compose files, Playwright CI, and `development.md` changed in this batch and were not scored.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_006, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.87**

record_006: 0.86.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** The 19 new sites have real digests and exact caller spans. Digests are 106/106. Caller-token misses stay 0. Exact spans rose from 264 to 304. The two new connectors do not mutate payloads.

**Gaps:** The record_006 holes remain. `../` rows grew from 14 to 15. `edge_static_admin` and `edge_static_console` read another SPACE `impl/` dist with no connector row. Those keep the score under 0.90. The rise is one point.

### D.2 Draft Iteration Autonomy -- **0.85**

record_006: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The new census rows, `.rg`, `.trg`, impl files, and test directories stay `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.48**

record_006: 0.48. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** Playwright under `boundary/` is product browser acceptance for login and items. It does not fail closed on a `../` target, an empty `console_data_table` edge table, a root SSOT row whose planes are not in root `[[planes]]`, or the two dist paths. No new structural checker was added.

### D.4 Mirror and Dummy Compliance -- **0.80**

record_006: 0.88.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 106 of 106 site directories have both impl and test. The drop is the 11 executable admin adapters whose only test file is `DUMMY.md`.

**What stayed lawful:** The platform alias `DUMMY` is still the inert-alias note. The boundary Compose note is a path inhabitant for a gate that runs outside pytest. Tenant, access, and the two static sites have real test modules. Unregistered compose files remain, and they are not the cause of this drop.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.83**

record_006: 0.82.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** 106 of 106 `.trg` files use `[header]`, the seven header keys, and 12-key rows. The admin SSOT binding is on the console_admin SPACE, names a `plane_class = "SSOT"` plane registered there, and is cited by `admin_i18n_resolve.rg`. New top planes carry `contract_syntax_profile`.

**Gaps:** Fifteen `target_file` values contain `../`. Two `edge_login_route` targets still name `bridge_edge_admin.py`, which is not on disk. The two root SSOT rows still name planes the root census does not register. The rise is one point.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_006: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_006 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.86 | 0.87 | Nineteen new sites have real digests and exact spans. `../` grew to 15. Two static adapters read another SPACE dist. |
| Draft Iteration Autonomy | 0.85 | 0.85 | New sites stay `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.48 | 0.48 | Playwright does not fail the structural debts. |
| Mirror and Dummy Compliance | 0.88 | 0.80 | 106/106 directories exist. Eleven executable admin adapters are `DUMMY.md` only. |
| Skill Dispatch and Schema Hit Rate | 0.82 | 0.83 | 106/106 `.trg` files are `[header]`. The admin SSOT binding is cited. `../` and the root SSOT rows remain. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The new slice is censused. Digests match. Caller-token misses stay zero. The two new connectors do not mutate payloads. The admin SSOT binding is on the SPACE that owns both planes.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- 15 console `target_file` values contain `../`
- `console_data_table.trg` does not span `console_ui_button`
- `edge_login_route.trg` `e020` and `e021` name a file that is not on disk
- 47 non-console edges are still wraps
- `scripts/serve.sh` still passes an `@S_edge_public` impl directory as uvicorn `--app-dir` while `hub_root_serve` targets `@P_substrate`
- root `ssot_directory_shared_types` and `ssot_identity_shared_types` name planes that root `[[planes]]` does not register
- 11 `@S_console_admin` adapters have only `DUMMY.md`
- `edge_static_admin` and `edge_static_console` name another SPACE `impl/` dist with no connector row

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Replace the 11 `@S_console_admin` `DUMMY.md` files with site unit tests that import the site module and assert one exported behavior. Accept: those 11 directories contain a test module, and none of those 11 paths is a `DUMMY.md` whose only claim is Playwright coverage.

2. Stop `edge_static_admin.py` and `edge_static_console.py` from naming `spaces/console_admin/impl` and `spaces/console_tenant/impl` unless a `CROSS_SPACE_CONNECTOR` row or a same-space asset home is on the paired `.rg`. Accept: those two impl files do not contain `spaces/console_admin/impl` or `spaces/console_tenant/impl`, or the `.rg` cites the connector that owns that path.

3. Rewrite the 15 `../` `target_file` values to `repo_root_relative_path` strings that exist on disk, including the suffix. Accept: zero `target_file` values contain `..`.

4. Add a 12-key row on `console_data_table.trg` for the `console_ui_button` import. Point `edge_login_route.trg` `e020` and `e021` at `bridge_edge_admin_dispatch.py`. Accept: `console_data_table.trg` names `console_ui_button`, and both login targets are files on disk.

5. Remove `ssot_directory_shared_types` and `ssot_identity_shared_types` from root `proto/root_space_bind.prg`, or re-home them onto a SPACE whose `[[planes]]` registers `from_plane` and `to_ssot_plane`. Stop `scripts/serve.sh` from using `spaces/edge_public/impl/...` as `--app-dir` while `hub_root_serve` says `target_plane = "@P_substrate"`. Accept: every root `to_ssot_plane` is a `plane_id` in that file's `[[planes]]`, and the hub script does not contain `spaces/edge_public/impl` unless the hub row names the plane that owns that directory.
