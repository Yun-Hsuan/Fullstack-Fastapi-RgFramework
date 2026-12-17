# record_015: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_014. Records 001 through 014 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored. No latency win was scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_015` |
| Date | 2026-12-17 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_014 scores 0.90 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| This pass | 0.90 / 0.85 / 0.82 / 0.96 / 0.96 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_014 | This tree |
|------|----------:|----------:|
| `.prg` | 88 | 88 |
| `SPACE_PRG` | 35 | 35 |
| `PLANE_PRG` | 53 | 53 |
| `.rg` / `.trg` pairs | 116 | 116 |
| `[[sites]]` rows | 116 | 116 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 97 | 97 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 34 | 34 |
| `[[intra_plane_edges]]` | 192 | 192 |
| `[header]` `.trg` files | 116 | 116 |
| `source_digest` match | 116/116 | 116/116 |
| Span edges | 342 exact, 0 wrap, 0 miss | 342 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 233 | 233 |
| Connector or space bonds | 15 | 15 |
| Census port bonds | 94 | 94 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 22 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Zero unknown `.trg` bond ids. Console-tenant edges stay 203 exact. The other half is 139 exact. No `.rg` row pairs `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`. Sixty `.trg` files were rewritten. The edge totals did not change.

Span window is the record_001 window: the callee token is on `caller_line`, else the line before it, else one or two lines after it.

### B.2 What the two session disciplines do now

No new site was added. `SQL_ACCESS_ARCHITECTURE.md` splits `A_session_scope` into two disciplines. Class A (`@S_edge_public` hot path) uses one `Depends(get_uow, scope="function")`. `edge_items_route.py` line 71 does that. `edge_users_tenant.py` lines 81, 140, and 222 do that. Class B and all `@S_edge_admin` use a short `SqlAlchemyUnitOfWork` and keep Argon2 outside it. `edge_users_admin.py` line 12 imports the session site at module level. Line 96 opens a short unit of work. `edge_recover_html.py` follows the same short-TX shape.

`EXTERNAL` / `NONE` rows for in-repo substrate sites are now 10, in nine files. Record_014 had 8 rows in seven files. The new rows are `edge_users_admin.rg` and `edge_recover_html.rg`. Each targets `impl/substrate/compose_runtime/substrate_session_scope/`. The prior eight rows are unchanged, including both rows on `edge_login_route.rg`. `edge_login_route.py` line 101 still imports the session site inside `build_login_router`. The login `.trg` still indexes `dispatch` with bond `@S_conn_edge_public_identity`. It does not index `session_scope` or `require_shared_engine`.

`bridge_identity_dispatch.rg` now names `upsert_credential` and `set_password_hash` in the `dispatch` intent. `bridge_identity_dispatch.py` defines them at lines 161 and 173. `[[allowed_imports]]` is still only `LOCAL_SITE`. The paired `.trg` is still one edge: `e001`, caller line 204, callee `dispatch`, bond `LOCAL`. Nineteen connector `.rg` files still omit 59 static `import spaces...` stems. `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util`.

`edge_items_route.trg`, `edge_users_tenant.trg`, `edge_users_admin.trg`, and `edge_recover_html.trg` each have one `LOCAL` edge on the router builder. They do not index `get_uow` or `SqlAlchemyUnitOfWork`.

`test_edge_route_sql_smoke.py` is a new Postgres smoke under the existing login test directory. This audit did not execute it. `check_peer_link_binding.py` was not edited. `evaluate_fixture` still only runs `bad_peer_link.toml`.

## C. Coupling

### C.1 Where the two disciplines sit

```mermaid
flowchart LR
  items["edge_items_route"]
  admin["edge_users_admin"]
  scope["substrate_session_scope"]
  identity["bridge_identity_dispatch"]
  items -->|"scope=function EXTERNAL"| scope
  admin -->|"short UoW EXTERNAL"| scope
  identity -->|"trg LOCAL only"| identity
```

Items and tenant me routes share one function-scoped unit of work. Admin routes open a short unit of work and leave Argon2 outside it. Both call the session site through an `EXTERNAL` row. The identity connector `.trg` still records only its own `dispatch`.

### C.2 Debts that stayed open

`edge_static_admin.py` line 13 is still `_ADMIN_DIST_REL = "spaces/console_admin/impl/admin_console/dist"`. `edge_static_console.py` line 13 is still `_TENANT_DIST_REL = "spaces/console_tenant/impl/web_console/dist"`. `check_domain_entanglement.py` still requires a `.py` suffix, so those dist constants do not trip.

`spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` is still the only file in that directory.

The same nine harness probe files are still not on `host_manifests`: `substrate_items_db_probe.py`, `_baseline_items_db_probe_worker.py`, `partc_baseline_probe.json`, `partc_baseline_probe.sql.txt`, `partc_engine_diagnose.txt`, `partc_engine_diagnose.sql.txt`, `seg_b_probe.txt`, `seg_c_probe.txt`, `seg_d_probe.txt`. The SQL note forbids a latency-win claim. This record does not score one. The new smoke test was not scored as a run. Generated Playwright reports were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it did not move from record_014, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.90**

