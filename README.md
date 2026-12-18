# Deterministic State-Space Regularization: Full Stack FastAPI Instantiation & Evaluation Artifacts

This repository archives the refactored Full Stack FastAPI implementation, architectural specifications, and reproducible evaluation artifacts for the I/O-bound web-service case study in:

> **Deterministic State-Space Regularization for Autonomous Coding: Action-Space Limits, Architectural Control, and a Feasibility Instantiation**  
> Yun-Hsuan Chou (2026)

*(For the companion compute-bound C++/Cytnx tensor-network case study, see [`Cytnx-RgFramework`](https://github.com/Yun-Hsuan/Cytnx-RgFramework).)*

---

## 1. Case Study Role, Upstream Baseline & Scope

This instantiation evaluates whether strict modular state-space regularization ($\mathcal{H}_i$, $\mathcal{B}_{\text{space}} \cap \mathcal{B}_{\text{time}}$) remains viable in an **I/O-bound Full Stack FastAPI web service** (HTTP edge, auth, CRUD, dual consoles, Postgres, email). It complements the compute-bound Cytnx study; selecting a web template tests architectural generalization across request/response workloads and does **not** claim a mathematical isomorphism with the paper's tensor-network factorization analogy.

The upstream baseline is the [Full Stack FastAPI Template](https://github.com/fastapi/full-stack-fastapi-template) preserved read-only under `fastapi_baseline_snapshot/` (MIT; Copyright 2019 Sebastián Ramírez).

To keep claims aligned with empirical evidence, **implementation scope** is separated from **evaluation scope**:

* **Implementation Scope (`fastapi_treatment_rg/`):** A from-scratch architectural reimplementation under a Branch `SPACE` census (`Space > child SPACE / Plane > Site`) with explicit contracts (`.prg` / `.rg` / `.trg`), work trinity mirrors (`proto/` | `impl/` | `test/`), and an independent hard-acceptance companion (`boundary/`). Local runbook: [`fastapi_treatment_rg/development.md`](fastapi_treatment_rg/development.md). Contracts remain `state = DRAFT` / `human_audit = PENDING` (not an `AUTHORIZED` freeze).
* **Dynamic Evaluation Scope (`api_perf_pack`):** A 21-route HTTP latency catalog (serial samples + `hey` blast) comparing baseline against three treatment labels. The primary archived headline compare is Wave5 under [`fastapi_experiment_tools/api_perf_pack/out/archive/wave5/compare.md`](fastapi_experiment_tools/api_perf_pack/out/archive/wave5/compare.md).

`fastapi_control_plain/` and `rust_treatment_rg/` remain on the local workspace only. They are omitted from this published tree and are not the Wave5 subject.

---

## 2. Headline Empirical Findings

Full protocol details, control variables, all 14 four-way fair serial rows, and blast tables are archived in [`fastapi_experiment_tools/api_perf_pack/out/archive/wave5/compare.md`](fastapi_experiment_tools/api_perf_pack/out/archive/wave5/compare.md) (with same-wave source runs archived under `out/archive/wave4/`).

* **Measurement Protocol (Wave5):** Only `treatment-head` (`b3d26ae9`) was remounted in Wave5; `baseline`, `treatment-record-011`, and `treatment-hot-cold` cells are verbatim Wave4 JSON pastes (not a four-way remount). Defaults: `warmup=30`, `serial_samples=300`, `hey -z 10s -c 20`. A four-way fair row requires `error_count = 0` across all four labels (**14 of 21** catalog routes).
* **Cryptographic Control Alignment:** `baseline` and `treatment-head` both use `pwdlib` (Argon2+Bcrypt), whereas historical snapshots `treatment-record-011` and `treatment-hot-cold` used `pbkdf2_hmac` (120,000 iterations). The four password-hashing routes (`login_access_token`, `users_signup`, `users_me_password`, `users_create`) are flagged `NON_ALIGNED` and are **never claimed as optimization wins**.

**Representative Non-Cryptographic Serial Latency (`serial_p50`, ms; all errors `0`):**

| Route ID | `baseline` | `record-011` | `hot-cold` | `head` |
| :--- | :---: | :---: | :---: | :---: |
| `items_create` | `6.346` | `11.462` | `7.378` | `5.134` |
| `items_update` | `6.177` | `12.253` | `8.465` | `5.051` |
| `items_delete` | `5.845` | `11.771` | `7.486` | `5.389` |
| `users_me_delete` | `7.416` | `14.245` | `9.341` | `8.497` |
| `users_delete` | `8.15` | `23.265` | `13.319` | `9.89` |

**20-Concurrency Blast Evolution (Non-Cryptographic Routes; `hey -z 10s -c 20`):**

| Route ID | `blast_p50` (ms, `base \| rec-011 \| hot-cold \| head`) | `approx_rps` (`base \| head`) | Errors (`base \| rec-011 \| hot-cold \| head`) |
| :--- | :---: | :---: | :---: |
| `items_list` | `86.8 \| dirty \| 107.5 \| 86.3` | `228.4 \| 221.9` | `0 \| 293 \| 0 \| 0` |
| `items_get` | `54.4 \| dirty \| 68.1 \| 54.2` | `364.2 \| 365.0` | `0 \| 376 \| 0 \| 0` |
| `users_me_get` | `44.6 \| dirty \| 39.8 \| 43.8` | `444.7 \| 453.1` | `0 \| 482 \| 0 \| 0` |
| `users_list` | `172.2 \| dirty \| 138.2 \| 97.3` | `116.9 \| 201.1` | `0 \| 221 \| 0 \| 0` |
| `users_get` | `56.9 \| dirty \| dirty \| 67.0` | `348.9 \| 297.0` | `0 \| 1118 \| 304 \| 0` |

* **Zero Errors Across All Valid Endpoints (`treatment-head`):** While early fragmented snapshots suffered severe concurrency errors (`record-011` failed on all 6 blast routes; `hot-cold` failed on `users_get`), `treatment-head` achieves `0` errors across all 20 valid catalog routes. *(The remaining route, `password_recovery_html`, exhibits an identical `331`-error harness/header fault across all four subjects, including baseline, and is preserved transparently in the archive.)*
* **No Architectural Fragmentation Tax:** Across the 11 four-way fair non-cryptographic serial routes, `treatment-head` records lower `serial_p50` than baseline on 7 routes and higher on 4; under 20-way concurrency, it matches or outperforms baseline `blast_p50` on 4 of 5 non-cryptographic routes (`items_list`, `items_get`, `users_me_get`, `users_list`).
* **Unproven Scope & No Unscoped Speedup Claim:** `items_*` session multiplicity versus baseline was not instrumented in the Wave5 HTTP pack (no SQL echo). Cryptographic routes on `head` sit at baseline scale (`login_access_token` blast `413.7 ms` vs. `410.6 ms`), confirming Argon2+Bcrypt alignment rather than an optimization win.
* **Session and SQL probe:** [`fastapi_experiment_tools/api_perf_pack/probe_session_discipline/`](fastapi_experiment_tools/api_perf_pack/probe_session_discipline/) measures Engine checkouts and SQL for selected routes. Published summaries are under [`fastapi_experiment_tools/api_perf_pack/out/archive/probe_session_discipline/`](fastapi_experiment_tools/api_perf_pack/out/archive/probe_session_discipline/). Phase 1 on treatment-head records `users_get` at `checkouts_per_request = 2.0000` (two principal SELECTs per GET) and a 20-way blast where `checkout_delta` equals `checkin_delta` (`5082`). The same phase records `users_me_delete` at `mean_checkouts_per_delete = 1.0`. Phase 2A records one commit per delete on head (`commit_count` mean `1.0` on both delete routes) against hot-cold means of `2.0` (`users_me_delete`) and `3.0` (`users_delete`). Raw logs under `out/probe_session_discipline/` stay gitignored.

---

## 3. Paper-to-Artifact Mapping

| Paper Section / Artifact | Description | Path in Repository |
| :--- | :--- | :--- |
| **Sec. III ($\mathcal{H}_i$ Topology & Specs)** | Branch SPACE census, RFC 2.0 constitution, agent rules/skills | `fastapi_treatment_rg/proto/root_space_bind.prg`, `fastapi_treatment_rg/docs/rfc/v2.0/`, `fastapi_treatment_rg/.cursor/rules/`, `fastapi_treatment_rg/.cursor/skills/` |
| **Sec. III ($\mathcal{B}_{\text{space}}$ Verification)** | Hard-acceptance companion and structural trip; work trinity mirrors | `fastapi_treatment_rg/boundary/`, per-child `proto/` \| `impl/` \| `test/` |
| **Sec. IV–V (Request Catalog & Operator)** | 21-route latency pack, operator notes, runners | `fastapi_experiment_tools/api_perf_pack/OPERATOR.md`, `fastapi_experiment_tools/api_perf_pack/run_pack.py` |
| **Sec. V (Main Comparison Archive)** | Wave5 four-label compare; baseline, record-011, and hot-cold cells are Wave4 JSON pastes | `fastapi_experiment_tools/api_perf_pack/out/archive/wave5/`, source runs in `fastapi_experiment_tools/api_perf_pack/out/archive/wave4/` |
| **Sec. V ($\mathcal{B}_{\text{time}}$ Session / SQL Probe)** | Checkout and SQL echo runners; published Phase 1 and Phase 2A summaries. Raw logs under `out/probe_session_discipline/` stay gitignored | `fastapi_experiment_tools/api_perf_pack/probe_session_discipline/`, `fastapi_experiment_tools/api_perf_pack/out/archive/probe_session_discipline/` |
| **Sec. V (Architectural Audit Records)** | Numbered rule/architecture audit trail | `fastapi_experiment_docs/record_001_*.md` … `record_015_*.md` |
| **Local Runbook** | Host uv/bun, Compose db/mailpit, serve, consoles | `fastapi_treatment_rg/development.md` |
| **Workspace Guardrails** | Layout guardrails | [`AGENTS.md`](AGENTS.md) |

---

## 4. Repository Structure & Treatment Topology

### 4.1 Top-Level Workspace Layout

The project root is the git root. Published groups:

```text
.
├── fastapi_baseline_snapshot/     # Frozen Full Stack FastAPI Template (read-only reference)
├── fastapi_treatment_rg/          # Treatment: RFC 2.0 contracts + from-scratch FastAPI stack
├── fastapi_experiment_docs/       # Numbered architectural / comparison audit records
├── fastapi_experiment_tools/      # Measurement packs (api_perf_pack) and archives
├── AGENTS.md                      # Layout guardrails
└── README.md                      # This paper-artifact index
```

`fastapi_control_plain/` and `rust_treatment_rg/` remain local-only and are not in this published tree.

Open a group directory as the workspace when implementing inside that group. Do not copy trees across groups. Baseline is read-only. See [`AGENTS.md`](AGENTS.md).

Baseline GitHub Actions under `fastapi_baseline_snapshot/.github/workflows` are inactive in the subdirectory by design.

### 4.2 Branch-SPACE Topology & Layered Inventory (`fastapi_treatment_rg/`)

`fastapi_treatment_rg/` is a **Branch SPACE** governed by `proto/root_space_bind.prg`, organizing **1 root substrate plane (`@P_substrate`)**, **1 decoupled acceptance boundary (`@B_root`)**, **34 child SPACES** (11 DOMAIN, 1 SSOT, 22 CONNECTOR), and **116 paired `.rg`/`.trg` site contracts**. Every registered unit mirrors a strict work trinity (`proto/` | `impl/` | `test/`), while hard-acceptance verification lives under an independent `boundary/` tree outside that mirror.

```text
fastapi_treatment_rg/
├── proto/root_space_bind.prg        # Branch SPACE census binding @P_substrate, @B_root & 34 child spaces
├── proto/substrate/                 # @P_substrate (substrate_build_entry.prg)
│   └── {pkg_python, pkg_js, compose_runtime, ci_gate, host_toolchain}/
├── impl/substrate/, test/substrate/ # 1-to-1 mirror of @P_substrate
├── boundary/                        # @B_root independent hard-acceptance companion
├── spaces/                          # 34 child SPACES; each mirrors proto/ | impl/ | test/ + boundary/
│   ├── {console_tenant, console_admin}/             # Frontend UI consoles (2 DOMAIN)
│   ├── {edge_public, edge_admin}/                   # Public & Admin HTTP edges (2 DOMAIN)
│   ├── {identity, directory, access, notify,        # Core business domains (7 DOMAIN)
│   │    workspace, audit, tenant}/
│   ├── platform_types/                              # Inert shared schemas (1 SSOT)
│   └── conn_<src>_<dst>/  (×22)                     # 1-to-1 connectors (each owns proto|impl|test/transport/)
├── compose.yml, pyproject.toml, package.json, scripts/, development.md
├── .cursor/rules/, .cursor/skills/                  # Declarative agent guidance (non-enforcement)
└── docs/rfc/v2.0/, docs/README.md
```

| Architectural Layer | Child Spaces & Registered Planes | Count | Role & Boundary Discipline |
| :--- | :--- | :---: | :--- |
| Root Substrate | `@P_substrate` (`pkg_python`, `pkg_js`, `compose_runtime`, `ci_gate`, `host_toolchain`) | 1 plane | Thin `DELEGATE_HUB` / `INERT_META` entry points (ASGI factory, Compose, pinned uv/bun, CI hubs) |
| Hard Acceptance | `@B_root` (`boundary/`) + child `boundary/` companions | Independent | Structural-trip and acceptance verification decoupled from internal site test mirrors |
| Frontend Consoles | `@S_console_tenant` (`@P_web_console`, `@P_console_i18n`), `@S_console_admin` (`@P_admin_console`, `@P_admin_i18n`) | 2 DOMAIN | Tenant Vite console and Admin Users UI surfaces (excluded from backend blast benchmarks) |
| HTTP Edge Adapters | `@S_edge_public` (`@P_http_edge`), `@S_edge_admin` (`@P_http_admin`) | 2 DOMAIN | Separates public/tenant HTTP routes from privileged admin HTTP ingress |
| Core Business Domains | `@S_identity` (`@P_authn_core`), `@S_directory` (`@P_principal_dir`), `@S_access` (`@P_authz_policy`), `@S_notify` (`@P_outbound_msg`), `@S_workspace` (`@P_item_resource`), `@S_audit` (`@P_authn_trail`), `@S_tenant` (`@P_tenant_registry`) | 7 DOMAIN | Isolated state-bearing and policy domains; no direct cross-domain imports |
| Shared Schema SSOT | `@S_platform_types` (`@P_shared_types`) | 1 SSOT | Inert shared data types and value schemas; zero behavioral coupling |
| 1-to-1 Connectors (`spaces/conn_*`) | Substrate → Edge (1): `conn_substrate_edge_public`; Public Edge → Domains/Consoles/Admin (8): `conn_edge_public_{identity,directory,access,workspace,notify,edge_admin,console_tenant,console_admin}`; Admin Edge → Domains (6): `conn_edge_admin_{identity,directory,access,notify,workspace,tenant}`; Domain ↔ Domain (7): `conn_identity_{directory,access,notify,audit}`, `conn_directory_access`, `conn_workspace_access`, `conn_tenant_directory` | 22 CONNECTOR | Point-to-point `transport/` adapters mediating every cross-space call; forbids any shared global bus |

On the benchmarked HTTP hot paths, requests enter via `@P_substrate` $\to$ `conn_substrate_edge_public` $\to$ `@S_edge_public` (or across `conn_edge_public_edge_admin` into `@S_edge_admin`), and reach core domains exclusively through their registered 1-to-1 `conn_*` adapters.

### 4.3 Implemented Product Surface & Scope Boundaries

Runnable Local stack (API + dual consoles), documented in [`fastapi_treatment_rg/development.md`](fastapi_treatment_rg/development.md):

* **API:** `./scripts/serve.sh` → treatment ASGI factory (`impl.substrate...substrate_asgi_factory:create_app`), not baseline `fastapi dev app/main.py`.
* **Routes exercised by the latency pack:** login (`/login/access-token`, test-token), password recovery/reset, `/users` (me + admin), `/items` CRUD, utils email.
* **Frontend:** tenant Vite console and admin Users surface via project bun (`./scripts/bun run dev`); ports and same-origin notes in `development.md`.
* **Ops:** Docker Compose for Postgres + Mailpit; Alembic/prestart trampolines; project-pinned `uv` / `bun` under `.tools/` (no host-global CLI as primary path).
* **Tenant model:** `@S_tenant` is a single implicit tenant in this wave (no claim of full multi-tenant RLS parity with every upstream deployment mode).

This is a **feasibility instantiation** of the regulated architecture on the Full Stack FastAPI product surface. It does **not** claim bit-identical full upstream parity.

---

## 5. Quick Reproduction

> **Prerequisites:** Linux environment with Docker; work inside `fastapi_treatment_rg/` for the treatment stack. Project CLIs are bootstrapped under that tree (not host-global `uv`/`bun` as the primary path).

```bash
# 1. Inspect the archived Wave5 comparison (read-only)
cat fastapi_experiment_tools/api_perf_pack/out/archive/wave5/compare.md

# 2. Local treatment stack (from fastapi_treatment_rg/)
cd fastapi_treatment_rg
./scripts/bootstrap_tools.sh
docker compose up -d db mailpit
./scripts/uv sync
./scripts/prestart.sh
./scripts/serve.sh
# other terminal:
./scripts/bun install
./scripts/bun run dev
```

Full local notes: [`fastapi_treatment_rg/development.md`](fastapi_treatment_rg/development.md). Pack operator: [`fastapi_experiment_tools/api_perf_pack/OPERATOR.md`](fastapi_experiment_tools/api_perf_pack/OPERATOR.md).

> **Note:** Re-running `run_pack.py` / compare tooling can overwrite archived JSON and `out/archive/wave*/compare.md`. Inspect the archived Wave5 files before re-executing.

---

## 6. Provenance & Audit Notes

* **Wave5 stamps:** `treatment-head` remount from repo HEAD `b3d26ae9472e0f04aceb080befee9522f33bea7c` (`experiment/layout`); other labels keep Wave4 HEADs recorded in `fastapi_experiment_tools/api_perf_pack/out/archive/wave5/version-stamps.txt` (`record011_HEAD=54483afc…`, `hotcold_HEAD=ca93f3d5…`). Uvicorn: factory entry, `--reload` off, workers 1, `127.0.0.1:8000`.
* **Head serial cell shift:** Wave5 `users_me_delete` serial_p50 for treatment-head is `8.497`; the Wave4 head cell was `19.798`. Wave4 and Wave5 both record treatment-head at `b3d26ae9472e0f04aceb080befee9522f33bea7c`, so that shift is remount variation of the same version. The Phase 2A commit-count change (head `1.0` versus hot-cold `2.0` on `users_me_delete` and `3.0` on `users_delete`) is a cross-version structural difference between hot-cold `ca93f3d5` and that head commit. Do not read the millisecond shift as a proven product session fix.
* **Archived path strings:** Wave2-Wave5 stamps and compare notes keep the directory name `antitrash_spec` and absolute paths from the run host. Those strings stay as recorded so the audit trail matches the execution environment. The repository is now `Fullstack-Fastapi-RgFramework`.
* **Contract state:** Branch and site contracts inventoried for the paper artifact remain **DRAFT** (not Tier-0 `AUTHORIZED`). Latest numbered audit themes live under `fastapi_experiment_docs/` (through `record_015`); do not infer an authorization freeze from record existence.
* **Declarative rules vs deterministic gates:** Files under `fastapi_treatment_rg/.cursor/rules/` (and skills) are declarative design governance for coding agents and are **not** claimed as hard enforcement boundaries. Deterministic checks used in this study include the boundary structural trip, mirrored site tests, and archived pack measurements.

---

## 7. Licensing & Upstream Citation

* **Upstream Baseline (`fastapi_baseline_snapshot/`):** Preserves [`fastapi/full-stack-fastapi-template`](https://github.com/fastapi/full-stack-fastapi-template) (commit `f4bcfaba7c85be3c6332cc74a20819f586dcdbc6`) read-only under its original **MIT License** (Copyright 2019 Sebastián Ramírez; see `fastapi_baseline_snapshot/LICENSE`).
* **Study Artifacts (`fastapi_treatment_rg/`, `fastapi_experiment_tools/`, `fastapi_experiment_docs/`):** All refactoring code, specifications, and evaluation harnesses added by this study are released under the **MIT License** (see root `LICENSE`).

If you reference the upstream Full Stack FastAPI Template baseline, please cite:

Ramírez, S. and contributors. *Full Stack FastAPI Template* (commit `f4bcfaba7c85be3c6332cc74a20819f586dcdbc6`). GitHub repository, MIT License. https://github.com/fastapi/full-stack-fastapi-template

```bibtex
@misc{RamirezFullStackFastAPITemplate,
  author       = {Ram{\'i}rez, Sebasti{\'a}n and contributors},
  title        = {Full Stack FastAPI Template},
  year         = {2026},
  howpublished = {\url{https://github.com/fastapi/full-stack-fastapi-template}},
  note         = {GitHub repository, baseline snapshot commit f4bcfaba7c85be3c6332cc74a20819f586dcdbc6, MIT License}
}
```
