# record_002: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_001. record_001 is not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest and the console vitest files were not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_002` |
| Date | 2026-12-15 |
| Treatment path | `fastapi_treatment_rg/` |
| Comparison baseline | record_001 scores 0.55 / 0.80 / 0.35 / 0.62 / 0.68 / 0.80 |
| This pass | 0.48 / 0.80 / 0.35 / 0.64 / 0.70 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_001 | This tree |
|------|----------:|----------:|
| `.prg` | 46 | 48 |
| `SPACE_PRG` | 20 | 21 |
| `PLANE_PRG` | 26 | 27 |
| `.rg` / `.trg` pairs | 26 | 33 |
| `[[sites]]` rows | 26 | 33 |
| `DOMAIN_CORE` | 13 | 13 |
| `ADAPTER` | 13 | 20 |
| `PORT` role | 0 | 0 |
| `[[child_spaces]]` | 19 | 20 |
| `[[intra_plane_edges]]` | 0 | 3 |
| `[[ssot_bindings]]` | 0 | 0 |
| `[[cross_plane_connectors]]` | 0 | 0 |
| `source_digest` match | 26/26 | 33/33 |
| Span edges | 35 exact, all `LOCAL` | 51 exact, 0 wrap, 0 miss, all `LOCAL` |
| Self-span `.trg` files | 26/26 | 33/33 |
| Impl Python files | 26 | 32 |
| Files over 800 LOC | 0 | 0 |
| Non-ASCII impl Python | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Orphan `.rg` or `.trg`: none. Law-pack section headers (`contract_syntax_profile`, `naming_law`, `ast_binding`, `capability_whitelist`, `domain_invariants`, `test_projection`, `draft_fill_notes`) are present on every `PLANE_PRG`. Site directory mirrors: 33/33 have `proto/<rel>`, `impl/<rel>`, and `test/<rel>`.

### B.2 What was added

Root census added `@S_console_tenant` (`space_class = "DOMAIN"`, plane `@P_web_console`). Child mix is now 8 `DOMAIN`, 1 `SSOT`, 11 `CONNECTOR`.

New inhabited sites:

- `directory_principal_persist`
- `identity_credential_persist`
- `workspace_item_persist`
- `substrate_schema_migrate` (Branch-root `@P_substrate` / `compose_runtime`)
- `console_auth_token`
- `console_login_form`
- `console_shell_boot`

`alembic.ini` is registered on `[[root_entry_hubs]]` as `hub_root_alembic_ini`. `_tools/` is still unregistered.

The three `[[intra_plane_edges]]` rows all sit on `spaces/console_tenant/proto/web_console/console_web_console.prg`:

- `port_console_login_to_auth_token`
- `port_console_shell_to_login_form`
- `port_console_shell_to_auth_token`

### B.3 What did not move

Six domain-to-domain CONNECTOR spaces remain `.gitkeep` worlds with zero sites: `conn_identity_directory`, `conn_identity_notify`, `conn_identity_access`, `conn_identity_audit`, `conn_directory_access`, `conn_workspace_access`. `platform_types` is still a `.gitkeep` SSOT world with zero `[[ssot_bindings]]`. Declared `boundary/proto/` directories inspected in record_001 remain `.gitkeep` only.

`DUMMY = True` is still on four executable `ADAPTER` tests:

- `bridge_access_dispatch`
- `bridge_notify_dispatch`
- `bridge_directory_dispatch`
- `edge_recover_html`

## C. Coupling

### C.1 Lawful console PORT pair

`console_login_form.tsx` imports `console_auth_token`. The census row is `port_console_login_to_auth_token`. The `.rg` row is `source_kind = "SAME_PLANE_PORT"` with that `bond_id`.

`console_shell_boot.ts` imports `console_login_form`. The census row is `port_console_shell_to_login_form`. The `.rg` row uses that `bond_id`.

`port_console_shell_to_auth_token` has no `.rg` `allowed_imports` row and no impl import. The shell does not call the token site.

