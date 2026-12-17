# record_012: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_011. Records 001 through 011 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_012` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_011 scores 0.96 / 0.85 / 0.78 / 0.96 / 0.96 / 0.80 |
| This pass | 0.96 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_011 | This tree |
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
| Span edges | 452 exact, 0 wrap, 0 miss | 427 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 226 | 226 |
| Connector or space bonds | 122 | 97 |
| Census port bonds | 104 | 104 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 22 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Zero unknown `.trg` bond ids. Console-tenant edges stay 203 exact. The other half is 224 exact. No `.rg` row pairs `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`.

### B.2 What the peer loader does now

Twenty `.trg` files and the peer-load impl files were rewritten. No new site was added.

The shared loader is `_link_module(rel)`. The module key is `"peer:" + rel`. It is not `"site_" + path.stem`. `spec_from_file_location` and `exec_module` sit in that helper. `edge_login_route.py` lines 84-88 bind `@S_conn_edge_public_identity` through `_link_module`. Later lines call `.dispatch` on the bound module. Those `dispatch` rows stay exact. Example: `edge_login_route.trg` caller line 131, callee `dispatch`, bond `@S_conn_edge_public_identity`. The 25 dropped connector-bond rows are the separate loader edges. The `dispatch` lines are still indexed. `substrate_phase3e_harness.py` uses the same helper for `bridge_directory_dispatch`, `bridge_identity_dispatch`, and `bridge_workspace_dispatch`. It does not load directory persist.

`boundary/impl/structural_trip/check_peer_link_binding.py` fails two shapes: an assignment `name = "site_" + path.stem`, and `spec_from_file_location` or `exec_module` inside a function named `dispatch`. `run_all.py` lists it as `bad_peer_link`. `boundary/test/structural_trip/test_checkers_negative.py` includes that fixture. This audit did not execute that pytest.

## C. Coupling

### C.1 Where a peer load sits

```mermaid
flowchart LR
  login["edge_login_route"]
  link["_link_module"]
  identity["bridge_identity_dispatch"]
  trip["check_peer_link_binding"]
  login --> link
  link -->|"peer path key"| identity
  trip -.->|"forbids site_ plus stem"| link
```

The login adapter binds the connector once, then calls `dispatch` on the bound module. The span index records the `dispatch` line. The checker rejects a stem-keyed module name and rejects `exec_module` inside `dispatch` itself.

### C.2 Debts that stayed open

`edge_static_admin.py` still contains `spaces/console_admin/impl`. `edge_static_console.py` still contains `spaces/console_tenant/impl`. `check_domain_entanglement.py` still requires a `.py` suffix, so those dist constants do not trip.

`spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` is still the only file in that directory.

Copies of `python-google-style/SKILL.md` under many `spaces/<id>/.cursor/skills/` were not scored. `.gitignore` was not scored. Generated Playwright reports were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_011, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.96**

record_011: 0.96. Unchanged.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it did not move:** Digests are 114/114. Caller misses are 0. Wraps are 0. The rebuilt spans still hit each indexed `dispatch` line. Connector-bond rows fell from 122 to 97 because the loader edges were dropped. The two dist constants remain, so the score does not rise.

### D.2 Draft Iteration Autonomy -- **0.85**

record_011: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The rewrite stays `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.82**

record_011: 0.78.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it moved:** A seventh checker fails a stem-keyed `site_` load and a peer `exec` inside `dispatch`. The negative test lists `bad_peer_link`. `run_all.py` runs that checker.

**Gaps:** This audit did not run that pytest. The dist-path blind spot is unchanged: the entanglement regex still requires `.py`. The score stays under 0.85.

### D.4 Mirror and Dummy Compliance -- **0.96**

record_011: 0.96. Unchanged.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it did not move:** 114 of 114 site directories have both impl and test. `spaces/conn_substrate_edge_public/boundary/proto/` is still only `.gitkeep`. The platform alias note and the boundary Compose note stay lawful.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.96**

record_011: 0.96. Unchanged.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it did not move:** 114 of 114 `.trg` files use `[header]` and 12-key rows. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The login `.rg` still cites connector space ids, not `NONE`.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_011: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The dist constants and the `.gitkeep` boundary proto are visible in the tree and in this record.

### Score summary

| Metric | record_011 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.96 | 0.96 | Digests 114/114 and caller misses 0. Loader edges dropped. Dist constants remain. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Rewrite stays `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.78 | 0.82 | Seventh checker rejects stem-keyed loads and `exec` inside `dispatch`. Dist paths still do not trip. |
| Mirror and Dummy Compliance | 0.96 | 0.96 | 114/114 directories exist. Boundary proto is still `.gitkeep`. |
| Skill Dispatch and Schema Hit Rate | 0.96 | 0.96 | Every `.trg` bond classifies. Login rows still cite connector ids. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Peer loads use a path-keyed module name. Indexed `dispatch` lines are exact. Digests match. A checker now rejects the stem-keyed load shape and rejects `exec_module` inside `dispatch`.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- `edge_static_admin.py` still contains `spaces/console_admin/impl`
- `edge_static_console.py` still contains `spaces/console_tenant/impl`
- the entanglement regex does not see a dist path that is not a `.py` file
- `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Stop `edge_static_admin.py` and `edge_static_console.py` from containing `spaces/console_admin/impl` and `spaces/console_tenant/impl`, or extend `check_domain_entanglement.py` so those dist strings trip. Accept: those two impl files do not contain those prefixes, or a fixture with a non-`.py` dist path returns a live error.

2. Replace `spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` with a gate note under `boundary/proto/`, or drop the boundary world if `[[boundary]]` does not require it. Accept: that directory is absent, or it holds a non-empty proto file that is not only `.gitkeep`.
