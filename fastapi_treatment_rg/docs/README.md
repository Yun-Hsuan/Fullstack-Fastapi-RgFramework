# Treatment documents (FastAPI)

Documents are separated by kind. Each kind has its own subdirectory.

**Active registered rules:** `.cursor/rules/aise-00-governance.mdc`, `aise-01-constitution.mdc`, `aise-02-planes.mdc` (verbatim slices from `rfc/aise_rfc_1.6.md`).

| Category | Path | Version | Status |
| --- | --- | --- | --- |
| RFC | `rfc/aise_rfc_1.6.md` | 1.6.2 | ENFORCED -- active registered baseline for this treatment |
| Refactoring | (none yet) | -- | To be added under `refactoring/` when the FastAPI strangler plan starts |

## Layout note

Application code for this treatment will be authored under this group directory while reading `../fastapi_baseline_snapshot/` only. Follow RFC section 0.8 (`impl/` / `proto/` per plane root) when code appears. Do not copy baseline trees into this group.
