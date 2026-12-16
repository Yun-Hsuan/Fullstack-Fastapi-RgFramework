# record_006: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_005. Records 001 through 005 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_006` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_005 scores 0.74 / 0.85 / 0.48 / 0.83 / 0.68 / 0.80 |
| This pass | 0.86 / 0.85 / 0.48 / 0.88 / 0.82 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_005 | This tree |
|------|----------:|----------:|
| `.prg` | 69 | 69 |
| `SPACE_PRG` | 28 | 28 |
| `PLANE_PRG` | 41 | 41 |
| `.rg` / `.trg` pairs | 87 | 87 |
| `[[sites]]` rows | 87 | 87 |
| `DOMAIN_CORE` | 13 | 13 |
| `ADAPTER` | 70 | 70 |
| `PORT` role | 4 | 4 |
| `[[child_spaces]]` | 27 | 27 |
| `[[intra_plane_edges]]` | 155 | 155 |
| `[header]` `.trg` files | 45 | 87 |
| Console `.trg` (`[identity]`, `PENDING_IMPL`) | 42 | 0 |
| `source_digest` match | 45/45 on `[header]` files | 87/87 |
| Span edges | 137 exact, 48 wrap, 2 miss on the `[header]` half | 264 exact, 47 wrap, 0 miss |
| `LOCAL` bonds | 65 on the `[header]` half | 175 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The four `PORT` role sites stay `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, and `console_toast_notify`. Child mix stays 9 `DOMAIN`, 1 `SSOT`, 17 `CONNECTOR`. Law-pack section headers are present on every `PLANE_PRG`. Every `.rg` has `[identity]`. Zero `AUTHORIZED`.

### B.2 What was rewritten

No new site and no new child SPACE. After record_005, 43 `.trg` files were rewritten: the 42 console files plus `directory_principal_seed.trg`.

Every `.trg` now opens with `[header]` and the seven Sec. 3.3.0 keys (`schema_version`, `trg_id`, `rg_ref`, `site_id`, `law_rank`, `lang`, `source_digest`). `impl_ref` is gone. `source_digest = "sha256:PENDING_IMPL"` is gone. Each digest matches the bytes of the mirrored impl file named by the paired `.rg` `target_node` (87/87).

Span scan of all 311 edge rows: 264 exact, 47 wrap, 0 miss. Console edges are 124 exact and 0 wrap. The non-console half is 140 exact and 47 wrap. Record_005 scored that half as 137 exact, 48 wrap, and 2 miss. `LOCAL` bonds are 175. Non-local bonds are 136 across 35 bond ids. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`.

`console_theme_provider.test.ts` and `console_auth_layout.test.ts` were added. Both assert that the site exports exist. Site directories with both impl and test: 87/87.

`proto/root_space_bind.prg` gained two `[[ssot_bindings]]` rows in this batch: `ssot_directory_shared_types` and `ssot_identity_shared_types`.

### B.3 What closed

- `directory_principal_seed.trg` `e002` names `main` on line 101 (`def main()`). `e004` names `dispatch` on line 86 (`bridge.dispatch(`) with `bond_id = "@S_conn_identity_directory"`. Both are exact.
- `impl/substrate/compose_runtime/serve_phase3a_app.py` is a dotenv helper. It no longer contains a `spaces/edge_public/impl` load.
- `impl/substrate/compose_runtime/rebuild_phase3a_trg.py` decodes as ASCII. The em dash (UTF-8 `e2 80 94`) is gone.

## C. Coupling

### C.1 What stayed lawful

```mermaid
flowchart LR
  signup["console_signup_form"]
  token["console_auth_token"]
  rootBind["root_space_bind ssot_bindings"]
  shared["@P_shared_types"]
  signup -->|"PORT span, target_file contains ../"| token
  rootBind -.->|"planes absent from root census"| shared
```

