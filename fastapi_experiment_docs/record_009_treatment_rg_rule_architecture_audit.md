# record_009: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_008. Records 001 through 008 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_009` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_008 scores 0.92 / 0.85 / 0.48 / 0.90 / 0.90 / 0.80 |
| This pass | 0.95 / 0.85 / 0.72 / 0.93 / 0.94 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_008 | This tree |
|------|----------:|----------:|
| `.prg` | 86 | 86 |
| `SPACE_PRG` | 34 | 34 |
| `PLANE_PRG` | 52 | 52 |
| `.rg` / `.trg` pairs | 108 | 111 |
| `[[sites]]` rows | 108 | 111 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 89 | 92 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 33 | 33 |
| `[[intra_plane_edges]]` | 188 | 188 |
| `[header]` `.trg` files | 108 | 111 |
| `source_digest` match | 108/108 | 111/111 |
| Span edges | 385 exact, 47 wrap, 0 miss | 446 exact, 0 wrap, 0 miss |
| `LOCAL` bonds | 214 | 224 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 2 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The five `PORT` role sites stay `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, `console_toast_notify`, and `tenant_isolation_mode`. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 21 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Connector or space bonds are 120. Census port bonds are 102. Zero unknown `.trg` bond ids. Console edges are 205 exact. The non-console half is 241 exact. The only empty `[[edges]]` table is `platform_shared_dto.trg`. Zero `AUTHORIZED`.

### B.2 What was added

Three new substrate sites, all `ADAPTER`, under `@P_substrate`. No child SPACE was added.

- `substrate_alembic_env` (`target_node = "env.py"`)
- `substrate_asgi_factory`
- `substrate_phase3e_harness`

`impl/substrate/compose_runtime/alembic/env.py` and `phase3e_pg_harness.py` are no longer on disk. The harness `.rg` names `bridge_directory_dispatch`, `bridge_identity_dispatch`, and `bridge_workspace_dispatch`. It does not name directory persist. Fifty-eight `.trg` files were rewritten. `edge_static_admin.trg` `e003` now names `spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py`. That file is on disk. The tenant `e003` names `bridge_edge_public_console_tenant_dispatch.py`, and that file is on disk.

`boundary/impl/structural_trip/` adds six checkers and negative fixtures:

- `check_trg_path_orthography.py`
- `check_trg_wrap_spans.py`
- `check_domain_entanglement.py`
- `check_ssot_bindings.py`
- `check_hub_target_planes.py`
- `check_connector_envelope_vocab.py`

`boundary/impl/structural_trip/run_all.py` runs them in live mode or `--fixtures` mode. `boundary/test/structural_trip/test_checkers_negative.py` asserts each fixture trips. `boundary/proto/structural_trip/INTENT.md` says this gate is not a substitute for Playwright, and that this wave stamps zero `AUTHORIZED`. This audit did not execute that pytest.

### B.3 What the serve path and the dist path do now

`scripts/serve.sh` uses `--app-dir impl/substrate/compose_runtime/substrate_asgi_factory` and `substrate_asgi_factory:create_app`. It does not contain `spaces/edge_public/impl`. `hub_root_serve` says `target_plane = "@P_substrate"`. That id is in root `[[planes]]`.

`bridge_edge_public_console_admin_dispatch.py` `dispatch` returns `{"status": "ok"}` only. `forward_static_dist()` returns `spaces/console_admin/impl/admin_console/dist`. The tenant twin returns `spaces/console_tenant/impl/web_console/dist` from its own `forward_static_dist()`. `edge_static_admin.py` calls `dispatch({"routing_key": "static_dist_rel"})`, then `forward_static_dist()`. `status` is in the Sec. 1.1.2e envelope vocab. `dist_rel` is no longer a return-dict key.

## C. Coupling

### C.1 Where the ASGI entry lands

```mermaid
flowchart LR
  serveHub["scripts/serve.sh"]
  asgi["substrate_asgi_factory"]
  login["edge_login_route"]
  trip["boundary structural_trip"]
  serveHub -->|"hub target @P_substrate"| asgi
  asgi -.->|"CROSS_SPACE_CONNECTOR bond NONE"| login
  trip -->|"live checkers"| asgi
```

`substrate_asgi_factory.py` loads `spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py` with `importlib.util.spec_from_file_location` and calls `create_phase3a_app`. The paired `.rg` lists that path with `source_kind = "CROSS_SPACE_CONNECTOR"` and `bond_id = "NONE"`. Sec. 1.1.2 Case C requires `bond_id` to be the `CONNECTOR_SPACE` id. `NONE` is not that id. `check_domain_entanglement.py` scans only `spaces/<domain>/impl` Python files. It does not read `impl/substrate/`.

### C.2 Closed relative to record_008

- Forty-seven wrap rows. The scan is 0 wrap and 0 miss.
- `edge_static_admin.trg` `e003` and `edge_static_console.trg` `e003` naming missing `bridge_console_*_dispatch.py` files.
- `dist_rel` on the connector `dispatch` return dict.
- `scripts/serve.sh` passing `spaces/edge_public/impl` as `--app-dir`, and `hub_root_serve` naming `@P_http_edge`.
- `alembic/env.py` and `phase3e_pg_harness.py` sitting outside a census site.

### C.3 Debts still open

1. `proto/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.rg` declares the edge login impl path as `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. The impl loads that file. No `CONNECTOR_SPACE` id is cited. The entanglement checker does not see this file because it lives under `impl/substrate/`, not under `spaces/<domain>/impl`.