```mermaid
flowchart LR
  substrate["substrate_schema_migrate"]
  dirPersist["directory_principal_persist"]
  idPersist["identity_credential_persist"]
  wsPersist["workspace_item_persist"]
  consoleLogin["console_login_form"]
  consoleToken["console_auth_token"]
  consoleLogin -->|"PORT port_console_login_to_auth_token"| consoleToken
  substrate -.->|"direct Domain load"| dirPersist
  dirPersist -.->|"direct substrate load"| substrate
```

The identity and workspace persist adapters use the same substrate load as `directory_principal_persist`. The diagram shows one of those reverse edges.

### C.2 Debts that stayed open from record_001

1. `spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py` lines 86-88 still load `spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py`. The `.rg` still does not whitelist that path. `ERR_MACROSCOPIC_ENTANGLEMENT_VIOLATION`.

2. `create_phase3a_app` still loads six sibling adapters under `tenant_surface` and `admin_surface` with no `[[intra_plane_edges]]` row on `@P_http_edge`. `new_item_store` still loads `@S_conn_edge_public_workspace`, which is absent from `edge_login_route.rg`.

3. `spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py` still builds new-account subject and HTML inside the CONNECTOR_SPACE (`build_new_account_email`). Dispatch dicts still use the key `op`. Tokens: `ERR_CONNECTOR_SPACE_PAYLOAD_MUTATION`, `ERR_CONNECTOR_ENVELOPE_VOCAB`.

4. Cross-site `spaces/` loads, including the new loads in C.3, are absent from `[[edges]]`. The 51 recorded edges name the caller's own function at its `def` line. Digests match the file bytes. The span set does not name the calls.

### C.3 New debts

1. `impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py` `combined_metadata` loads:

- `spaces/directory/impl/principal_dir/directory_principal_persist/directory_principal_persist.py`
- `spaces/identity/impl/authn_core/identity_credential_persist/identity_credential_persist.py`
- `spaces/workspace/impl/item_resource/workspace_item_persist/workspace_item_persist.py`

`seed_first_superuser` loads the directory persist module and the identity credential register module, then calls `create_profile` on the directory store. `proto/substrate/compose_runtime/substrate_compose_runtime.prg` sets `plane_class = "DOMAIN"` on `@P_substrate` at the Branch root. The site intent says "zero product mapped classes". `substrate_schema_migrate.rg` whitelists only `alembic`, `sqlalchemy`, and `sqlmodel`. Tokens: `ERR_BRANCH_DOMAIN_SITE_AT_ROOT`, `ERR_MACROSCOPIC_ENTANGLEMENT_VIOLATION`.

2. The three persist adapters each load `impl/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.py`. Their `.rg` files whitelist only `sqlalchemy` and `sqlmodel`. `directory_principal_persist` also loads `directory_principal_fetch`. `workspace_item_persist` also loads `workspace_item_list`. Those two pairs have no `[[intra_plane_edges]]` row. Tokens: `ERR_MACROSCOPIC_ENTANGLEMENT_VIOLATION` for the root substrate path, `ERR_MICRO_ENTANGLEMENT_VIOLATION` and `ERR_UNAUTHORIZED_IMPORT_VIOLATION` for the same-plane persist loads.

3. `impl/substrate/compose_runtime/alembic/env.py` and `impl/substrate/compose_runtime/alembic/versions/20260315_0001_phase3e_split_sor.py` sit beside the migrate site and are not a census site. `spaces/console_tenant/impl/web_console/main.tsx` loads `console_shell_boot` from the plane root, outside the three site directories.

Trip mechanism is unchanged. `importlib` file loads still run. No checker fails the substrate or directory loads.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.48**

record_001: 0.55.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests stay exact (33/33) and the console login-to-token PORT is inside the union. The drop is the new residuals: the root substrate load of three child Domain modules, `seed_first_superuser` domain writes, the three reverse persist loads, and the two same-plane persist loads. The record_001 edge directory load is still open.

**Gaps:** Connector HTML, unspanned `spaces/` loads, and the edge sibling loads remain. Alembic `env.py`, the revision file, and console `main.tsx` are impl files with no site row.

**What would raise the score:** Stop the substrate and persist cross-loads. Move `seed_first_superuser` domain writes out of the root site. Census same-plane persist loads before the `.rg` whitelist, or stop those loads. Rebuild `.trg` rows onto the real calls.

