# record_010: treatment_rg rule-architecture audit

English experiment record. Independent recount of `fastapi_treatment_rg` after the draft batch that followed record_009. Records 001 through 009 are not rewritten. No treatment `proto/` / `impl/` / `test/` / `boundary/` changes in this pass. No `AUTHORIZED` stamp. Pytest was not re-run. Baseline HTTP parity was not scored.

## A. Metadata

| Field | Value |
|-------|-------|
| Record id | `record_010` |
| Date | 2026-12-16 |
| Treatment path | `fastapi_treatment_rg/` |
| Metric definitions | record_001 E.1-E.6 |
| Comparison baseline | record_009 scores 0.95 / 0.85 / 0.72 / 0.93 / 0.94 / 0.80 |
| This pass | 0.93 / 0.85 / 0.72 / 0.93 / 0.94 / 0.80 |
| Living law | `.cursor/rules/rg-01-supreme-invariants.mdc`, `.cursor/rules/rg-02-constitutional-norms.mdc`, `.cursor/rules/rg-03-delegation-and-lifecycle.mdc` |
| Part 3 skills | `rg-shared-gate-and-lawpack`, `rg-prg-paradigm`, `rg-rg-paradigm`, `rg-trg-paradigm` |
| Not law | `docs/rfc/` was not loaded as law |
| Contract state | Every `.prg` and `.rg` is `state = "DRAFT"`, `human_audit = "PENDING"`. Zero `AUTHORIZED`. Zero `FRACTURE_VERIFY`. |
| Tests | Not re-executed |

## B. Inventory delta

### B.1 Counts

| Item | record_009 | This tree |
|------|----------:|----------:|
| `.prg` | 86 | 86 |
| `SPACE_PRG` | 34 | 34 |
| `PLANE_PRG` | 52 | 52 |
| `.rg` / `.trg` pairs | 111 | 113 |
| `[[sites]]` rows | 111 | 113 |
| `DOMAIN_CORE` | 14 | 14 |
| `ADAPTER` | 92 | 94 |
| `PORT` role | 5 | 5 |
| `[[child_spaces]]` | 33 | 33 |
| `[[intra_plane_edges]]` | 188 | 192 |
| `[header]` `.trg` files | 111 | 113 |
| `source_digest` match | 111/111 | 112/113 |
| Span edges | 446 exact, 0 wrap, 0 miss | 446 exact, 0 wrap, 3 miss |
| `LOCAL` bonds | 224 | 225 |
| Census port bonds | 102 | 104 |
| `../` in `target_file` | 0 | 0 |
| Missing `target_file` paths | 0 | 0 |
| Impl Python over 800 LOC | 0 | 0 |

`prg_kind` outside `{SPACE_PRG, PLANE_PRG}`: none. Roles outside `{DOMAIN_CORE, PORT, ADAPTER}`: none. The five `PORT` role sites stay `platform_shared_dto`, `console_style_merge`, `console_i18n_resolve`, `console_toast_notify`, and `tenant_isolation_mode`. Child mix stays 11 `DOMAIN`, 1 `SSOT`, 21 `CONNECTOR`. Root `[[planes]]` is still only `@P_substrate`. Root `[[ssot_bindings]]` is still absent. `PENDING_IMPL` is 0. Zero rows lack a 12-key set. Zero `bond_id = "UNDECLARED"`. Connector or space bonds stay 120. Zero unknown `.trg` bond ids. Console-tenant edges are 204 exact. The other half is 242 exact and 3 miss. The only empty `[[edges]]` table is `platform_shared_dto.trg`. The one digest mismatch is `edge_settings_load.trg` against `edge_settings_load.py`. Zero `AUTHORIZED`.

### B.2 What was added

Two new `@S_console_admin` `ADAPTER` sites. No child SPACE was added. Each has an export test.

- `admin_appearance_menu`
- `admin_theme_provider`

`admin_theme_provider.test.ts` imports `ThemeProvider`, `useTheme`, and `THEME_STORAGE_KEY`, and expects that key to equal `"vite-ui-theme"`.

Playwright gained `sign-up.spec.ts`, `reset-password.spec.ts`, and `user-settings.spec.ts`. Those are product browser specs under `boundary/impl/playwright/`. They were not scored. They do not fail a stale digest, a moved caller line, or `bond_id = "NONE"`.

### B.3 Three caller misses

`admin_shell_boot.trg` `e002` names `ThemeProvider` on caller line 75. That line is `{ client: queryClient }`. `React.createElement(ThemeProvider` is on line 84 of `admin_shell_boot.ts`.

`notify_mail_send.trg` `e001` names `send_mail` on caller line 23. That line is `return _DEFAULT_SINK` inside `get_default_sink`. `def send_mail` starts at line 41 of `notify_mail_send.py`.

`notify_mail_send.trg` `e002` names `build_new_account_email` on caller line 39. That line is blank. `def send_mail` starts at line 41.

## C. Coupling

