# record_004: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_003. Records 001, 002, and 003 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_004` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_003 scores 0.71 / 0.84 / 0.48 / 0.76 / 0.80 / 0.80 |
| This pass | 0.76 / 0.85 / 0.48 / 0.82 / 0.74 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_003 | This tree |
|------|----------:|----------:|
| `.prg` | 48 | 69 |
| `SPACE_PRG` | 21 | 28 |
| `PLANE_PRG` | 27 | 41 |
| `.rg` / `.trg` pairs | 34 | 68 |
| `[[sites]]` rows | 34 | 68 |
| `DOMAIN_CORE` | 13 | 13 |
| `ADAPTER` | 21 | 52 |
| `PORT` role | 0 | 3 |
| `[[child_spaces]]` | 20 | 27 |
| `DOMAIN` children | 8 | 9 |
| `SSOT` children | 1 | 1 |
| `CONNECTOR` children | 11 | 17 |
| `[[intra_plane_edges]]` | 10 | 64 |
| `[[ssot_bindings]]` | 0 | 0 |
| `[[cross_plane_connectors]]` | 0 | 0 |
| Well-formed `.trg` (`[header]`) | 34 | 45 |
| Console `.trg` (`[identity]`, `PENDING_IMPL`) | 0 | 23 |
| `source_digest` match on `[header]` files | 34/34 | 45/45 |
| Span edges on `[header]` files | 90: 61 exact, 23 wrap, 6 miss | 187: 137 exact, 48 wrap, 2 miss |
| `LOCAL` bonds | (majority; mixed) | 65 |
| Non-local bonds | (connector and PORT ids) | 122 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The three `PORT` role sites are `platform_shared_dto`, `console_style_merge`, and `console_i18n_resolve`. Law-pack section headers are present on every `PLANE_PRG`. All `.rg` files carry the Universal Core tables. Zero `AUTHORIZED`.

### B.2 What was added

Root census grew by seven children: `@S_edge_admin` (`DOMAIN`), `@S_conn_edge_admin_identity`, `@S_conn_edge_admin_directory`, `@S_conn_edge_admin_access`, `@S_conn_edge_admin_notify`, `@S_conn_edge_admin_workspace`, and `@S_conn_edge_public_edge_admin`.

The six domain-to-domain connectors that were `.gitkeep` worlds in record_003 now each have one dispatch site: `conn_identity_directory`, `conn_identity_notify`, `conn_identity_access`, `conn_identity_audit`, `conn_directory_access`, `conn_workspace_access`. `platform_types` has `platform_shared_dto`.

`@S_console_tenant` grew from 3 sites to 23, under `web_console` regions `shell`, `auth`, `design`, `api_client`, and `workspace`.

New directory site: `directory_principal_seed`.

### B.3 `.trg` shape split

45 `.trg` files use `[header]` with the seven required keys and real `sha256:` digests. Those digests match the `target_node` bytes 45/45.

23 console `.trg` files do not. Each opens with `[identity]`, `schema_type = "TRG"`, an `impl_ref` key, `source_digest = "sha256:PENDING_IMPL"`, and `[[edges]]` empty. Example: `spaces/console_tenant/proto/web_console/shell/console_shell_boot/console_shell_boot.trg`. Sec. 3.3.0 requires `[header]`. `impl_ref` is not one of the seven header keys. `PENDING_IMPL` is the bootstrap digest, not a handoff digest.

## C. Coupling

### C.1 Seed and admin mount

```mermaid
flowchart LR
  seed["directory_principal_seed"]
  persist["directory_principal_persist"]
  connIdDir["@S_conn_identity_directory"]
  edgeLogin["edge_login_route"]
  connAdmin["@S_conn_edge_public_edge_admin"]
  seed -->|"PORT port_directory_seed_to_persist"| persist
  seed -->|"CROSS_SPACE_CONNECTOR"| connIdDir
  edgeLogin -->|"CROSS_SPACE_CONNECTOR"| connAdmin
```

`spaces/directory/impl/principal_dir/directory_principal_seed/directory_principal_seed.py` loads `directory_principal_persist` and `@S_conn_identity_directory`. `create_profile` runs in the directory space. The paired `.rg` rows are `source_kind = "SAME_PLANE_PORT"`, `bond_id = "port_directory_seed_to_persist"`, and `source_kind = "CROSS_SPACE_CONNECTOR"`, `bond_id = "@S_conn_identity_directory"`. Credential hash and register go through `routing_key` on that connector.