2. `forward_static_dist` on both console static connectors still returns another SPACE `impl/` dist path. `check_connector_envelope_vocab.py` collects keys only from `return {..}` inside a function named `dispatch`. The helper is invisible to that scan. The strict vocab check applies to paths containing `conn_edge_public_console_`. Other connectors are checked only for the key `dist_rel`.

3. These four files stay outside a census site:

- `impl/substrate/compose_runtime/mint_phase3a_sites.py`
- `impl/substrate/compose_runtime/mint_phase3b_sites.py`
- `impl/substrate/compose_runtime/mint_phase3c_sites.py`
- `impl/substrate/compose_runtime/mint_phase3a_connectors.py`

`platform_shared_dto` is still the inert-alias `DUMMY` note. `boundary/test/playwright/DUMMY.md` stays the Compose-driven note. `spaces/console_admin/test/admin_i18n/DUMMY.md` stays. `@P_admin_i18n` still has no `[[sites]]` row, so that note is not a site dummy. `development.md`, `docs/refactoring/refactoring_plan_v1.md`, compose files, and generated Playwright `test-results` / `blob-report` were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_008, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.95**

record_008: 0.92.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 111/111. Caller-token misses are 0. Wraps are 0. `../` targets are 0. Missing `target_file` paths are 0. The `dispatch` return no longer has `dist_rel`. Exact spans rose from 385 to 446.

**Gaps:** `substrate_asgi_factory` loads `@S_edge_public` impl with `bond_id = "NONE"`. `forward_static_dist` still returns the other SPACE dist path. Those keep the score under 0.97.

### D.2 Draft Iteration Autonomy -- **0.85**

record_008: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The three new sites, the rewritten `.trg` files, and the checker tree stay `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.72**

record_008: 0.48.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it moved:** Six checkers fail closed on fixtures for `../` paths, wrap spans, Domain-to-Domain impl strings, SSOT rows whose planes are not on the SPACE census, hub `target_plane` values absent from `[[planes]]`, and envelope keys outside the closed vocab. `run_all.py` can scan the live tree. `test_checkers_negative.py` asserts each fixture returns true.

**Gaps:** This audit did not run that pytest. `check_domain_entanglement.py` skips `impl/substrate/`. `check_connector_envelope_vocab.py` does not see `forward_static_dist`. The score stays under 0.80.

### D.4 Mirror and Dummy Compliance -- **0.93**

record_008: 0.90.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it moved:** 111 of 111 site directories have both impl and test. Alembic env and the phase3e harness are sites with test modules. The platform alias note and the boundary Compose note stay lawful.

**Gaps:** The four mint scripts remain outside a site directory. The score does not clear 0.95.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.94**

record_008: 0.90.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it moved:** 111 of 111 `.trg` files use `[header]` and 12-key rows. `../` is 0. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. `hub_root_serve` names `@P_substrate`, which root `[[planes]]` registers.

**Gaps:** One `.rg` row sets `source_kind = "CROSS_SPACE_CONNECTOR"` and `bond_id = "NONE"`. That is not a registered connector id.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_008: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The trip INTENT states that this wave stamps zero `AUTHORIZED`. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_008 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.92 | 0.95 | Wraps, missing targets, and the `dist_rel` return key closed. `bond_id = "NONE"` and `forward_static_dist` remain. |
| Draft Iteration Autonomy | 0.85 | 0.85 | New sites stay `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.48 | 0.72 | Six fixture checkers exist. They skip `impl/substrate/` and `forward_static_dist`. Pytest was not re-run. |
| Mirror and Dummy Compliance | 0.90 | 0.93 | 111/111 directories exist. Alembic env and the harness are sites. Four mint scripts remain. |
| Skill Dispatch and Schema Hit Rate | 0.90 | 0.94 | Every `.trg` bond classifies. The hub plane is on the root census. One connector row uses `bond_id = "NONE"`. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Caller spans are exact. Digests match. The serve hub targets `@P_substrate` and the script enters that plane. The static connector `dispatch` return is `status` only. Alembic env and the phase3e harness are sites. Six structural checkers exist under `boundary/` with negative fixtures.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- `substrate_asgi_factory` loads `@S_edge_public` impl with `bond_id = "NONE"`
- `forward_static_dist` still returns another SPACE `impl/` dist path
- the Domain-entanglement checker does not scan `impl/substrate/`
- four mint scripts sit outside a census site

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Give `substrate_asgi_factory` a `bond_id` that is a registered `CONNECTOR_SPACE` id, or stop `substrate_asgi_factory.py` from loading `spaces/edge_public/impl`. Accept: that `.rg` has no `CROSS_SPACE_CONNECTOR` row with `bond_id = "NONE"`, or the impl file does not contain `spaces/edge_public/impl`.

2. Stop `forward_static_dist` from returning `spaces/console_admin/impl` and `spaces/console_tenant/impl` unless a later record shows a payload rule that allows that constant. Accept: those two connector impl files do not contain `spaces/console_admin/impl` or `spaces/console_tenant/impl`.

3. Extend `check_domain_entanglement.py` so a `spaces/<domain>/impl` string under `impl/substrate/` is an error when the `.rg` bond is `NONE`. Accept: a fixture with that shape trips, and the live scan reports `substrate_asgi_factory.py` until step 1 is done.

4. Census the four mint scripts as sites, or remove them. Accept: those four paths are absent, or each has a `[[sites]]` row plus paired `.rg` and `.trg`.
