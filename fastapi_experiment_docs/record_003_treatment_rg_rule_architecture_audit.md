# record_003: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_002. record_001 and record_002 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_003` |
| Date | 2026-12-15 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_002 scores 0.48 / 0.80 / 0.35 / 0.64 / 0.70 / 0.80 |
| This pass | 0.71 / 0.84 / 0.48 / 0.76 / 0.80 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_002 | This tree |
|------|----------:|----------:|
| `.prg` | 48 | 48 |
| `SPACE_PRG` | 21 | 21 |
| `PLANE_PRG` | 27 | 27 |
| `.rg` / `.trg` pairs | 33 | 34 |
| `[[sites]]` rows | 33 | 34 |
| `DOMAIN_CORE` | 13 | 13 |
| `ADAPTER` | 20 | 21 |
| `PORT` role | 0 | 0 |
| `[[child_spaces]]` | 20 | 20 |
| `[[intra_plane_edges]]` | 3 | 10 |
| `[[ssot_bindings]]` | 0 | 0 |
| `[[cross_plane_connectors]]` | 0 | 0 |
| `source_digest` match | 33/33 | 34/34 |
| Span edges | 51 exact, all `LOCAL` | 90 edges: 61 exact, 23 wrap, 6 miss |
| Impl Python files | 32 | 39 |
| Files over 800 LOC | 0 | 0 |
| Non-ASCII impl Python | 0 | 0 |
| `DUMMY = True` | 4 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Orphan `.rg` or `.trg`: none. Law-pack section headers are present on every `PLANE_PRG`. Site directory mirrors: 34/34. Child mix stays 8 `DOMAIN`, 1 `SSOT`, 11 `CONNECTOR`.

`.trg` `bond_id` values are no longer all `LOCAL`:

| bond_id class | Rows |
|---------------|-----:|
| `LOCAL` | 57 |
| `@S_conn_edge_public_identity` | 7 |
| `@S_conn_edge_public_directory` | 7 |
| `@S_conn_edge_public_access` | 3 |
| `@S_conn_edge_public_notify` | 3 |
| `@S_conn_edge_public_workspace` | 3 |
| `port_edge_login_to_*` (six ids) | 6 |
| `port_console_login_to_auth_token` | 1 |
| `port_console_shell_to_login_form` | 1 |
| `port_directory_persist_to_fetch` | 1 |
| `port_workspace_persist_to_list` | 1 |

### B.2 What was added

One new site: `substrate_seed_superuser` (`ADAPTER` under Branch-root `@P_substrate` / `compose_runtime`). It has a census row, `.rg`, `.trg`, impl, and `test/substrate/compose_runtime/substrate_seed_superuser/test_substrate_seed_superuser.py`.

`[[intra_plane_edges]]` grew from 3 to 10:

- `port_directory_persist_to_fetch` on `directory_principal_dir.prg`
- `port_workspace_persist_to_list` on `workspace_item_resource.prg`
- `port_console_login_to_auth_token` and `port_console_shell_to_login_form` on `console_web_console.prg`
- six `port_edge_login_to_*` rows on `edge_tenant_surface.prg`

`port_console_shell_to_auth_token` from record_002 is absent.

### B.3 What did not move

Six domain-to-domain CONNECTOR spaces remain `.gitkeep` worlds with zero sites: `conn_identity_directory`, `conn_identity_notify`, `conn_identity_access`, `conn_identity_audit`, `conn_directory_access`, `conn_workspace_access`. `platform_types` is still a `.gitkeep` SSOT world with zero `[[ssot_bindings]]`. Declared `boundary/proto/` directories remain `.gitkeep` only. `_tools/` is still not on `[[root_entry_hubs]]`. `spaces/console_tenant/impl/web_console/main.tsx` still loads `console_shell_boot` from the plane root, outside the three site directories.

## C. Coupling

### C.1 Request path now on connectors and PORTs

`edge_login_route.py` no longer contains `spaces/directory/impl`. It loads `@S_conn_edge_public_identity`, `@S_conn_edge_public_directory`, `@S_conn_edge_public_notify`, and `@S_conn_edge_public_workspace`. Dispatch dicts use `routing_key`. Sibling adapter loads are the six `port_edge_login_to_*` rows. The workspace connector call is spanned with `bond_id = "@S_conn_edge_public_workspace"`.

```mermaid
flowchart LR
  edgeLogin["edge_login_route"]
  connDir["@S_conn_edge_public_directory"]
  seed["substrate_seed_superuser"]
  envPy["alembic_env"]
  dirPersist["directory_principal_persist"]
  edgeLogin -->|"CROSS_SPACE_CONNECTOR"| connDir
  seed -.->|"EXTERNAL-labeled Domain load"| dirPersist
  envPy -.->|"unregistered Domain load"| dirPersist
```