`edge_login_route.rg` mounts admin routers with `bond_id = "@S_conn_edge_public_edge_admin"`. Admin HTTP sites `edge_recover_html` and `edge_users_admin` live under `@S_edge_admin`, not under `@S_edge_public`.

### C.2 Closed relative to record_003

1. `impl/substrate/compose_runtime/substrate_seed_superuser/` is absent. The Branch-root seed that loaded three Domain modules and labeled them `EXTERNAL` is gone.

2. `impl/substrate/compose_runtime/alembic/env.py` no longer loads Domain impl. Its module text says revisions only. `target_metadata` is an empty `MetaData()`.

3. `impl/substrate/compose_runtime/phase3e_pg_harness.py` loads `@S_conn_edge_public_directory`, `@S_conn_edge_public_identity`, and `@S_conn_edge_public_workspace`. It does not load `directory_principal_persist`.

4. The record_003 split of `port_edge_login_to_recover_html` and `port_edge_login_to_users_admin` across the tenant child `.prg` and the admin child `.prg` is gone. Those two edge ids are absent. Admin composition is the connector above.

5. `platform_shared_dto` keeps a candid `DUMMY` test: the note says `PrincipalId` and `EmailAddress` are inert aliases with no runtime behavior. That is the lawful pure-PORT case. It is not an executable-adapter bypass.

### C.3 Debts still open

1. The 23 console `.trg` files are not the Sec. 3.3.0 header. Digests are `PENDING_IMPL`. Empty `[[edges]]` means console imports are not spanned. Two of those sites have impl and no `test/` directory:

- `spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx` exists. `test/web_console/design/console_theme_provider/` does not.
- `spaces/console_tenant/impl/web_console/design/console_auth_layout/console_auth_layout.tsx` exists. `test/web_console/design/console_auth_layout/` does not.

The other 66 site directories have both impl and test.

2. Two span misses, both on `directory_principal_seed.trg`. `e002` names `main` on a line whose text is `)`. `e004` names `dispatch` on line 82, whose text is `principal_id = created.id`. The connector `dispatch` calls in `directory_principal_seed.py` are at lines 66 and 86. Forty-eight other edges on the `[header]` files are wraps: the callee token sits one or two lines off `caller_line`.

3. `impl/substrate/compose_runtime/serve_phase3a_app.py` says it is not a site and loads `spaces/edge_public/impl/http_edge/tenant_surface/`. That is a Branch-root file loading a Domain SPACE impl path with no census row. `alembic/env.py` and `phase3e_pg_harness.py` remain outside a census site. `impl/substrate/compose_runtime/rebuild_phase3a_trg.py` contains an em dash (UTF-8 `e2 80 94`) in a comment. Sec. 1.2.4: an impl comment must be ASCII. Token: `ERR_NON_ENGLISH_LEXEME_DETECTED`.

4. Pytest was not re-run. The record_003 negative checks (`test_edge_no_directory_entanglement.py`, `test_migrate_no_domain_sor.py`) were not re-executed. They do not read the console `PENDING_IMPL` files or `serve_phase3a_app.py`.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_003, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.76**

record_003: 0.71.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** The Branch-root seed load, the `env.py` Domain loads, and the harness Domain loads are closed. `directory_principal_seed` and the admin mount use registered `bond_id` values. On the 45 `[header]` files, digests match 45/45 and 137 of 187 edges are exact.

**Gaps:** 23 console digests are `PENDING_IMPL` and those edges are empty, so that slice is outside the span index. Two seed spans miss. `serve_phase3a_app.py` still loads `@S_edge_public` impl from an unregistered root file.

**What would raise the score:** Rebuild the 23 console `.trg` files with real digests and call spans. Point seed `e002` and `e004` at the lines that contain `main` and `dispatch`. Stop `serve_phase3a_app.py` from loading `spaces/edge_public/impl`.

### D.2 Draft Iteration Autonomy -- **0.85**

