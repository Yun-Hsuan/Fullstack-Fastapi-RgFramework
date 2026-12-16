# record_011: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_010. Records 001 through 010 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_011` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_010 scores 0.93 / 0.85 / 0.72 / 0.93 / 0.94 / 0.80 |
| This pass | 0.96 / 0.85 / 0.78 / 0.96 / 0.96 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_010 | This tree |
|------|----------:|----------:|
| `.prg` | 86 | 88 |
| `SPACE_PRG` | 34 | 35 |
| `PLANE_PRG` | 52 | 53 |
| `.rg` / `.trg` pairs | 113 | 114 |
| `[[sites]]` rows | 113 | 114 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 94 | 95 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 33 | 34 |
| `[[intra_plane_edges]]` | 192 | 192 |
| `[header]` `.trg` files | 113 | 114 |
| `source_digest` match | 112/113 | 114/114 |
| Span edges | 446 exact, 0 wrap, 3 miss | 452 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 225 | 226 |
| Connector or space bonds | 120 | 122 |
| Census port bonds | 104 | 104 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The five `PORT` role sites stay `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, `console_toast_notify`, and `tenant_isolation_mode`. Child mix is 11 `DOMAIN`, 1 `SSOT`, 22 `CONNECTOR` (record_010 was 11 `DOMAIN`, 1 `SSOT`, 21 `CONNECTOR`). Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Zero unknown `.trg` bond ids. Console-tenant edges are 203 exact. The other half is 249 exact. The only empty `[[edges]]` table is `platform_shared_dto.trg`. No `.rg` row pairs `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. Zero `AUTHORIZED`.

### B.2 What was added

One new connector site. No Domain site was added.

- `@S_conn_substrate_edge_public`: `bridge_substrate_edge_public_dispatch` (`ADAPTER`)

`substrate_asgi_factory.py` no longer contains `spaces/edge_public/impl`. It loads `spaces/conn_substrate_edge_public/impl/transport/bridge_substrate_edge_public_dispatch/bridge_substrate_edge_public_dispatch.py`. The paired `.rg` row is `source_kind = "CROSS_SPACE_CONNECTOR"` and `bond_id = "@S_conn_substrate_edge_public"`.

The connector `create_asgi_app` loads `edge_login_route.py` and calls `create_phase3a_app`. Its `.rg` cites that path with the same `bond_id`. `dispatch` returns `{"status": "ok"}` and does not return the app. The live routing key is `create_asgi_app`.

### B.3 What closed

- `edge_settings_load.trg` matches `edge_settings_load.py`. Digests are 114/114.
- Caller misses are 0. `admin_shell_boot.trg` `e002` and `notify_mail_send.trg` `e001` / `e002` are no longer misses. Wraps stay 0. `../` stays 0. Missing `target_file` paths stay 0.
- `serve_phase3a_app.py` is not on disk. `load_dotenv` is inlined in `substrate_asgi_factory.py`. The docstring names the old helper. The function reads `.env` with `setdefault`. It does not import that file.
- `forward_static_dist` is gone from both static connectors. Their `dispatch` still returns `{"status": "ok"}`.
- `mint_phase3a_sites.py`, `mint_phase3b_sites.py`, `mint_phase3c_sites.py`, and `mint_phase3a_connectors.py` are not on disk.
- `boundary/impl/structural_trip/check_domain_entanglement.py` walks `impl/substrate/**/*.py` and flags a quoted `spaces/<domain>/impl/*.py` string. `boundary/test/structural_trip/test_checkers_negative.py` asserts `evaluate_fixture_substrate()`. This audit did not execute that pytest.

## C. Coupling

### C.1 Where the ASGI entry lands

```mermaid
flowchart LR
  asgi["substrate_asgi_factory"]
  conn["bridge_substrate_edge_public_dispatch"]
  login["edge_login_route"]
  staticAdmin["edge_static_admin"]
  adminDist["console_admin dist"]
  asgi -->|"bond @S_conn_substrate_edge_public"| conn
  conn -->|"create_asgi_app"| login
  staticAdmin -.->|"hardcoded dist path"| adminDist
```

The factory calls `load_dotenv`, then `_bridge_mod().create_asgi_app`. The connector owns the load of `@S_edge_public` impl. The substrate file does not name that impl path.

### C.2 Debt that moved