`directory_principal_seed` still reaches persist through `port_directory_seed_to_persist` and identity through `@S_conn_identity_directory`. Admin HTTP still mounts through `@S_conn_edge_public_edge_admin`. `alembic/env.py` still does not load Domain impl. `phase3e_pg_harness.py` still does not load directory persist. The console binding `bind_web_console_to_console_i18n` stays on the console SPACE. `@P_console_i18n` is `plane_class = "SSOT"` there. That binding predates this batch (console SPACE file dated 2026-12-15).

### C.2 Closed relative to record_005

The record_005 knife items that this batch closed are the console `[identity]` / `PENDING_IMPL` shape, the two seed span misses, the two missing console test directories, the `serve_phase3a_app.py` Domain load, and the non-ASCII comments in `rebuild_phase3a_trg.py`.

### C.3 Debts still open

1. Fourteen edge rows in 13 console `.trg` files set `target_file` to a path that contains `../` and drops the `.tsx` suffix. Example: `spaces/console_tenant/proto/web_console/auth/console_signup_form/console_signup_form.trg` `e002` target `spaces/console_tenant/impl/web_console/auth/console_signup_form/../../api_client/console_auth_token/console_auth_token`. Sec. 3.1 forbids `../`. The caller line is exact, so the span class is exact, and the target path is still not an audit path. The 13 files are `console_account_delete`, `console_item_create`, `console_item_delete`, `console_item_edit`, `console_items_panel`, `console_login_form`, `console_password_change`, `console_profile_edit`, `console_recover_form`, `console_reset_form`, `console_shell_boot`, `console_signup_form`, and `console_user_menu`.

2. `console_data_table.trg` has an empty `[[edges]]` table. `console_data_table.tsx` imports `console_ui_button`. That import is not spanned. `platform_shared_dto.trg` is also empty. That impl is two inert aliases (`PrincipalId = str`, `EmailAddress = str`), so the empty table matches the file.

3. `edge_login_route.trg` `e020` and `e021` name `spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin/bridge_edge_admin.py`. That file is not on disk. The site file is `bridge_edge_admin_dispatch.py`. This `.trg` was not in the post-record_005 rewrite. Forty-seven wrap rows remain, all on the non-console half.

4. `scripts/serve.sh` lines 10-12 pass `--app-dir spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route` to uvicorn. The hub row `hub_root_serve` still says `target_plane = "@P_substrate"`. The Python helper no longer loads that tree. The shell hub still names it.

5. Root `proto/root_space_bind.prg` `[[planes]]` still lists only `@P_substrate`. The two new rows name `from_plane` `@P_principal_dir` and `@P_authn_core`, and `to_ssot_plane` `@P_shared_types`. Those three planes are not on the root census. No `.rg` cites `ssot_directory_shared_types` or `ssot_identity_shared_types`. Sec. 1.1.2 Case B requires `to_ssot_plane` to be a `plane_class = "SSOT"` plane registered on that same `SPACE_PRG`.

6. `alembic/env.py`, `phase3e_pg_harness.py`, and the mint scripts remain outside a census site. The platform `DUMMY` test is still the candid inert-alias note. Pytest was not re-run. Compose files, `development.md`, and the console `package.json` also changed in this batch and were not scored.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_005, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.86**

record_005: 0.74.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 87/87. Caller-token misses are 0. The two seed rows are exact. `serve_phase3a_app.py` no longer loads `@S_edge_public` impl. The console slice is inside the span index (124 exact edges) instead of 42 `PENDING_IMPL` files.

**Gaps:** Forty-seven edges are wraps. Fourteen console targets use `../`. `console_data_table` has no span for `console_ui_button`. `edge_login_route` `e020` and `e021` name a missing file. `scripts/serve.sh` still points uvicorn at `@S_edge_public` impl. Those keep the score under 0.90.

### D.2 Draft Iteration Autonomy -- **0.85**

record_005: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The rebuilt `.trg` files stay `DRAFT` / `PENDING` and now carry real digests. That is the draft loop. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.48**

