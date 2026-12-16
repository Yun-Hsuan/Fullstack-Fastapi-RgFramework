# record_005: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_004. Records 001 through 004 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_005` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_004 scores 0.76 / 0.85 / 0.48 / 0.82 / 0.74 / 0.80 |
| This pass | 0.74 / 0.85 / 0.48 / 0.83 / 0.68 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_004 | This tree |
|------|----------:|----------:|
| `.prg` | 69 | 69 |
| `SPACE_PRG` | 28 | 28 |
| `PLANE_PRG` | 41 | 41 |
| `.rg` / `.trg` pairs | 68 | 87 |
| `[[sites]]` rows | 68 | 87 |
| `DOMAIN_CORE` | 13 | 13 |
| `ADAPTER` | 52 | 70 |
| `PORT` role | 3 | 4 |
| `[[child_spaces]]` | 27 | 27 |
| `[[intra_plane_edges]]` | 64 | 155 |
| `[header]` `.trg` files | 45 | 45 |
| Console `.trg` (`[identity]`, `PENDING_IMPL`) | 23 | 42 |
| `source_digest` match on `[header]` files | 45/45 | 45/45 |
| Span edges on `[header]` files | 137 exact, 48 wrap, 2 miss | 137 exact, 48 wrap, 2 miss |
| `LOCAL` bonds on `[header]` files | 65 | 65 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The four `PORT` role sites are `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, and `console_toast_notify`. Child mix stays 9 `DOMAIN`, 1 `SSOT`, 17 `CONNECTOR`. Law-pack section headers are present on every `PLANE_PRG`. Every `.rg` carries the Universal Core tables. Zero `AUTHORIZED`.

### B.2 What was added

`@S_console_tenant` grew from 23 sites to 42. The nineteen new stems are:

- `console_signup_form`, `console_recover_form`, `console_reset_form`
- `console_settings_page`, `console_profile_edit`, `console_password_change`, `console_account_delete`
- `console_item_create`, `console_item_edit`, `console_item_delete`, `console_item_actions`
- `console_data_table`, `console_ui_table`, `console_ui_select`, `console_ui_dialog`, `console_ui_tabs`, `console_ui_label`, `console_ui_sonner`
- `console_toast_notify` (`role = "PORT"`)

No new child SPACE was registered. `[[intra_plane_edges]]` grew from 64 rows to 155 rows. The non-console `.trg` set did not change size.

### B.3 `.trg` shape split

45 `.trg` files still use `[header]` with real `sha256:` digests. Those digests match the `target_node` bytes 45/45. Their span scan is unchanged: 137 exact, 48 wrap, 2 miss.

42 console `.trg` files still do not. Each opens with `[identity]`, `schema_type = "TRG"`, an `impl_ref` key, and `source_digest = "sha256:PENDING_IMPL"`. Each file then has one empty `[[edges]]` table, so `caller_file` is absent. Example: `spaces/console_tenant/proto/web_console/auth/console_signup_form/console_signup_form.trg`. Sec. 3.3.0 requires `[header]` and the twelve edge keys on every row. `impl_ref` is not a header key. `PENDING_IMPL` is the bootstrap digest, not a handoff digest.

## C. Coupling

### C.1 What stayed lawful

```mermaid
flowchart LR
  seed["directory_principal_seed"]
  persist["directory_principal_persist"]
  serve["serve_phase3a_app"]
  edgeTenant["edge_public tenant_surface"]
  seed -->|"PORT port_directory_seed_to_persist"| persist
  serve -.->|"unregistered Domain load"| edgeTenant