### C.2 Closed relative to record_002

1. `impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py` no longer contains a `spaces/` load or `seed_first_superuser`. The three persist adapters no longer load that module.

2. `directory_principal_persist` loads `directory_principal_fetch` under `port_directory_persist_to_fetch`. `workspace_item_persist` loads `workspace_item_list` under `port_workspace_persist_to_list`.

3. New-account HTML is `notify_mail_send.build_new_account_email`. `bridge_notify_dispatch.py` forwards that op on `routing_key` and does not format the HTML body. `bridge_identity_dispatch.py` no longer contains `build_new_account_email`. Its `build_reset_email_html` call unpacks the subject and HTML returned by the identity site.

4. The four record_002 `DUMMY` adapter tests (`bridge_access_dispatch`, `bridge_notify_dispatch`, `bridge_directory_dispatch`, `edge_recover_html`) are real test modules. `spaces/edge_public/test/http_edge/tenant_surface/edge_login_route/test_edge_no_directory_entanglement.py` asserts `spaces/directory/impl` is absent from `edge_login_route.py`. `test/substrate/compose_runtime/substrate_schema_migrate/test_migrate_no_domain_sor.py` asserts `seed_first_superuser` is absent from the migrate module. Neither test was executed in this pass.

### C.3 Debts still open

1. `impl/substrate/compose_runtime/substrate_seed_superuser/substrate_seed_superuser.py` lines 51-59 load:

- `spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py`
- `spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py`
- `spaces/identity/impl/authn_core/identity_credential_register/identity_credential_register.py`

`proto/substrate/compose_runtime/substrate_seed_superuser/substrate_seed_superuser.rg` labels those three paths `source_kind = "EXTERNAL"` and `bond_id = "NONE"`. `seed_first_superuser` still creates a principal from the Branch root. Tokens: `ERR_BRANCH_DOMAIN_SITE_AT_ROOT`, `ERR_MACROSCOPIC_ENTANGLEMENT_VIOLATION`. `EXTERNAL` is the third-party and standard-library slot. That label does not make a Domain SPACE path lawful.

2. `impl/substrate/compose_runtime/alembic/env.py` lines 41-52 load the same three persist modules. The file is not a census site. `impl/substrate/compose_runtime/phase3e_pg_harness.py` says "not a SITE" in its module docstring and still loads directory persist.

3. Span scan of the 90 `.trg` edges: 61 exact, 23 wrap, 6 miss. The six misses are `edge_login_route.trg` `e010` through `e015` (`port_edge_login_to_utils_health`, `port_edge_login_to_utils_mail`, `port_edge_login_to_recover_html`, `port_edge_login_to_users_tenant`, `port_edge_login_to_users_admin`, `port_edge_login_to_items_route`). Each `caller_line` is the `_load(` line. The callee token `dispatch` is not on that line or the next two. The other 23 non-exact rows are wraps of the same `_load` / `dispatch` shape, where `dispatch` sits one or two lines later. Twenty-four `spaces/` loads are still absent from `[[edges]]`: the five connector bridges loading their neighbor Domain modules, plus the three seed-site Domain loads. Bridge-to-neighbor loads are the lawful connector direction. The seed loads are not.

4. `port_edge_login_to_recover_html` and `port_edge_login_to_users_admin` are declared on `spaces/edge_public/proto/http_edge/tenant_surface/edge_tenant_surface.prg`. The target sites `edge_recover_html` and `edge_users_admin` are census rows on `spaces/edge_public/proto/http_edge/admin_surface/edge_admin_surface.prg`.

Trip mechanism improved only for the two negative string checks in C.2. Those checks do not read the seed site, `alembic/env.py`, or the harness. No contract checker fails those loads.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_002, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.71**

record_002: 0.48.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** The request-path directory load, the persist-to-substrate cycle, and the migrate-site domain loads are closed. Digests stay exact (34/34). Most new edges carry a PORT id or a CONNECTOR_SPACE id rather than a self-span.

**Gaps:** `substrate_seed_superuser` still loads three Domain modules and writes a principal. `alembic/env.py` and `phase3e_pg_harness.py` load Domain impl and are not census sites. Six span rows miss, and 23 wrap. The connector bridges' neighbor loads are unspanned.

**What would raise the score:** Move the seed loads behind a connector, or out of the Branch root. Stop `env.py` and the harness from loading Domain impl. Point `e010`-`e015` at the line that calls `dispatch`.