### C.1 Where the new loads sit

```mermaid
flowchart LR
  asgi["substrate_asgi_factory"]
  login["edge_login_route"]
  dotenv["serve_phase3a_app"]
  shell["admin_shell_boot"]
  theme["admin_theme_provider"]
  asgi -.->|"bond NONE"| login
  asgi -.->|"uncensused load"| dotenv
  shell -.->|"e002 misses ThemeProvider"| theme
```

`substrate_asgi_factory.py` still loads `spaces/edge_public/impl/http_edge/tenant_surface/edge_login_route/edge_login_route.py`. The paired `.rg` still marks that path `source_kind = "CROSS_SPACE_CONNECTOR"` and `bond_id = "NONE"`. The same file now also loads `impl/substrate/compose_runtime/serve_phase3a_app.py` with `importlib` and calls `load_dotenv`. That helper is still not a census site. The `.rg` does not list it.

`forward_static_dist` on `bridge_edge_public_console_admin_dispatch.py` still returns `spaces/console_admin/impl/admin_console/dist`. The tenant twin still returns `spaces/console_tenant/impl/web_console/dist`. `dispatch` on both still returns `{"status": "ok"}` only. `check_domain_entanglement.py` still scans `spaces/<domain>/impl` and does not read `impl/substrate/`.

### C.2 Closed relative to record_009

Nothing in the record_009 open list was closed. `../` stays 0. Missing `target_file` paths stay 0. Wraps stay 0. `dispatch` still does not return `dist_rel`.

### C.3 Debts still open

1. `proto/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.rg` still declares the edge login impl path as `CROSS_SPACE_CONNECTOR` with `bond_id = "NONE"`. Sec. 1.1.2 Case C requires `bond_id` to be the `CONNECTOR_SPACE` id.

2. `forward_static_dist` on both static connectors still returns another SPACE `impl/` dist path. The envelope checker still reads only `return {..}` inside `dispatch`.

3. `check_domain_entanglement.py` still does not scan `impl/substrate/`, so it does not see the ASGI load.

4. These four files stay outside a census site:

- `impl/substrate/compose_runtime/mint_phase3a_sites.py`
- `impl/substrate/compose_runtime/mint_phase3b_sites.py`
- `impl/substrate/compose_runtime/mint_phase3c_sites.py`
- `impl/substrate/compose_runtime/mint_phase3a_connectors.py`

5. Added in this batch: `edge_settings_load.trg` digest does not match the impl bytes. The three caller misses in section B.3. `substrate_asgi_factory.py` loads uncensused `serve_phase3a_app.py`.

The platform alias `DUMMY` note, `boundary/test/playwright/DUMMY.md`, and `spaces/console_admin/test/admin_i18n/DUMMY.md` stay. `@P_admin_i18n` still has no `[[sites]]` row. `development.md`, compose files, and generated Playwright `test-results` / `blob-report` were not scored. Pytest was not re-run.

## D. Six experiment metrics

Definitions are the record_001 E.1-E.6 definitions. Each subsection records the score, why it moved from record_009, the evidence, and the gap.

### D.1 Contract-to-Impl Drift -- **0.93**

record_009: 0.95.

**Definition:** Degree to which `impl/` symbols, imports, and call edges stay inside the contract union (owning `PLANE_PRG` `[[sites]]` plus paired `.rg` plus `.trg`).

**Why it moved:** Digests are 112/113. Exact spans stay 446, and 3 caller tokens miss. The `NONE` bond and `forward_static_dist` remain. The factory now also loads `serve_phase3a_app.py`, which is not a site and is not on the `.rg`.

**What stayed inside the index:** The two new admin sites have census rows, paired contracts, impl, and tests. `admin_theme_provider` is the callee the shell span misses. Zero wraps. Zero `../`. Zero missing target paths.

### D.2 Draft Iteration Autonomy -- **0.85**

record_009: 0.85. Unchanged.

**Definition:** Ability of `A_draft` to iterate census, `.rg`, `.trg`, `impl/`, and `test/` without forging `AUTHORIZED`.

**Why it did not move:** The two new sites stay `DRAFT` / `PENDING`. Pytest was not re-run, so the score stays at the record_001 0.85 anchor and does not go above it.

### D.3 Boundary Trip Precision -- **0.72**

record_009: 0.72. Unchanged.

**Definition:** How reliably illegal edges (Domain-to-Domain import, missing connector, SSOT misuse, Domain business at the Branch root) are caught as hard failures rather than a successful run.

**Why it did not move:** The six checkers did not gain a scan of `impl/substrate/`, a stale digest, or a caller line that moved. Playwright signup, reset, and user-settings specs do not fail those rows. This audit did not run the checker pytest.

### D.4 Mirror and Dummy Compliance -- **0.93**

record_009: 0.93. Unchanged.

**Definition:** Work-trinity path isomorphism, and candid `DUMMY` placeholders only for pure or declarative sites. Real tests where executable `DOMAIN_CORE` or `ADAPTER` logic exists.