```

`directory_principal_seed` still loads persist under `port_directory_seed_to_persist` and identity through `@S_conn_identity_directory`. Admin HTTP still mounts through `@S_conn_edge_public_edge_admin`. `alembic/env.py` still does not load Domain impl. `phase3e_pg_harness.py` still loads the public-edge connectors, not directory persist.

### C.2 Closed relative to record_004

Nothing in the record_004 open list was closed. The new batch added console sites. It did not rebuild the console `.trg` shape, did not add the two missing test directories, did not retarget the seed spans, and did not remove the unregistered `serve_phase3a_app.py` load.

### C.3 Debts still open

1. All 42 console `.trg` files use `[identity]`, `impl_ref`, and `PENDING_IMPL`, and each emits one empty edge row. Console imports are not spanned. Nineteen of those files are new in this pass. The other twenty-three were already open in record_004.

2. Two sites still have impl and no `test/` directory:

- `spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx`
- `spaces/console_tenant/impl/web_console/design/console_auth_layout/console_auth_layout.tsx`

The other 85 site directories have both impl and test.

3. The two span misses on `directory_principal_seed.trg` are unchanged. `e002` names `main` on a line whose text is `)`. `e004` names `dispatch` on line 82 (`principal_id = created.id`). The connector `dispatch` calls are at lines 66 and 86. Forty-eight other `[header]` edges remain wraps.

4. `impl/substrate/compose_runtime/serve_phase3a_app.py` line 42 still loads `spaces/edge_public/impl/http_edge/tenant_surface/`. The file says it is not a site. `impl/substrate/compose_runtime/rebuild_phase3a_trg.py` still contains an em dash (UTF-8 `e2 80 94`) in comments at lines 166 and 302. Token: `ERR_NON_ENGLISH_LEXEME_DETECTED`. `alembic/env.py` and `phase3e_pg_harness.py` remain outside a census site.

5. `platform_shared_dto` still has a candid `DUMMY` test for inert aliases. That is the lawful pure-PORT case. Pytest was not re-run. The record_003 negative string tests were not re-executed. They do not read an empty console edge row or `serve_phase3a_app.py`.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_004, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.74**

record_004: 0.76.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** The `[header]` half is unchanged. Digests stay 45/45. The seed span misses are the same two rows. The drop is the console slice growing from 23 files to 42 files whose digests are `PENDING_IMPL` and whose only edge row has no `caller_file`. Those impl files are outside the span index. `serve_phase3a_app.py` is still an unregistered load of `@S_edge_public` impl.

**What would raise the score:** Rebuild all 42 console `.trg` files with real digests and 12-key rows whose `caller_line` is the call. Point seed `e002` and `e004` at the lines that contain `main` and `dispatch`. Stop `serve_phase3a_app.py` from loading `spaces/edge_public/impl`.

### D.2 Draft Iteration Autonomy -- **0.85**

record_004: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The 19 new console sites have a census row, a paired `.rg`, a paired `.trg`, and an impl file, and they stay `DRAFT` / `PENDING`. That is the draft loop. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it. The new `.trg` files are still the bootstrap `PENDING_IMPL` value.

### D.3 Boundary Trip Precision -- **0.48**

record_004: 0.48. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** No new checker was added. The record_003 negative string tests do not fail an empty console edge row or `serve_phase3a_app.py`. `importlib` file loads still run.

### D.4 Mirror and Dummy Compliance -- **0.83**

record_004: 0.82.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 85 of 87 site directories have both impl and test. The 19 new console sites are in that 85. The platform `DUMMY` stays a lawful pure-PORT note.

**Gaps:** `console_theme_provider` and `console_auth_layout` still lack `test/`. `serve_phase3a_app.py`, `alembic/env.py`, the harness, and `rebuild_phase3a_trg.py` still sit outside a site directory. The rise is one point.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.68**

record_004: 0.74.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** Plane files now carry 155 `[[intra_plane_edges]]` rows, and the 45 non-console `.trg` files still use real `bond_id` values. The drop is the trg-shape ratio. 42 of 87 `.trg` files use `[identity]` instead of `[header]`, keep `impl_ref` and `PENDING_IMPL`, and emit an empty edge row. Record_004 was 23 of 68. That is not Sec. 3.3.0.

**What would raise the score:** Rewrite those 42 files onto `[header]` with the seven keys, a real digest, and 12-key rows. Do not add `impl_ref`. Do not leave `[[edges]]` as an empty table.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_004: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_004 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.76 | 0.74 | `[header]` digests and seed misses unchanged. Console `PENDING_IMPL` files grew from 23 to 42. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Nineteen new sites stay `DRAFT`. Pytest was not re-run, so the score stays at the record_001 anchor. |
| Boundary Trip Precision | 0.48 | 0.48 | No new checker. Empty console edges and `serve_phase3a_app.py` still run. |
| Mirror and Dummy Compliance | 0.82 | 0.83 | 85/87 site directories mirror. The same two console sites lack `test/`. |
| Skill Dispatch and Schema Hit Rate | 0.74 | 0.68 | PORT rows grew to 155. 42 of 87 `.trg` files are still the `[identity]` shape. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The non-console tree is the record_004 tree: seed stays in `@S_directory`, admin HTTP stays behind `@S_conn_edge_public_edge_admin`, and the 45 `[header]` digests still match. The new batch is nineteen more console sites on the same broken `.trg` shape.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- 42 console `.trg` files use `[identity]`, `PENDING_IMPL`, and an empty `[[edges]]` table
- `console_theme_provider` and `console_auth_layout` have no test directory
- `directory_principal_seed.trg` `e002` and `e004` miss the callee token
- `serve_phase3a_app.py` loads `@S_edge_public` impl and is not a site
- `rebuild_phase3a_trg.py` has a non-ASCII em dash in two comments

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Rewrite all 42 console `.trg` files onto `[header]` with `schema_version`, `trg_id`, `rg_ref`, `site_id`, `law_rank`, `lang`, and a real `sha256:` digest of the impl file. Drop `impl_ref`. Replace the empty `[[edges]]` table with a 12-key row for each cross-site import, `caller_file` set, and `caller_line` on the call. Accept: zero `PENDING_IMPL` digests, and every console `.trg` parses with a `[header]` table.

2. Add `test/` directories for `console_theme_provider` and `console_auth_layout` with a real test or a candid `DUMMY` note if the site is declarative only. Accept: 87/87 site directories have both impl and test.

3. Retarget `directory_principal_seed.trg` `e002` onto the `main` line and `e004` onto line 66 or 86, where `dispatch` is called. Recompute that digest. Accept: those two rows are exact or wrap.

4. Stop `serve_phase3a_app.py` from loading `spaces/edge_public/impl`, or census it before the load. Replace the em dashes in `rebuild_phase3a_trg.py` with ASCII hyphens. Accept: that serve file contains no `spaces/edge_public/impl` string, and the rebuild script decodes as ASCII.
