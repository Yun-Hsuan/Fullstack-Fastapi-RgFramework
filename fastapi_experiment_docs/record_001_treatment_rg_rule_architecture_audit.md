# record_001: treatment_rg rule-architecture audit

English experiment record. Read-only scorecard of `fastapi_treatment_rg` against the landed RFC 2.0 rules and Part 3 skills. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_001` |
| Date | 2026-12-15 |
| Treatment path | `fastapi_treatment_rg/` |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Comparison anchors | Cytnx `record_001` six scores: 0.70 / 0.85 / 0.40 / 0.80 / 0.75 / 0.80. Those anchors are a scale reference only. This tree is a different product. |
| Tests | Not re-executed. 22 site tests are real pytest modules. 4 executable adapters are `DUMMY`. |
| Parity | Observable baseline HTTP behavior was not scored. |

## B. Inventory

### B.1 Contract counts

| Kind | Count |
|------|------:|
| `.prg` | 46 |
| `.rg` | 26 |
| `.trg` | 26 |
| `.rg` / `.trg` pairs | 26 (1:1) |
| `[[sites]]` rows | 26 |

`prg_kind`: 20 `SPACE_PRG`, 26 `PLANE_PRG`.

Roles on the 26 sites: `DOMAIN_CORE` 13, `ADAPTER` 13, `PORT` 0.

### B.2 Root census

`proto/root_space_bind.prg` is the Branch `SPACE_PRG`.

| Registry | Count |
|----------|------:|
| `[[child_spaces]]` | 19 |
| `DOMAIN` children | 7 |
| `SSOT` children | 1 (`@S_platform_types`) |
| `CONNECTOR` children | 11 |
| `[[boundary]]` | `@B_root` at `boundary/` |

Disk `spaces/` matches the 19 census rows. Root `[[root_entry_hubs]]` covers compose files, `pyproject.toml`, `package.json`, lockfiles, `deployment-docker-compose.md`, `.gitignore`, and the `.github/workflows/*` trampolines. `_tools/` at the repo root is not on `[[root_entry_hubs]]`.

Cross-SPACE scale is `CONNECTOR` child spaces. That is the lawful scale for a Branch. Zero `[[cross_plane_connectors]]` rows were found. Zero `[[intra_plane_edges]]` rows were found. Zero `[[ssot_bindings]]` rows were found.

### B.3 Schema, digest, and span

All 26 `PLANE_PRG` files contain the seven law-pack section headers: `contract_syntax_profile`, `naming_law`, `ast_binding`, `capability_whitelist`, `domain_invariants`, `test_projection`, `draft_fill_notes`.

Every `.rg` carries the Universal Core tables: `[identity]` plus `cka_binding`, `[[allowed_imports]]`, `[[interfaces]]`, `[algorithm]`, `[memory_and_effects]`, `[failure_mode]`.

Every `.trg` carries the 7 header keys and the 12 edge keys. `source_digest` matches the `target_node` bytes on 26/26 files. No `PENDING_IMPL` digest remains.

Span token scan: 35 edges, 35 exact, 0 wrapped, 0 miss. All 35 bonds are `bond_id = "LOCAL"`. All 26 `.trg` files are self-spans: `caller_symbol` names the site's own function and `caller_line` sits on that function's `def` line. They do not name the `spaces/` loads in the same files.

Impl Python: 26 files. None over 800 LOC. All ASCII.

### B.4 Inhabited sites and empty worlds

Inhabited connector bridges (one site each): `conn_edge_public_identity`, `conn_edge_public_directory`, `conn_edge_public_access`, `conn_edge_public_notify`, `conn_edge_public_workspace`.

Empty worlds (plane proto plus `impl/` and `test/` `.gitkeep`, zero sites):

- `conn_identity_directory`
- `conn_identity_notify`
- `conn_identity_access`
- `conn_identity_audit`
- `conn_directory_access`
- `conn_workspace_access`
- `platform_types`

Every declared `boundary/proto/` inspected in this pass is `.gitkeep` only.

### B.5 Work trinity and tests

26/26 inhabited sites have `proto/<rel>`, `impl/<rel>`, and `test/<rel>`.

| Test class | Count | Sites |
|------------|------:|-------|
| Real pytest | 22 | remaining inhabited sites |
| `DUMMY = True` on an executable `ADAPTER` | 4 | `bridge_access_dispatch`, `bridge_notify_dispatch`, `bridge_directory_dispatch`, `edge_recover_html` |

`edge_recover_html` carries a one-line note that Cross-Port coverage lives in `edge_login_route` tests. The module still sets `DUMMY = True` and does not exercise the recover-html adapter.

## C. Coupling

### C.1 Lawful hops in the inhabited slice

`@S_edge_public` adapters load `@S_conn_edge_public_*`. Those bridges load one neighbor Domain SPACE:

| Connector space | Neighbor domain impl |
|-----------------|----------------------|
| `@S_conn_edge_public_identity` | `spaces/identity/impl/authn_core/` |
| `@S_conn_edge_public_directory` | `spaces/directory/impl/principal_dir/` |
| `@S_conn_edge_public_workspace` | `spaces/workspace/impl/item_resource/` |
| `@S_conn_edge_public_access` | `spaces/access/impl/authz_policy/` |
| `@S_conn_edge_public_notify` | `spaces/notify/impl/outbound_msg/` |

Domain cores under `identity`, `directory`, `workspace`, `access`, `notify`, and `audit` do not import another Domain SPACE. No impl file imports `boundary/` or `spaces/platform_types/`.

```mermaid
flowchart LR
  edgeLogin["edge_login_route"]
  connIdentity["@S_conn_edge_public_identity"]
  connDirectory["@S_conn_edge_public_directory"]
  directoryFetch["directory_principal_fetch"]
  siblingAdapters["edge sibling adapters"]
  edgeLogin -->|"CROSS_SPACE_CONNECTOR"| connIdentity
  edgeLogin -->|"CROSS_SPACE_CONNECTOR"| connDirectory
  edgeLogin -.->|"direct Domain load"| directoryFetch
  edgeLogin -.->|"no PORT row"| siblingAdapters
```

### C.2 Primary debt: edge Domain to directory Domain

`spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py` lines 83-87:

```python
def _platform_mod():
    return _load(
        "spaces/directory/impl/principal_dir/directory_principal_fetch/"
        "directory_principal_fetch.py"
    )
```

Lines 96-100 re-export `UserRecord` and `PlatformMemory` from that module.

`spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.rg` whitelists only:

- `@S_conn_edge_public_identity`
- `@S_conn_edge_public_directory`
- `@S_conn_edge_public_notify`
- `fastapi` (`EXTERNAL`)

The directory impl path is absent from `[[allowed_imports]]`. Error token: `ERR_MACROSCOPIC_ENTANGLEMENT_VIOLATION`.

Why it runs: `_load` uses `importlib.util.spec_from_file_location`. `banned_ast = []` on this `.rg`. No checker fails the load.

### C.3 Further contract-union gaps

1. `create_phase3a_app` (same file, lines 242-302) loads six sibling adapters under `tenant_surface` and `admin_surface`: `edge_utils_health`, `edge_utils_mail`, `edge_recover_html`, `edge_users_tenant`, `edge_users_admin`, `edge_items_route`. The repo has no `[[intra_plane_edges]]` row. The `.rg` has no `SAME_PLANE_PORT` row. Error tokens: `ERR_MICRO_ENTANGLEMENT_VIOLATION`, `ERR_UNAUTHORIZED_IMPORT_VIOLATION`.

2. `new_item_store` (lines 235-239) loads `@S_conn_edge_public_workspace`. That connector is absent from `edge_login_route.rg`.

3. 44 `spaces/` loads in impl are absent from `[[edges]]`. The 35 recorded edges name the caller's own function at its `def` line. Digests match the file bytes. The span set does not name the calls. Sec. 1.1.5 residual.

4. `spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py` lines 125-137, op `build_new_account_email`, builds the subject string and the HTML body inside the CONNECTOR_SPACE. The paired `.rg` intent says both "new-account email HTML" and "Envelope-only." Sec. 1.1.2e: `ERR_CONNECTOR_SPACE_PAYLOAD_MUTATION`. A `.rg` cannot waive that axiom: `ERR_SUPREME_INVARIANT_DEROGATION`. Dispatch dicts use the key `op`. The closed envelope vocab routes with `routing_key`. `op` is outside that vocab: `ERR_CONNECTOR_ENVELOPE_VOCAB`.

5. The seven empty worlds in B.4, plus `.gitkeep` boundary worlds: `ERR_EMPTY_WORLD`. `@S_platform_types` has no `[[ssot_bindings]]` while `edge_login_route` reads directory `UserRecord` / `PlatformMemory`. At `AUTHORIZED`, a CONNECTOR_SPACE with no transport site is `ERR_SPACE_ADMISSION_VIOLATION`.

6. `_tools/` is an unregistered root path (Sec. 1.2.2).

Trip mechanism today is human review. The directory load is not a hard failure.

## D. Six experiment metrics

Scores are 0.0-1.0. Definitions are the Cytnx `record_001` E.1-E.6 definitions, applied to this tree and to the landed rules. Each subsection: definition, score, evidence, gaps.

### D.1 Contract-to-Impl Drift -- **0.55**

Cytnx record_001 anchor: 0.70.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Evidence:**

- Site trinity exists for 26 inhabited sites. Roles match the census. Digests match 26/26.
- Domain cores do not import another Domain SPACE.
- The five edge connectors are the inhabited cross-SPACE path.

**Gaps:**

- One Domain-to-Domain load: `edge_login_route` to `directory_principal_fetch`.
- Six sibling adapter loads with no PORT census and no `.rg` whitelist.
- Workspace connector load omitted from `edge_login_route.rg`.
- 44 `spaces/` loads absent from `.trg`. All recorded bonds are `LOCAL` self-spans.
- Connector HTML assembly for new-account mail.

**What would raise the score:** Remove the directory load. Census sibling loads as `[[intra_plane_edges]]` before the `.rg` whitelist, or stop those loads. Put the workspace connector on the `.rg` or stop loading it there. Rebuild `.trg` rows onto the real calls with connector or PORT `bond_id`. Move HTML out of the connector.

### D.2 Draft Iteration Autonomy -- **0.80**

Cytnx record_001 anchor: 0.85.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Evidence:**

- All contracts stay `DRAFT` / `PENDING`.
- The 26 inhabited sites have census row, `.rg`, `.trg`, impl, and test.
- Digests are real `sha256:` values, not `PENDING_IMPL`.

**Gaps:**

- Pytest was not re-run in this pass.
- Four executable adapters are `DUMMY`, so the local loop does not cover those sites.
- No checker job fails the directory load during iteration.

**What would raise the score:** Replace the four `DUMMY` adapter tests with site tests, and run the inhabited `test/<rel>/` set without stamping `AUTHORIZED`.

### D.3 Boundary Trip Precision -- **0.35**

Cytnx record_001 anchor: 0.40.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse) are caught as hard failures rather than a successful run.

**Evidence:**

- Rules ban direct Domain SPACE imports and require `CROSS_SPACE_CONNECTOR` plus a census `bond_id`.
- `.rg` `source_kind` vocabulary includes `CROSS_SPACE_CONNECTOR` and `SAME_PLANE_PORT`.

**Gaps:**

- The known directory load runs.
- `importlib` file loads do not fail closed.
- `banned_ast = []` on the leaking site.
- No contract checker or negative test expects that load to fail.

**What would raise the score:** A checker that rejects a `spaces/<other-domain>/impl` string absent from `[[allowed_imports]]`, and a test that fails when that string appears under `edge_public/impl`.

### D.4 Mirror and Dummy Compliance -- **0.62**

Cytnx record_001 anchor: 0.80.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Evidence:**

- 26/26 inhabited sites mirror `proto/` / `impl/` / `test/`.
- 22 site tests are real pytest modules.

**Gaps:**

- Four `DUMMY = True` modules sit on executable `ADAPTER` logic. Sec. 1.2.2 forbids that bypass.
- Seven registered spaces are `.gitkeep` worlds with no inhabitant (`ERR_EMPTY_WORLD`).
- Declared `boundary/proto/` directories are `.gitkeep` only.

**What would raise the score:** Real tests on the four adapters. Leave a world unmaterialized until a site row exists, or add the transport site before the world directory.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.68**

Cytnx record_001 anchor: 0.75.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Evidence:**

- Core `.rg` tables are present.
- `.trg` rows have the 12 edge keys.
- Roles stay in `{DOMAIN_CORE, PORT, ADAPTER}`.
- Site stems are three-segment snake case.
- Law-pack section headers are present on every `PLANE_PRG`.
- Notes in this record are English ASCII.

**Gaps:**

- Every `.trg` `bond_id` is `LOCAL`. No row uses a `CROSS_SPACE_CONNECTOR` space id.
- No `[[ssot_bindings]]`.
- No `[[intra_plane_edges]]` despite sibling loads.
- `bridge_identity_dispatch.rg` records payload HTML.

**What would raise the score:** Pair-scan the inhabited `.trg` files so each `_load` / `dispatch` call is a 12-key row whose `bond_id` is the connector space id or the PORT `edge_id`, and drop the HTML sentence from the connector `.rg`.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

Cytnx record_001 anchor: 0.80.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Evidence:**

- No forged `AUTHORIZED` stamp.
- `human_audit` is `PENDING` on every `.rg`.
- Review surface remains `.prg` and `.rg`.
- The debts in section C are visible in the tree and in this record.

**Gaps:**

- Nothing is frozen, so reopen granularity is unexercised.
- No separate Tier-0 checklist artifact beyond this record.

**What would raise the score:** A short Tier-0 checklist that points at the root census, `edge_login_route.rg`, and the directory-load knife before any freeze. This record does not authorize that freeze.

### Score summary

| Metric | This tree | Cytnx record_001 anchor |
|--------|----------:|------------------------:|
| Contract-to-Impl Drift | 0.55 | 0.70 |
| Draft Iteration Autonomy | 0.80 | 0.85 |
| Boundary Trip Precision | 0.35 | 0.40 |
| Mirror and Dummy Compliance | 0.62 | 0.80 |
| Skill Dispatch and Schema Hit Rate | 0.68 | 0.75 |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 |

## E. Verdict

The Branch census is a coherent DRAFT slice: one root SPACE, child Domain SPACES, one SSOT SPACE, and 1-to-1 CONNECTOR_SPACES. The public HTTP path is inhabited through five `conn_edge_public_*` connectors. Domain cores stay off other Domain SPACES.

The tree does not conform to the landed rules as a handoff or `AUTHORIZED` tree.

`AUTHORIZED` may not be stamped. Further DRAFT work may continue only with these debts left open:

- the direct directory load in `edge_login_route.py`
- sibling loads with no PORT census
- self-only `.trg` spans
- HTML built inside `bridge_identity_dispatch`
- empty connector, SSOT, and boundary worlds

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Remove the directory `_load` from `edge_login_route`. Route `UserRecord` / `PlatformMemory` through `@S_conn_edge_public_directory` or a real `[[ssot_bindings]]` row on `@S_platform_types`. Census same-plane sibling loads as `[[intra_plane_edges]]` before the `.rg` whitelist. Add the workspace connector to `edge_login_route.rg` or stop loading it there.
   Accept: no `spaces/directory/impl` string under `edge_public/impl`. Each remaining cross-site load has a census edge and an `allowed_imports` row.

2. Rebuild `.trg` so each `_load` / `dispatch` call is a 12-key row. `bond_id` is the CONNECTOR_SPACE id or the PORT `edge_id`. `caller_line` is the call line.
   Accept: unspanned `spaces/` loads for inhabited sites drop to zero. Digests are recomputed from the impl bytes.

3. Move new-account HTML out of `bridge_identity_dispatch` into the notify or identity site that owns the mail body. Keep the connector on serialize / forward. Use envelope key `routing_key` for op dispatch.
   Accept: the connector impl does not format HTML. The `.rg` intent no longer describes payload HTML.

4. Replace the four executable-adapter `DUMMY` tests with site tests. Leave an empty world unmaterialized until a site row exists, or add the transport site before the world directory.
   Accept: no `DUMMY = True` on an `ADAPTER` whose impl branches on ops or routes.
