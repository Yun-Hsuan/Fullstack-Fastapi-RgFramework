---
name: craft-plan-authoring
description: "Advisory (0 FATAL_ERR). Load when drafting or revising a Cursor plan or implementation harness plan, and when a todo is tagged [JIT: plan] or [JIT] Load plan. Planning also loads craft-seam-heuristics and craft-baseline-alignment. The plan artifact is English ASCII and contains an architecture landing diagram, a post-split anti-drift checklist with measurable accepts and FORBIDDEN/tripwires, locked concrete paths, OUT/daylight honesty, and JIT-tagged todos. Before handoff run the Final JIT think check. Do not load during an ordinary impl/ edit that is not authoring a plan. JIT alias: plan."
---

# Craft plan authoring

Modality: advisory. This skill emits 0 FATAL_ERR. It does not add a contract key or a site role.

Conversation with the human may stay in the human's language. This skill constrains the plan artifact, not the chat.

Two doors open this file:

- **Introduction.** The description above matches a turn that drafts or revises a Cursor plan. An ordinary `impl/` edit does not match it. Planning loads `plan`, `seam`, and `align` together.
- **JIT.** Alias `plan` points at `.cursor/skills/craft-plan-authoring/SKILL.md`. A step whose work is to write or revise a plan is tagged `[JIT] Load plan` or `[JIT: plan]`. The agent reads this skill before writing that plan. A pure implementation step is not tagged `plan`.

Past human / Phase 5 lessons that harden this skill live in `reference.md` in this folder. Load `reference.md` when drafting ops/substrate plans or when the human challenges drift, thin plans, or unlawful A/B splits.

## Required plan order

Write every Cursor plan in this order.

1. **English ASCII.** Title, analysis, checklist, and todo content are English. Diagram node names are existing `@P_` ids, site stems, and file paths. Do not put non-ASCII labels on nodes.
2. **Architecture landing diagram in the analysis, before the work split.** The diagram answers where this change lands. Nodes are only the planes, sites, connectors, and files the change touches. Edges are only already lawful relations: `PORT`, `CROSS_PLANE_CONNECTOR`, `SSOT_TYPE_REF`, and the `proto/` to `impl/` and `test/` mirror. When the change lands in a single site, the diagram still shows that site's plane and the neighboring PORT this change does not touch. Use mermaid. Do not set colors or styles.
3. **Census / gap table when reclaiming baseline ops or strangler surface.** Name baseline oracle paths vs treatment today in the analysis (not only in chat). Soft prose without a gap table is a thin plan.
4. **Locked design (no open options).** Concrete paths, env keys, CKA stems, compose service names, and invariant string rewrites. Ban soft optionality inside the plan (`e.g.`, `optional`, `prefer X if Y`, Option A vs B for the human to pick). If a decision would materially change topology and cannot be resolved from code or prior human lock, ask in chat **before** CreatePlan; then lock one default in the plan.
5. **Implementation checklist after the work is split into items.** Each row has order, JIT tag, action, **Files**, **Accept** (measurable), and **FORBIDDEN** (anti-drift). When the step touches a contract, the order follows Sec. 2.1: census / `.rg`, then `.trg`, then `impl/`, then `test/`. Each row maps to one or more todos. A checklist row that writes an operator or a parity test is tagged `align`. `[JIT: none]` does not stand in for `align` on those rows. Add **hard gates** when later steps must not start before an Accept. End with **Agent drift tripwires** (`STOP if about to: ...`).
6. **OUT and daylight.** Explicit OUT list. Honest deferred gaps stay named (daylight). Do not document fictional services, ports, or locks as live.
7. **JIT todos.** Each Cursor todo `content` starts with one JIT tag. A step with no skill is `[JIT: none -- reason]`. Do not leave the tag blank.
8. **Final JIT think check (mandatory before handoff).** Fill the table in section "Final JIT think check" in the plan (or confirm every row Pass in the analysis). Do not ship a plan that fails concrete-path, anti-drift Accept, topology-unity, or hub-registration checks.

## Topology unity (do not fake-split related design)

Binding-time layers of the **same** seam set are one plan, not a horizontal A/B menu for the human.

```text
SAME topology (keep unified):
  uv lock + host uv run  AND  image uv sync --frozen + Compose backend
  bun workspace + host bun run dev  AND  image bun build stage
  compose db/mailpit for Local  AND  override backend/adminer/proxy for Full Stack
  thin root DELEGATE_HUB scripts  AND  fat recipes under impl/substrate/*

LAWFUL vertical slice (incremental mint):
  one product vertical (e.g. login API then login UI) when later steps do not
  share one lockfile, one Dockerfile, or one compose service graph with the deferred half

UNLAWFUL plan drift:
  "Phase N-A packaging only; Phase N-B compose later" when both need the same uv.lock
  "optional Compose backend if needed" when Full Stack is in scope
  soft Option A vs B left for the implementer to choose
```

Seam skill governs *how* to name binding times (`t_init` host vs `t_runtime` container). This skill forbids treating those layers as unrelated optional scopes when they share packaging or image identity.

## Substrate / root hub rules (this repo)

When the plan touches Branch-root toolchain (compose, pyproject, package.json, locks, scripts, workflows, living runbooks):

- Root files stay `DELEGATE_HUB` or `INERT_META` on `SPACE_PRG [[root_entry_hubs]]`.
- Fat recipes live under `impl/substrate/` (`pkg_python`, `pkg_js`, `compose_runtime`, `ci_gate`).
- New root path => census hub row in the same plan wave.
- Living start path (`development.md`) is an IN deliverable when Local or Full Stack commands change.
- Competing roots `frontend/`, `backend/`, `src/` at treatment root remain forbidden.

