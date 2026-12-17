# record_014: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_013. Records 001 through 013 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored. No latency win was scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_014` |
| Date | 2026-12-17 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_013 scores 0.94 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| This pass | 0.90 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_013 | This tree |
|------|----------:|----------:|
| `.prg` | 88 | 88 |
| `SPACE_PRG` | 35 | 35 |
| `PLANE_PRG` | 53 | 53 |
| `.rg` / `.trg` pairs | 114 | 116 |
| `[[sites]]` rows | 114 | 116 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 95 | 97 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 34 | 34 |
| `[[intra_plane_edges]]` | 192 | 192 |
| `[header]` `.trg` files | 114 | 116 |
| `source_digest` match | 114/114 | 116/116 |
| Span edges | 427 exact, 0 wrap, 0 miss | 342 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 226 | 233 |
| Connector or space bonds | 97 | 15 |
| Census port bonds | 104 | 94 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 22 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Zero unknown `.trg` bond ids. Console-tenant edges stay 203 exact. The other half is 139 exact. No `.rg` row pairs `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`.

Span window is the record_001 window: the callee token is on `caller_line`, else the line before it, else one or two lines after it.

### B.2 What the SQL sites do now

Two new `ADAPTER` sites sit on the existing compose-runtime plane: `substrate_engine_bind` and `substrate_session_scope`. No new `.prg` was added.

`SQL_ACCESS_ARCHITECTURE.md` names the hot/cold split. That note is on `substrate_compose_runtime.prg` `host_manifests`, next to the site `SKILL.md`. `substrate_engine_bind` owns one `Engine` (`require_shared_engine`, `dispose_engine`). `substrate_session_scope` owns `UnitOfWork` and `adapter_session`. Directory, workspace, and identity credential persist take `uow` and call `adapter_session`. `edge_login_route.py` line 15 imports the engine site. Line 101 imports the session site inside `build_login_router`. Lines 114, 178, and 233 open `SqlAlchemyUnitOfWork` around DB segments. Argon2 stays off that scope in `identity_credential_check.rg`. Login `dispatch` rows stay indexed. Example: `edge_login_route.trg` callee `dispatch`, bond `@S_conn_edge_public_identity`. `bridge_identity_dispatch.trg` now has one edge, `e001`, `LOCAL`, callee `dispatch`.

Eight `[[allowed_imports]]` rows in seven `.rg` files label those in-repo substrate sites `source_kind = "EXTERNAL"` and `bond_id = "NONE"`: `edge_login_route.rg` (engine and session), `edge_items_route.rg`, `edge_users_tenant.rg`, `edge_utils_mail.rg`, `directory_principal_persist.rg`, `workspace_item_persist.rg`, `identity_credential_persist.rg`. The login `.trg` does not index `session_scope` or `require_shared_engine`. Nineteen connector `.rg` files still omit 59 static `import spaces...` stems. `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util`.

`boundary/impl/structural_trip/check_peer_link_binding.py` live mode flags a function-body import of `impl`. The login import on line 101 is that shape. `evaluate_fixture` still only runs `bad_peer_link.toml`. This audit did not execute that pytest.

## C. Coupling

### C.1 Where the session scope sits

```mermaid
flowchart LR
  login["edge_login_route"]
  engine["substrate_engine_bind"]
  scope["substrate_session_scope"]
  identity["bridge_identity_dispatch"]
  login -->|"rg EXTERNAL"| engine
  login -->|"function-body import"| scope
  login -->|"indexed dispatch"| identity
```

The login adapter imports the engine site at module level and the session site inside `build_login_router`. Both rows are `EXTERNAL` / `NONE`. The span index still records `dispatch` into the identity connector. The identity connector `.trg` no longer records the identity peer calls.

### C.2 Debts that stayed open

`edge_static_admin.py` line 13 is still `_ADMIN_DIST_REL = "spaces/console_admin/impl/admin_console/dist"`. `edge_static_console.py` line 13 is still `_TENANT_DIST_REL = "spaces/console_tenant/impl/web_console/dist"`. `check_domain_entanglement.py` still requires a `.py` suffix, so those dist constants do not trip.

`spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` is still the only file in that directory.

Nine files under `impl/substrate/compose_runtime/substrate_phase3e_harness/` are not on `host_manifests`: `substrate_items_db_probe.py`, `_baseline_items_db_probe_worker.py`, `partc_baseline_probe.json`, `partc_baseline_probe.sql.txt`, `partc_engine_diagnose.txt`, `partc_engine_diagnose.sql.txt`, `seg_b_probe.txt`, `seg_c_probe.txt`, `seg_d_probe.txt`. Two alembic revisions, `20260317_0002_item_owner_created_id_idx.py` and `20260317_0003_principal_created_id_idx.py`, are new and were not scored as sites. `uv.lock`, `pyproject.toml`, and the space-local `craft-sql-linear-process` skill copies were not scored. The SQL note forbids a latency-win claim. This record does not score one. Generated Playwright reports were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_013, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.90**