record_014: 0.90. Unchanged.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it did not move:** Digests are 116/116. The record_001 window is still 342 exact, 0 wrap, 0 miss. Connector bonds stay 15. The two new admin rows are the same `EXTERNAL` class already priced at 0.90, and the span totals did not move, so the score does not fall. Those rows are now 10, the identity peer calls are still unindexed, and the dist constants remain, so the score does not rise.

### D.2 Draft Iteration Autonomy -- **0.85**

record_014: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The rewrite stays `DRAFT` / `PENDING`. The new smoke test was not run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.82**

record_014: 0.82. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** No new checker. The login function-body import still has no fixture. The `EXTERNAL` label and the dist-path blind spot do not trip. This audit did not run that pytest.

### D.4 Mirror and Dummy Compliance -- **0.96**

record_014: 0.96. Unchanged.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it did not move:** 116 of 116 site directories have both impl and test. The new smoke file sits in the existing login test directory. `spaces/conn_substrate_edge_public/boundary/proto/` is still only `.gitkeep`. The platform alias note and the boundary Compose note stay lawful.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.96**

record_014: 0.96. Unchanged.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it did not move:** 116 of 116 `.trg` files use `[header]` and 12-key rows. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The login `.rg` still cites connector space ids for `dispatch`. The `EXTERNAL` rows are scored under Drift.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_014: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. The SQL note still says `AUTHORIZED=0`. Nothing is frozen, so reopen granularity is unexercised. The ten `EXTERNAL` rows, the unindexed identity peers, the dist constants, and the `.gitkeep` boundary proto are visible in the tree and in this record.

### Score summary

| Metric | record_014 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.90 | 0.90 | Digests 116/116 and caller misses 0. Two more `EXTERNAL` rows. Span totals unchanged. |
| Draft Iteration Autonomy | 0.85 | 0.85 | Rewrite stays `DRAFT`. The new smoke test was not run. |
| Boundary Trip Precision | 0.82 | 0.82 | No new checker. Function-body import and dist paths still have no fixture. |
| Mirror and Dummy Compliance | 0.96 | 0.96 | 116/116 directories exist. Smoke file is in the existing login test directory. |
| Skill Dispatch and Schema Hit Rate | 0.96 | 0.96 | Every `.trg` bond classifies. Login dispatch rows still cite connector ids. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Hot-path routes use `scope="function"`. Admin routes use a short unit of work. Indexed edges that remain are exact. Digests match. Ten `.rg` rows still call the in-repo session site `EXTERNAL`. The identity connector `.trg` still records only `dispatch`.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- ten `EXTERNAL` rows for `substrate_session_scope` and `substrate_engine_bind`, now including `edge_users_admin.rg` and `edge_recover_html.rg`
- `get_uow` and `SqlAlchemyUnitOfWork` are not on the route `.trg` files
- `upsert_credential` and `set_password_hash` are named on the `.rg` intent and absent from the `.trg`
- `edge_login_route.py` line 101 imports the session site inside `build_login_router`
- nineteen `.rg` files omit 59 static `import spaces...` lines
- `edge_static_admin.rg` and `edge_static_console.rg` still allow `importlib.util`
- `edge_static_admin.py` still contains `spaces/console_admin/impl`
- `edge_static_console.py` still contains `spaces/console_tenant/impl`
- the entanglement regex does not see a dist path that is not a `.py` file
- `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`
- nine harness probe files are not on `host_manifests`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are. No latency win is claimed.

1. Stop labeling `substrate_session_scope` and `substrate_engine_bind` as `EXTERNAL` on all ten rows, and give those child-space uses a lawful bond. Accept: those ten rows are not `source_kind = "EXTERNAL"`, and each names a registered connector, port, or ssot bond.

2. Index `upsert_credential`, `set_password_hash`, and the other static peer calls on the paired `.trg` files, and name each static peer module on the nineteen connector `.rg` `[[allowed_imports]]` tables. Accept: `bridge_identity_dispatch.trg` indexes those two callees, and every `import spaces...` stem in those impl files appears in the paired `.rg`.

3. Stop `edge_static_admin.py` and `edge_static_console.py` from containing `spaces/console_admin/impl` and `spaces/console_tenant/impl`, or extend `check_domain_entanglement.py` so those dist strings trip. Accept: those two impl files do not contain those prefixes, or a fixture with a non-`.py` dist path returns a live error.

4. Replace `spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` with a gate note under `boundary/proto/`, or drop the boundary world if `[[boundary]]` does not require it. Accept: that directory is absent, or it holds a non-empty proto file that is not only `.gitkeep`.

5. Register the nine harness probe files on `host_manifests`, or remove them. Accept: each of those nine paths is listed, or the file is absent.