`edge_static_admin.py` line 19 sets `_ADMIN_DIST_REL` to `spaces/console_admin/impl/admin_console/dist`. `edge_static_console.py` line 19 sets `_TENANT_DIST_REL` to `spaces/console_tenant/impl/web_console/dist`. Each still calls connector `dispatch({"routing_key": "static_dist_rel"})` and then joins the local constant onto the repo path. The entanglement regex requires a `.py` suffix. Its comment says opaque SPA dist dirs are not AST edges. Those two strings are invisible to the new scan.

`spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` is the only file under that boundary proto directory. It is not a site dummy. The platform alias `DUMMY` note, `boundary/test/playwright/DUMMY.md`, and `spaces/console_admin/test/admin_i18n/DUMMY.md` stay. `@P_admin_i18n` still has no `[[sites]]` row. Generated Playwright `test-results` and `blob-report` were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_010, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.96**

record_010: 0.93.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 114/114. Caller misses are 0. Wraps are 0. `../` targets are 0. The ASGI load goes through `@S_conn_substrate_edge_public` instead of a `bond_id = "NONE"` row and an uncensused dotenv file.

**Gaps:** `edge_static_admin` and `edge_static_console` again embed the other SPACE dist directory. Those two strings keep the score under 0.98.

### D.2 Draft Iteration Autonomy -- **0.85**

record_010: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The new connector stays `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.78**

record_010: 0.72.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it moved:** `check_domain_entanglement.py` now scans `impl/substrate/` for a Domain `impl/*.py` string. `test_checkers_negative.py` asserts the substrate fixture trips.

**Gaps:** This audit did not run that pytest. The regex requires `.py`, so the two dist constants do not trip. The score stays under 0.80.

### D.4 Mirror and Dummy Compliance -- **0.96**

record_010: 0.93.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 114 of 114 site directories have both impl and test. The four mint scripts and `serve_phase3a_app.py` are gone. The platform alias note and the boundary Compose note stay lawful.

**Gaps:** `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`. The score does not clear 0.98.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.96**

record_010: 0.94.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** 114 of 114 `.trg` files use `[header]` and 12-key rows. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The ASGI `.rg` cites `@S_conn_substrate_edge_public` instead of `NONE`.

**Gaps:** The two dist path strings are impl constants, not a new contract key. They are the reason the score does not clear 0.98.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_010: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The dist-path debt and the `.gitkeep` boundary proto are visible in the tree and in this record.

### Score summary

| Metric | record_010 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.93 | 0.96 | Digests 114/114 and caller misses 0. ASGI uses a real connector id. Two dist constants remain. |
| Draft Iteration Autonomy | 0.85 | 0.85 | New connector stays `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.72 | 0.78 | Substrate scan and fixture exist. The `.py`-only pattern misses the dist constants. Pytest was not re-run. |
| Mirror and Dummy Compliance | 0.93 | 0.96 | 114/114 directories exist. Mint scripts and `serve_phase3a_app.py` are gone. One boundary proto is `.gitkeep`. |
| Skill Dispatch and Schema Hit Rate | 0.94 | 0.96 | Every `.trg` bond classifies. The ASGI row cites `@S_conn_substrate_edge_public`. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Digests match. Caller spans are exact. The serve factory enters `@S_edge_public` through `@S_conn_substrate_edge_public`. The uncensused dotenv file and the four mint scripts are gone. The entanglement checker reads `impl/substrate/`.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- `edge_static_admin.py` embeds `spaces/console_admin/impl/admin_console/dist`
- `edge_static_console.py` embeds `spaces/console_tenant/impl/web_console/dist`
- the entanglement regex does not see a dist path that is not a `.py` file
- `spaces/conn_substrate_edge_public/boundary/proto/` contains only `.gitkeep`

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Stop `edge_static_admin.py` and `edge_static_console.py` from containing `spaces/console_admin/impl` and `spaces/console_tenant/impl`, or extend `check_domain_entanglement.py` so those dist strings trip. Accept: those two impl files do not contain those prefixes, or a fixture with a non-`.py` dist path returns a live error.

2. Replace `spaces/conn_substrate_edge_public/boundary/proto/.gitkeep` with a gate note under `boundary/proto/`, or drop the boundary world if `[[boundary]]` does not require it. Accept: that directory is absent, or it holds a non-empty proto file that is not only `.gitkeep`.