### D.2 Draft Iteration Autonomy -- **0.84**

record_002: 0.80.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it moved:** `substrate_seed_superuser` and the four former `DUMMY` adapters now have a census row, a paired `.rg`, a paired `.trg`, an impl file, and a real test file. They stay `DRAFT` / `PENDING`.

**Gaps:** Pytest was not re-run, so this stays under the record_001 0.85 anchor, which had a re-verified test run.

### D.3 Boundary Trip Precision -- **0.48**

record_002: 0.35.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it moved:** `test_edge_no_directory_entanglement.py` forbids `spaces/directory/impl` inside `edge_login_route.py`. `test_migrate_no_domain_sor.py` forbids `seed_first_superuser` inside the migrate module. That is a negative check on two of the record_002 leaks.

**Gaps:** Those tests do not fire on the seed site, `alembic/env.py`, or the harness. There is still no checker. `importlib` file loads still run.

### D.4 Mirror and Dummy Compliance -- **0.76**

record_002: 0.64.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 34/34 inhabited site directories mirror. The four executable-adapter `DUMMY = True` modules are gone. The new seed site has a test module.

**Gaps:** The six empty CONNECTOR spaces, `platform_types`, and the `.gitkeep` boundary worlds remain. `alembic/env.py`, the revision file, `phase3e_pg_harness.py`, and console `main.tsx` sit outside a site directory.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.80**

record_002: 0.70.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** Ten `[[intra_plane_edges]]` rows exist. `.trg` bonds use those ids and the five inhabited connector space ids. The unused `port_console_shell_to_auth_token` row is gone. Law-pack headers, closed roles, and three-segment stems still hold.

**Gaps:** `substrate_seed_superuser.rg` uses `source_kind = "EXTERNAL"` for three Domain SPACE paths. `port_edge_login_to_recover_html` and `port_edge_login_to_users_admin` sit on the tenant child `.prg` while the target sites are censused on the admin child `.prg`. Connector neighbor loads are not span rows.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_002: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_002 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.48 | 0.71 | Request-path and migrate-site domain loads closed. Seed, `env.py`, and the harness remain. 6 span misses, 23 wraps. |
| Draft Iteration Autonomy | 0.80 | 0.84 | New seed site and former DUMMY adapters have a real DRAFT trinity. Pytest was not re-run. |
| Boundary Trip Precision | 0.35 | 0.48 | Two negative string tests cover the old edge and migrate leaks. Seed, `env.py`, and the harness are outside those tests. |
| Mirror and Dummy Compliance | 0.64 | 0.76 | 34/34 mirrors. Zero DUMMY on executable adapters. Empty worlds and stray impl files remain. |
| Skill Dispatch and Schema Hit Rate | 0.70 | 0.80 | Ten PORT rows and real connector `bond_id` values. Seed `.rg` labels Domain paths `EXTERNAL`. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The request path is on CONNECTOR_SPACE hops and intra-plane PORTs. `edge_login_route` no longer imports directory impl. Persist adapters no longer import the migrate module. New-account HTML is built in `notify_mail_send` and forwarded with `routing_key`.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- `substrate_seed_superuser` loads three Domain modules from the Branch root and labels them `EXTERNAL`
- `alembic/env.py` and `phase3e_pg_harness.py` load Domain impl and are not census sites
- six `edge_login_route.trg` rows miss the `dispatch` token
- two login PORT rows that target admin sites sit on the tenant child `.prg`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Stop `substrate_seed_superuser` from loading child Domain impl. Move principal creation behind a CONNECTOR_SPACE, or out of the Branch-root site. Accept: the seed impl contains no `spaces/<domain>/impl` string, and the `.rg` does not label a Domain path `EXTERNAL`.

2. Stop `alembic/env.py` and `phase3e_pg_harness.py` from loading Domain impl. Register them as sites only if a census row exists first; otherwise keep metadata collection inside a site that does not import Domain modules. Accept: those two files contain no `spaces/<domain>/impl` string.

3. Rebuild `edge_login_route.trg` `e010`-`e015` so `caller_line` is the line that calls `dispatch`. Span each connector neighbor load with `bond_id` equal to that CONNECTOR_SPACE id. Accept: the six misses become exact or wrap, and unspanned bridge loads drop to zero. Digests are recomputed from the impl bytes.

4. Move `port_edge_login_to_recover_html` and `port_edge_login_to_users_admin` onto the plane `.prg` that owns both subplanes, or onto the `.prg` that owns the target site, and keep the `.rg` `bond_id` equal to that row. Accept: the edge row and the target `[[sites]]` row are not split across the tenant child file and the admin child file with no parent row.
