# Treatment documents (FastAPI)

Documents are separated by kind. Each kind has its own subdirectory.

**Active registered rules:** `.cursor/rules/rg-01-supreme-invariants.mdc`, `rg-02-constitutional-norms.mdc`, `rg-03-delegation-and-lifecycle.mdc` (RFC 2.0 living law; `alwaysApply`).

**Active registered skills (RFC Part 3):** `.cursor/skills/rg-shared-gate-and-lawpack/`, `rg-prg-paradigm/`, `rg-rg-paradigm/`, `rg-trg-paradigm/`.

**Advisory craft skills (non-RFC):** `.cursor/skills/craft-plan-authoring/` (`plan`), `craft-seam-heuristics/` (`seam`), `craft-baseline-alignment/` (`align`). Planning loads the craft triad; they emit 0 FATAL_ERR.

| Category | Path | Version | Status |
| --- | --- | --- | --- |
| RFC | `rfc/v2.0/aise_rfc_2.0.md` | 2.0 | ENFORCED -- active registered baseline for this treatment |
| Checker rows | `rfc/v2.0/checker_internal_spec.md` | 2.0 | SPEC (FATAL_ERR catalog) |
| RFC | `rfc/v1.6/aise_rfc_1.6.md` | 1.6.2 | ARCHIVE -- superseded; not living law |
| Refactoring | `refactoring/refactoring_plan_v1.md` | v1.2 | FREEZE + designer intent + Branch `@P_substrate` toolchain hubs (DRAFT) |

## Layout note

Application code for this treatment will be authored under this group directory while reading `../fastapi_baseline_snapshot/` only. Follow RFC 2.0 work-trinity / ADDRESS+DUTY and `boundary/` independence when code appears. Do not copy baseline trees into this group.