**Why it did not move:** 113 of 113 site directories have both impl and test. The two new admin sites have export tests. The four mint scripts remain outside a site, so the score does not clear 0.95. The platform alias note and the boundary Compose note stay lawful.

### D.5 Skill Dispatch and Schema Hit Rate -- **0.94**

record_009: 0.94. Unchanged.

**Definition:** Whether authoring followed Part 3 skills and schemas (`SPACE_PRG`, `PLANE_PRG` sections 0-6, `.rg` / `.trg` shapes) without unregistered syntax.

**Why it did not move:** 113 of 113 `.trg` files use `[header]` and 12-key rows. `../` is 0. Every `.trg` `bond_id` classifies as `LOCAL`, a census port id, or a connector / space id. The `.rg` row with `CROSS_SPACE_CONNECTOR` and `bond_id = "NONE"` is still the gap. A stale digest is a drift miss, not a new key.

### D.6 Tier 0 Audit and Reopen Friction -- **0.80**

record_009: 0.80. Unchanged.

**Definition:** Clarity of the `DRAFT` versus `AUTHORIZED` boundary, human review surface (`.prg` / `.rg`, not `.trg`), and reopen expectations.

**Why it did not move:** No forged `AUTHORIZED`. `human_audit` is `PENDING` on every `.rg`. Nothing is frozen, so reopen granularity is unexercised. The debts in section C are visible in the tree and in this record.

### Score summary

| Metric | record_009 | This pass | Why it moved |
|--------|----------:|----------:|--------------|
| Contract-to-Impl Drift | 0.95 | 0.93 | One stale digest, three caller misses, and an uncensused dotenv load. Exact spans stay 446. |
| Draft Iteration Autonomy | 0.85 | 0.85 | New sites stay `DRAFT`. Pytest was not re-run. |
| Boundary Trip Precision | 0.72 | 0.72 | Checkers did not gain coverage of the new misses. Pytest was not re-run. |
| Mirror and Dummy Compliance | 0.93 | 0.93 | 113/113 directories exist. Four mint scripts remain. |
| Skill Dispatch and Schema Hit Rate | 0.94 | 0.94 | Every `.trg` is `[header]`. The `bond_id = "NONE"` row remains. |
| Tier 0 Audit and Reopen Friction | 0.80 | 0.80 | Still DRAFT / PENDING. No forged AUTHORIZED. |

## E. Verdict

Two admin theme sites are censused and tested. Span shape stays `[header]` with zero wraps and zero `../`. One digest is stale. Three caller lines no longer hold the callee token. The ASGI factory still loads edge login with `bond_id = "NONE"`, and it now also loads `serve_phase3a_app.py`.

`AUTHORIZED` and handoff may not proceed. Further DRAFT work may continue only with these debts left open:

- `edge_settings_load.trg` digest does not match the impl
- `admin_shell_boot.trg` `e002` misses `ThemeProvider`
- `notify_mail_send.trg` `e001` and `e002` miss `send_mail` and `build_new_account_email`
- `substrate_asgi_factory` loads `@S_edge_public` impl with `bond_id = "NONE"` and loads uncensused `serve_phase3a_app.py`
- `forward_static_dist` still returns another SPACE `impl/` dist path
- the Domain-entanglement checker does not scan `impl/substrate/`
- four mint scripts sit outside a census site

## F. Residual knife (not executed)

No file under `fastapi_treatment_rg` was written by this record. Order for a later knife is Sec. 2.1: census and `.rg`, then `.trg`, then `impl/`, then `test/`. Baseline HTTP semantics stay as they are.

1. Rebuild `edge_settings_load.trg` so `source_digest` is `sha256:` of `edge_settings_load.py`. Accept: that pair matches.

2. Point `admin_shell_boot.trg` `e002` at the line that contains `ThemeProvider` (line 84 in this tree). Point `notify_mail_send.trg` `e001` at `def send_mail` and `e002` at the line that contains `build_new_account_email`. Recompute those digests if the impl bytes are the source of the digest. Accept: those three rows are exact.

3. Stop `substrate_asgi_factory.py` from loading `serve_phase3a_app.py` unless that helper is a census site with a paired `.rg` row. Keep the record_009 repair for the login path: a real `CONNECTOR_SPACE` `bond_id`, or no `spaces/edge_public/impl` string. Accept: the factory impl does not contain `serve_phase3a_app.py` unless the `.rg` names that path, and it has no `CROSS_SPACE_CONNECTOR` row with `bond_id = "NONE"`.

4. Stop `forward_static_dist` from returning `spaces/console_admin/impl` and `spaces/console_tenant/impl`. Extend `check_domain_entanglement.py` so an `impl/substrate/` load of `spaces/<domain>/impl` with `bond_id = "NONE"` trips. Census the four mint scripts or remove them. Accept: those two connector files do not contain those dist strings, a fixture of the substrate load trips, and the four mint paths are absent or each has a site trinity.