record_013: 0.94.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 116/116. The record_001 window on the edges that remain is 342 exact, 0 wrap, 0 miss. Connector-bond rows fell from 97 to 15. `bridge_identity_dispatch.trg` no longer indexes the identity peer calls. Eight rows call in-repo substrate sites `EXTERNAL`. Nineteen `.rg` files still omit static peers. The two dist constants remain, so the score does not return to 0.94.

### D.2 Draft Iteration Autonomy -- **0.85**

record_013: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The new sites stay `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.82**

record_013: 0.82. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** The seventh checker still has only the `bad_peer_link` fixture. Live mode would see the function-body `impl` import, and that clause has no fixture. The `EXTERNAL` label and the dist-path blind spot do not trip. This audit did not run that pytest.

### D.4 Mirror and Dummy Compliance -- **0.96**

record_013: 0.96. Unchanged.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it did not move:** 116 of 116 site directories have both impl and test, including the two new substrate sites. `spaces/conn_substrate_edge_public/boundary/proto/` is still only `.gitkeep`. The platform alias note and the boundary Compose note stay lawful.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.96**

record_013: 0.96. Unchanged.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it did not move:** 116 of 116 `.trg` files use `[header]` and 12-key rows. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The login `.rg` still cites connector space ids for `dispatch`. The `EXTERNAL` rows are scored under Drift.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_013: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. The SQL note says `AUTHORIZED=0`. Nothing is frozen, so reopen granularity is unexercised. The `EXTERNAL` rows, the dropped connector peer rows, the dist constants, and the `.gitkeep` boundary proto are visible in the tree and in this record.

### Score summary

| Metric | record_013 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.94 | 0.90 | Digests 116/116 and caller misses 0. Connector bonds 97 to 15. Eight rows label in-repo sites `EXTERNAL`. |
| Draft Iteration Autonomy | 0.85 | 0.85 | New sites stay `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.82 | 0.82 | Fixture still covers stem-keyed loads. The function-body import has no fixture. |
| Mirror and Dummy Compliance | 0.96 | 0.96 | 116/116 directories exist. Boundary proto is still `.gitkeep`. |
| Skill Dispatch and Schema Hit Rate | 0.96 | 0.96 | Every `.trg` bond classifies. Login dispatch rows still cite connector ids. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Two substrate sites now own the engine and the request session. Indexed `dispatch` lines that remain are exact. Digests match. Eight `.rg` rows call those in-repo sites `EXTERNAL`. The identity connector `.trg` no longer indexes its peer calls.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- eight `EXTERNAL` rows for `substrate_session_scope` and `substrate_engine_bind`
- `edge_login_route.py` line 101 imports the session site inside `build_login_router`
- connector-bond rows fell from 97 to 15
- nineteen `.rg` files omit 59 static `import spaces...` lines
- `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util`
- `edge_static_admin.py` still contains `spaces/console_admin/impl`
- `edge_static_console.py` still contains `spaces/console_tenant/impl`
- the entanglement regex does not see a dist path that is not a `.py` file
- `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`
- nine harness probe files are not on `host_manifests`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are. No latency win is claimed.

1. Stop labeling `substrate_session_scope` and `substrate_engine_bind` as `EXTERNAL`, and give those child-space uses a lawful bond. Accept: those eight rows are not `source_kind = "EXTERNAL"`, and each names a registered connector, port, or ssot bond.

2. Name each static peer module on the nineteen connector `.rg` `[[allowed_imports]]` tables, and put the dropped peer calls back on the paired `.trg` files. Accept: every `import spaces...` stem in those impl files appears in the paired `.rg`, and `bridge_identity_dispatch.trg` indexes the identity peer calls again.

3. Stop `edge_static_admin.py` and `edge_static_console.py` from containing `spaces/console_admin/impl` and `spaces/console_tenant/impl`, or extend `check_domain_entanglement.py` so those dist strings trip. Accept: those two impl files do not contain those prefixes, or a fixture with a non-`.py` dist path returns a live error.

4. Replace `spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` with a gate note under `boundary/proto/`, or drop the boundary world if `[[boundary]]` does not require it. Accept: that directory is absent, or it holds a non-empty proto file that is not only `.gitkeep`.

5. Register the nine harness probe files on `host_manifests`, or remove them. Accept: each of those nine paths is listed, or the file is absent.