record_003: 0.84.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it moved:** The new connector sites and `@S_edge_admin` have a census row, a paired `.rg`, a paired `.trg`, an impl file, and a test file, and they stay `DRAFT` / `PENDING`. The six connectors that were empty in record_003 are now inhabited. This meets the record_001 0.85 anchor.

**Gaps:** Pytest was not re-run, so the score does not go above 0.85. Twenty-three console digests are still the bootstrap `PENDING_IMPL` value.

### D.3 Boundary Trip Precision -- **0.48**

record_003: 0.48. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** No new checker was added. The record_003 negative string tests still do not fail `serve_phase3a_app.py` or a console file whose digest is `PENDING_IMPL`. `importlib` file loads still run.

### D.4 Mirror and Dummy Compliance -- **0.82**

record_003: 0.76.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** The six empty connectors and `platform_types` now have sites. 66 of 68 site directories have both impl and test. The platform `DUMMY` states why no behavioral assert applies.

**Gaps:** `console_theme_provider` and `console_auth_layout` have impl and no test directory. `serve_phase3a_app.py`, `alembic/env.py`, the harness, and `rebuild_phase3a_trg.py` sit outside a site directory.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.74**

record_003: 0.80.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** The seed `.rg` uses `SAME_PLANE_PORT` and `CROSS_SPACE_CONNECTOR` with the census ids. 122 span bonds are non-local. Law-pack headers and the closed role set still hold. The drop is the 23 console `.trg` files: table name `[identity]`, extra key `impl_ref`, `PENDING_IMPL`, and empty edges. That is not the Sec. 3.3.0 header.

**What would raise the score:** Rewrite those 23 files onto `[header]` with the seven keys, a real digest, and 12-key rows for each cross-site import. Do not add `impl_ref`.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_003: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_003 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.71 | 0.76 | Root seed and `env.py` Domain loads closed. 23 console digests stay `PENDING_IMPL`. |
| Draft Iteration Autonomy | 0.84 | 0.85 | New connector and admin sites are a DRAFT trinity. Pytest was not re-run, so the score stops at the record_001 anchor. |
| Boundary Trip Precision | 0.48 | 0.48 | No new checker. Old negative tests do not cover `serve_phase3a_app.py` or `PENDING_IMPL`. |
| Mirror and Dummy Compliance | 0.76 | 0.82 | Empty connectors and `platform_types` now have sites. Two console sites lack `test/`. |
| Skill Dispatch and Schema Hit Rate | 0.80 | 0.74 | Seed bonds are lawful. 23 console `.trg` files use `[identity]` instead of `[header]`. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Seed creation sits in `@S_directory` and reaches identity through `@S_conn_identity_directory`. Admin HTTP sits in `@S_edge_admin` and is mounted through `@S_conn_edge_public_edge_admin`. `alembic/env.py` no longer imports Domain modules. The formerly empty connectors have a dispatch site each.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- 23 console `.trg` files use `[identity]`, `PENDING_IMPL`, and empty edges
- `console_theme_provider` and `console_auth_layout` have no test directory
- `directory_principal_seed.trg` `e002` and `e004` miss the callee token
- `serve_phase3a_app.py` loads `@S_edge_public` impl and is not a site
- `rebuild_phase3a_trg.py` has a non-ASCII em dash in a comment

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Rewrite the 23 console `.trg` files onto `[header]` with `schema_version`, `trg_id`, `rg_ref`, `site_id`, `law_rank`, `lang`, and a real `sha256:` digest of the impl file. Drop `impl_ref`. Add a 12-key row for each cross-site import, with `caller_line` on the call. Accept: zero `PENDING_IMPL` digests, and every console `.trg` parses with a `[header]` table.

2. Add `test/` directories for `console_theme_provider` and `console_auth_layout` with a real test or a candid `DUMMY` note if the site is declarative only. Accept: 68/68 site directories have both impl and test.

3. Retarget `directory_principal_seed.trg` `e002` onto the `main` line and `e004` onto line 66 or 86, where `dispatch` is called. Recompute that digest. Accept: those two rows are exact or wrap.

4. Stop `serve_phase3a_app.py` from loading `spaces/edge_public/impl`, or census it before the load. Replace the em dash in `rebuild_phase3a_trg.py` with ASCII. Accept: that serve file contains no `spaces/edge_public/impl` string, and the rebuild script decodes as ASCII.