## Anti-drift checklist shape

Every implementation row:

```text
N. [JIT: ...] Short action.
   Files: exact repo_root_relative paths (no e.g.)
   Accept: measurable command, HTTP status, file existence, or UI state
   FORBIDDEN: named drift (rewrite login, invent routes, fat YAML in root hub, ...)
   Gate: (optional) later todos blocked until Accept
```

Tripwire block at plan end:

```text
STOP if about to: <concrete forbidden action>
```

## Final JIT think check

Before CreatePlan handoff or plan revision complete, score at least:

| Check | Fail means |
|-------|------------|
| English ASCII plan | Non-ASCII in plan artifact |
| Landing diagram before checklist | Missing or fictional nodes |
| Concrete paths locked | `e.g.` / TBD path for a required deliverable |
| Topology unity | Same-seam host+image/compose split as human A/B |
| Checklist Accept measurable | Soft "works" / "done" |
| FORBIDDEN + tripwires present | No anti-drift surface |
| Sec 2.1 order on contract rows | impl before .rg |
| New root file hub-registered | Path without `[[root_entry_hubs]]` |
| Living runbook if ops change | Commands only in chat/plan |
| OUT + daylight honest | Docs claim ports/services that do not exist |
| Align rows tagged | Operator/parity work without `align` |
| AUTHORIZED=0 for A_draft | Plan sets or forges AUTHORIZED |

## Closed alias table

This table lives in this skill. Do not invent an alias.

```text
plan          .cursor/skills/craft-plan-authoring/SKILL.md
shared-gate   .cursor/skills/rg-shared-gate-and-lawpack/SKILL.md
prg           .cursor/skills/rg-prg-paradigm/SKILL.md
rg            .cursor/skills/rg-rg-paradigm/SKILL.md
trg           .cursor/skills/rg-trg-paradigm/SKILL.md
seam          .cursor/skills/craft-seam-heuristics/SKILL.md
align         .cursor/skills/craft-baseline-alignment/SKILL.md
sql-linear    impl/substrate/compose_runtime/substrate_session_scope/SKILL.md
none          no skill; a reason is required
```

`plan` is this skill. Use it when the step writes or revises a Cursor plan. `seam` is the craft prior for decomposition and local control flow. `align` is the project skill for FastAPI baseline observable API semantics, the request-path optimization floor, and daylight verification. `shared-gate`, `prg`, `rg`, and `trg` are the Part 3 contract skills. Seeing `plan`, `seam`, or `align` means read that skill, then act. None of these aliases emits `FATAL_ERR`.

One todo carries one JIT tag. A tag may join several aliases with ` + `.

```text
[JIT] Load plan                            # this step writes or revises a Cursor plan
[JIT: plan + seam + align] Draft the plan; apply seam axioms and baseline alignment
[JIT] Load shared-gate + prg + rg + trg    # first todo when any contract edit exists
[JIT] Load seam                            # first todo when the plan decomposes seams, binding time, or dispatch
[JIT] Load align                           # first todo when the plan touches routes, auth, CRUD, or parity
[JIT: rg + prg] Census-first edit of PLANE_PRG [[sites]] and the paired .rg
[JIT: seam] Keep the vendor slot behind the seam in impl/<rel>
[JIT: align] Preserve baseline semantics and the optimization floor in impl/<rel>
[JIT: align] Prove parity with Cross-Port fixtures in test/<rel>
[JIT: none -- prose] Record a decision that needs no skill
```

Part 3 aliases do not move into `rg-03`. This table is how a later agent is told to read a skill. The constitution's On-Demand Skill Dispatch list stays the contract-edit list.

## Landing diagram shape

Replace the nodes with the real landing of that plan.

```mermaid
flowchart TD
  planeNode["@P_example"] --> siteNode["example_aggregate_action"]
  siteNode --> implFile["impl/.../example.cpp"]
  siteNode --> testFile["test/.../example_test.cpp"]
  siteNode -->|"PORT"| neighborSite["example_neighbor_read"]
```

## Checklist shape

After the split, a checklist row names the order, the action, the files, Accept, FORBIDDEN, and a JIT todo.

```text
1. [JIT: prg + rg] Census the site row, then edit the paired .rg.
   Files: proto/<plane>/<plane>.prg, proto/<plane>/<site>/<site>.rg
   Accept: [[sites]] row matches .rg role, target_node, and cka_binding.
   FORBIDDEN: write impl before .rg; mint a 4th site role.
2. [JIT: trg] Rebuild the paired .trg after the .rg is valid.
   Files: proto/<plane>/<site>/<site>.trg
   Accept: 12-key spans and a real source digest; pair-scan orphans = 0.
   FORBIDDEN: handoff with source_digest PENDING_IMPL.
3. [JIT: seam + align] Write the impl leaf behind the seam recorded in the plan.
   Files: impl/<plane>/<site>/<impl_file>
   Accept: control hub is a reified surface; no invented default branch; operator semantics match baseline.
   FORBIDDEN: unnamed branch ladder; silent fallback the human did not specify.
4. [JIT: align] Mirror the site test and prove parity where the step claims it.
   Files: test/<plane>/<site>/<test_file>
   Accept: Cross-Port inputs stress the claimed behavior; gaps are named in the test notes.
   FORBIDDEN: self-canceling tests that hide daylight gaps.
```
