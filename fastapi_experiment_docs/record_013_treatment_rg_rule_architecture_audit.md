# record_013: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_012. Records 001 through 012 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_013` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_012 scores 0.96 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| This pass | 0.94 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_012 | This tree |
|------|----------:|----------:|
| `.prg` | 88 | 88 |
| `SPACE_PRG` | 35 | 35 |
| `PLANE_PRG` | 53 | 53 |
| `.rg` / `.trg` pairs | 114 | 114 |
| `[[sites]]` rows | 114 | 114 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 95 | 95 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 34 | 34 |
| `[[intra_plane_edges]]` | 192 | 192 |
| `[header]` `.trg` files | 114 | 114 |
| `source_digest` match | 114/114 | 114/114 |
| Span edges | 427 exact, 0 wrap, 0 miss | 427 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 226 | 226 |
| Connector or space bonds | 97 | 97 |
| Census port bonds | 104 | 104 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 22 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Zero unknown `.trg` bond ids. Console-tenant edges stay 203 exact. The other half is 224 exact. No `.rg` row pairs `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`.

Span window is the record_001 window: the callee token is on `caller_line`, else the line before it, else one or two lines after it.

### B.2 What the static imports do now

`importlib`, `spec_from_file_location`, and `exec_module` are gone from product `impl/` and `test/`. Peers are module-level static imports. No new site was added.

`edge_login_route.py` lines 12-16 import the public connectors. Lines 87-89 bind `.dispatch`. `edge_login_route.trg` `e006` is caller line 89, callee `dispatch`, bond `@S_conn_edge_public_identity`. The login `.rg` still cites those connector space ids. Twelve connector `PLANE_PRG` files map `banned_ast_categories` `DYNAMIC_MODULE_LOAD` to `importlib`, `spec_from_file_location`, and `exec_module`. `substrate_phase3e_harness.py` statically imports `bridge_directory_dispatch`, `bridge_identity_dispatch`, and `bridge_workspace_dispatch`. It does not load directory persist. `substrate_asgi_factory.py` statically imports `@S_conn_substrate_edge_public`.

Nineteen paired `.rg` files omit the stem of an `import spaces...` line that the impl now has (59 such lines). `bridge_identity_dispatch.rg` lists only `LOCAL_SITE` under `[[allowed_imports]]`. `bridge_identity_dispatch.py` lines 7-12 import six identity impl modules. The paired `.trg` still names those targets and bonds them `@S_conn_edge_public_identity`. `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util` after the impl dropped that loader. Each still also cites its console connector.

`boundary/impl/structural_trip/check_peer_link_binding.py` still fails two shapes: an assignment `name = "site_" + path.stem`, and `spec_from_file_location` or `exec_module` inside a function named `dispatch`. Live mode also flags any `importlib` and any function-body import of `spaces` or `impl`. `evaluate_fixture` still only runs those two old shapes (`bad_peer_link.toml`). It does not trip a module-level `import spaces.<other>`. Eleven test modules import another domain's impl at module level. This audit did not execute that pytest.

## C. Coupling

### C.1 Where a static import sits

```mermaid
flowchart LR
  login["edge_login_route"]
  identity["bridge_identity_dispatch"]
  check["identity_credential_check"]
  trip["check_peer_link_binding"]
  login -->|"static import"| identity
  identity -->|"static import omitted on rg"| check
  trip -.->|"fixture ignores module import"| login
```

The login adapter imports the connector at module level, then calls `dispatch`. The span index records that `dispatch` line. The connector imports identity impl modules that its `.rg` does not name. The checker fixture does not see a module-level import.

### C.2 Debts that stayed open

`edge_static_admin.py` line 13 is still `_ADMIN_DIST_REL = "spaces/console_admin/impl/admin_console/dist"`. `edge_static_console.py` line 13 is still `_TENANT_DIST_REL = "spaces/console_tenant/impl/web_console/dist"`. `check_domain_entanglement.py` still requires a `.py` suffix, so those dist constants do not trip.

`spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` is still the only file in that directory.

`scripts/serve.sh` is still a thin trampoline to `substrate_asgi_factory:create_app`. `development.md` changed and was not scored. `impl/substrate/ci_gate/scan_trg_wrap_spans.py` is already on `substrate_ci_gate.prg` `host_manifests`. Copies of `python-google-style/SKILL.md` were not scored. Generated Playwright reports were not scored. Pytest was not re-run.

Connector forwarders still return payload keys such as `ok` and `access_token` from nested handlers. That payload shape was not given its own score move.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_012, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.94**

record_012: 0.96.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 114/114. The record_001 window is still 427 exact, 0 wrap, 0 miss, including each indexed `dispatch` line. Nineteen `.rg` files do not name static peers the impl imports (59 lines). Two static `.rg` files still allow `importlib.util`. The two dist constants remain, so the score does not return to 0.96.

### D.2 Draft Iteration Autonomy -- **0.85**

record_012: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The rewrite stays `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.82**

record_012: 0.82. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** The seventh checker still has the `bad_peer_link` fixture. Live mode adds an `importlib` flag and a function-body import flag, and those clauses have no fixture. A module-level `import spaces.<other>` does not trip. The dist-path blind spot is unchanged. This audit did not run that pytest.

### D.4 Mirror and Dummy Compliance -- **0.96**

record_012: 0.96. Unchanged.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it did not move:** 114 of 114 site directories have both impl and test. `spaces/conn_substrate_edge_public/boundary/proto/` is still only `.gitkeep`. The platform alias note and the boundary Compose note stay lawful.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.96**

record_012: 0.96. Unchanged.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it did not move:** 114 of 114 `.trg` files use `[header]` and 12-key rows. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The login `.rg` still cites connector space ids, not `NONE`. The missing `[[allowed_imports]]` rows are scored under Drift.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_012: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The omitted peer rows, the dist constants, and the `.gitkeep` boundary proto are visible in the tree and in this record.

### Score summary

| Metric | record_012 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.96 | 0.94 | Digests 114/114 and caller misses 0. Nineteen `.rg` files omit static peers. Two still allow `importlib.util`. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Rewrite stays `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.82 | 0.82 | Fixture still covers stem-keyed loads. Module-level imports and dist paths do not trip. |
| Mirror and Dummy Compliance | 0.96 | 0.96 | 114/114 directories exist. Boundary proto is still `.gitkeep`. |
| Skill Dispatch and Schema Hit Rate | 0.96 | 0.96 | Every `.trg` bond classifies. Login rows still cite connector ids. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Product code loads peers with module-level static imports. Indexed `dispatch` lines are exact. Digests match. Nineteen `.rg` files do not name those peers. The peer-link fixture does not see a module-level import.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- nineteen `.rg` files omit 59 static `import spaces...` lines
- `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util`
- `edge_static_admin.py` still contains `spaces/console_admin/impl`
- `edge_static_console.py` still contains `spaces/console_tenant/impl`
- the entanglement regex does not see a dist path that is not a `.py` file
- `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Name each static peer module on the nineteen `.rg` `[[allowed_imports]]` tables, and drop the `importlib.util` rows on `edge_static_admin.rg` and `edge_static_console.rg`. Accept: every `import spaces...` stem in those impl files appears in the paired `.rg`, and those two `.rg` files do not allow `importlib.util`.

2. Stop `edge_static_admin.py` and `edge_static_console.py` from containing `spaces/console_admin/impl` and `spaces/console_tenant/impl`, or extend `check_domain_entanglement.py` so those dist strings trip. Accept: those two impl files do not contain those prefixes, or a fixture with a non-`.py` dist path returns a live error.

3. Replace `spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` with a gate note under `boundary/proto/`, or drop the boundary world if `[[boundary]]` does not require it. Accept: that directory is absent, or it holds a non-empty proto file that is not only `.gitkeep`.
