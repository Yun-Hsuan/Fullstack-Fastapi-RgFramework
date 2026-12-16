# Plan authoring -- past-requirement JIT inventory

English ASCII. Advisory only. Not living RFC law. Use when drafting or revising plans after human anti-drift feedback, or when the wave touches substrate ops.

Experiment audit records under `../fastapi_experiment_docs/record_00*.md` are **not** living law. They list debt Accept criteria useful as plan OUT/daylight notes. Do not load `docs/rfc/` as law.

## 1. Human / session requirements that hardened this skill

| Source | Requirement | Plan skill consequence |
|--------|-------------|------------------------|
| Phase 4 "too heavy / SaaS wording" | Near-term scope must stay thick on the **actual** next wave, not invent platform mint | Locked IN/OUT; no soft expansion mid-plan |
| Phase 3G-3J "plan too thin" | Plans need census, concrete files, Accept | Gap table + Files + Accept required |
| Phase 5A ops questions | Compose/npm/fastapi/uv/ports/.env must be analyzed before execute | Ops census in analysis; living `development.md` when commands change |
| Phase 5A final JIT | Soft Accept and `e.g.` paths cause agent drift | Final JIT table; lock exact paths |
| Phase 5A tripwires | Agents invent Compose frontend/backend, rewrite login, forge AUTHORIZED | FORBIDDEN + STOP tripwires |
| Phase 5B "do not split A/B" | Host packaging and Compose full stack share locks/image/ASGI | Topology unity section; ban fake horizontal split |
| Sec 12 substrate | Root hubs thin; fat under `impl/substrate/` | Substrate / root hub rules in SKILL.md |
| Align skill | Observable parity + daylight gaps | Operator/parity rows tagged `align`; honest OUT |

## 2. Final JIT checklist (copy into plan analysis)

Fill Pass/Fail and Plan fix before handoff.

| Check | Pass condition |
|-------|----------------|
| English ASCII | Plan artifact has no non-ASCII |
| Landing diagram | Real `@P_` / sites / files before checklist |
| Gap census | Baseline vs treatment today table when reclaiming baseline surface |
| Concrete paths | No required deliverable left as `e.g.` / TBD |
| Topology unity | Same-seam host+container layers not Option A vs B |
| Locked design | Env keys, stems, service names, invariant rewrites stated |
| Checklist shape | Files + Accept + FORBIDDEN per row |
| Hard gates | Later todos blocked when order matters |
| Tripwires | STOP list at plan end |
| Sec 2.1 | Contract waves: census -> .rg -> .trg -> impl -> test |
| Root hubs | New root files on `[[root_entry_hubs]]` |
| Runbook | `development.md` (or named living doc) when Local/Full Stack commands change |
| Daylight OUT | Deferred gaps named; no fictional ports/services/locks |
| align tags | Operator / parity / daylight prove rows use `align` |
| DRAFT only | A_draft plans never SET_STATE AUTHORIZED |

## 3. Substrate ops unity (Phase 5B shape)

One `@P_substrate` wave owns these seams at two binding times:

| Seam | Host local | Compose / image |
|------|------------|-----------------|
| uv | real `uv.lock`, `uv sync`, `uv run` | `uv sync --frozen` in Dockerfile |
| bun | root workspace, `bun run dev` | bun build stage in image |
| compose flavor | `db` + `mailpit` | override: backend, proxy, adminer, mailpit; deploy TLS graph |
| prestart | host `uv run` script | `docker compose run --rm backend ... prestart` |
| ASGI entry | host uvicorn on `serve_phase3a_app` | same module as container CMD |

Thin root: `compose*.yml`, `pyproject.toml`, `package.json`, `scripts/*.sh`. Fat: `impl/substrate/pkg_python|pkg_js|compose_runtime|ci_gate`.

## 4. Product daylight anti-drift (Phase 5A shape)

| Drift | STOP |
|-------|------|
| New login product / baseline frontend clone | Keep existing form; shell gate only |
| New FastAPI routes or status/detail changes | Consume existing `/api/v1/*` |
| Items UI before invariant lift + .rg | Census first |
| Document 8080/8025/8090 before services exist | Daylight absent |
| Forge AUTHORIZED / human_audit | DRAFT only |

## 5. record_00x Accept debts (plan OUT / later waves only)

From record_003 F-style Accept (summarized; not to execute inside a packaging plan unless the wave owns them):

- Seed / Branch-root must not load child Domain `spaces/*/impl` labeled `EXTERNAL`
- `alembic/env.py` and harness Domain loads need census or isolation
- PORT rows and target sites must not split across child PLANE_PRG files without a parent row
- Empty CONNECTOR / SSOT `.gitkeep` worlds need inhabit-or-dematerialize at handoff

Cite the record id in daylight notes. Do not treat records as mountable law.

## 6. Thin-plan failure modes (reject before CreatePlan)

```text
FAIL: overview only, no Files/Accept
FAIL: "optional compose backend" while Full Stack is in human scope
FAIL: packaging plan that leaves placeholder uv.lock and claims uv run
FAIL: ops plan without development.md / hub registration
FAIL: product plan that changes API "while we are here"
FAIL: Option A vs B left for implementer on topology-sharing seams
```