### D.2 Draft Iteration Autonomy -- **0.80**

record_001: 0.80. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The seven new sites have a census row, a paired `.rg`, a paired `.trg`, an impl file, and a test file, and they stay `DRAFT`. That shows the loop still works. Pytest was not re-run. The four `DUMMY` adapters remain, so the local loop still misses those sites. This metric does not rise.

### D.3 Boundary Trip Precision -- **0.35**

record_001: 0.35. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** The three console PORT rows are a whitelist. They are not a fail-closed gate. The new substrate loads run. No checker was added. `banned_ast` on the leaking sites does not reject `importlib` file loads.

### D.4 Mirror and Dummy Compliance -- **0.64**

record_001: 0.62.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 33/33 inhabited site directories mirror. The three persist tests and the three console vitest files are real test files, so the dummy ratio fell from 4/26 to 4/33.

**Gaps:** The four `DUMMY` adapters and the seven empty worlds remain. `main.tsx` and the Alembic files sit outside a site directory, so the rise stays small.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.70**

record_001: 0.68.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** The first three `[[intra_plane_edges]]` rows exist. Two have matching `SAME_PLANE_PORT` rows (`port_console_login_to_auth_token`, `port_console_shell_to_login_form`). `@S_console_tenant` is on the root census. Law-pack headers and closed roles still hold. Stems of the new sites stay three segments.

**Gaps:** Every `.trg` `bond_id` is still `LOCAL`. The console PORT ids are not used as span bonds. `port_console_shell_to_auth_token` has no `.rg` row and no impl import. Persist and substrate `.rg` files do not declare the loads their impl files perform.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_001: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_001 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.55 | 0.48 | New root-to-domain and persist loads. Console PORT pair is inside the union. Digests stay 33/33. |
| Draft Iteration Autonomy | 0.80 | 0.80 | Seven new sites are a full DRAFT trinity. Pytest was not re-run. Four DUMMY adapters remain. |
| Boundary Trip Precision | 0.35 | 0.35 | PORT rows are a whitelist. The new loads still run. No checker. |
| Mirror and Dummy Compliance | 0.62 | 0.64 | 33/33 mirrors. New tests are real files. DUMMY count and empty worlds are unchanged. |
| Skill Dispatch and Schema Hit Rate | 0.68 | 0.70 | Three PORT rows, two matched on `.rg`. All `.trg` bonds stay `LOCAL`. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

The new batch is a DRAFT extension: `@S_console_tenant` with a real login-to-token PORT, three SQL persist adapters, and a root migrate runner, all with paired contracts and matching digests.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with the record_001 debts left open and with these new debts left open:

- `substrate_schema_migrate` loads child Domain impl modules and writes a principal
- the three persist adapters load the root migrate module
- `directory_principal_persist` loads `directory_principal_fetch` with no PORT row
- `workspace_item_persist` loads `workspace_item_list` with no PORT row
- `.trg` spans remain self-spans

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Stop `combined_metadata` and `seed_first_superuser` from loading child Domain impl modules. Move principal creation out of the Branch-root site. Accept: `substrate_schema_migrate.py` contains no `spaces/<domain>/impl` string and does not call `create_profile`.

2. Stop the three persist adapters from loading `substrate_schema_migrate.py`. Census `directory_principal_persist` to `directory_principal_fetch`, and `workspace_item_persist` to `workspace_item_list`, as `[[intra_plane_edges]]` before any `.rg` whitelist, or remove those loads. Accept: each remaining same-plane load has a census edge and an `allowed_imports` row.

3. Rebuild `.trg` so each console PORT call and each remaining connector `dispatch` call is a 12-key row. `bond_id` is the PORT `edge_id` or the CONNECTOR_SPACE id. `caller_line` is the call line. Accept: unspanned cross-site loads for inhabited sites drop to zero. Digests are recomputed from the impl bytes.

4. Either give `port_console_shell_to_auth_token` a matching `.rg` row and an impl import, or remove the census row. Register or remove `main.tsx`, `alembic/env.py`, and the revision file. Accept: no impl file outside a census site under those two trees.