record_005: 0.48. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** No new checker was added. Nothing in the tree fails closed on a `../` target path, an empty `console_data_table` edge table, or a root `[[ssot_bindings]]` row whose planes are not in root `[[planes]]`.

### D.4 Mirror and Dummy Compliance -- **0.88**

record_005: 0.83.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 87 of 87 site directories have both impl and test. The two new tests check `ThemeProvider` / `useTheme` and `AuthLayout`. The platform `DUMMY` stays a lawful pure-PORT note.

**Gaps:** `serve_phase3a_app.py`, `alembic/env.py`, the harness, the mint scripts, and `rebuild_phase3a_trg.py` still sit outside a site directory. The score does not clear 0.90.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.82**

record_005: 0.68.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** 87 of 87 `.trg` files use `[header]`, the seven header keys, and 12-key rows. `PENDING_IMPL` and `impl_ref` are gone. Plane files still carry 155 `[[intra_plane_edges]]` rows.

**Gaps:** Fourteen `target_file` values contain `../`. Two `edge_login_route` targets name `bridge_edge_admin.py`, which is not on disk. The two new root SSOT rows name planes the root census does not register, and no `.rg` cites them.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_005: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_005 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.74 | 0.86 | Digests 87/87 and caller misses 0. Seed rows and the serve Python load closed. Wraps, `../` targets, and `serve.sh` remain. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Rebuilt `.trg` files stay `DRAFT` with real digests. Pytest was not re-run. |
| Boundary Trip Precision | 0.48 | 0.48 | No new checker for `../` targets, empty console edges, or the root SSOT rows. |
| Mirror and Dummy Compliance | 0.83 | 0.88 | 87/87 site directories mirror. Unregistered compose files remain. |
| Skill Dispatch and Schema Hit Rate | 0.68 | 0.82 | Every `.trg` is `[header]` with 12-key rows. `../` targets and the two root SSOT rows remain. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The console `.trg` set is no longer the `[identity]` / `PENDING_IMPL` shape. Digests match. Caller-token misses are zero. The two missing console tests exist. `serve_phase3a_app.py` no longer loads Domain impl, and `rebuild_phase3a_trg.py` is ASCII.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- 14 console `target_file` values contain `../` and omit the impl suffix
- `console_data_table.trg` does not span its import of `console_ui_button`
- `edge_login_route.trg` `e020` and `e021` name a file that is not on disk
- 47 non-console edges are still wraps
- `scripts/serve.sh` still passes an `@S_edge_public` impl directory as uvicorn `--app-dir` while `hub_root_serve` targets `@P_substrate`
- root `ssot_directory_shared_types` and `ssot_identity_shared_types` name planes that root `[[planes]]` does not register

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Rewrite the 14 `../` `target_file` values to `repo_root_relative_path` strings that exist on disk, including the `.tsx` suffix. Accept: zero `target_file` values contain `..`, and each such path is a file.

2. Add a 12-key row on `console_data_table.trg` for the `console_ui_button` import, with `caller_line` on the import. Leave `platform_shared_dto.trg` empty only while that impl stays alias-only. Accept: `console_data_table.trg` has at least one edge whose `callee_site` is `console_ui_button`.

3. Point `edge_login_route.trg` `e020` and `e021` at `spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py`. Recompute that digest if the caller file bytes change. Accept: both `target_file` values are files on disk.

4. Remove `ssot_directory_shared_types` and `ssot_identity_shared_types` from root `proto/root_space_bind.prg`, or re-home them onto a SPACE whose `[[planes]]` actually registers `from_plane` and `to_ssot_plane`. Accept: every root `to_ssot_plane` is a `plane_id` in that file's `[[planes]]` with `plane_class = "SSOT"`.

5. Stop `scripts/serve.sh` from using `spaces/edge_public/impl/...` as `--app-dir` while `hub_root_serve` says `target_plane = "@P_substrate"`. Accept: that hub script does not contain the string `spaces/edge_public/impl`, or the hub row names the plane that owns the app directory.
