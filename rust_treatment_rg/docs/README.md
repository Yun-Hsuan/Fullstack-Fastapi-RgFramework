# Treatment documents (Rust)

Documents are separated by kind. Each kind has its own subdirectory.

**Active registered rules:** `.cursor/rules/aise-00-governance.mdc`, `aise-01-constitution.mdc`, `aise-02-planes.mdc` (verbatim slices from `rfc/aise_rfc_1.6.md`).

| Category | Path | Version | Status |
| --- | --- | --- | --- |
| RFC | `rfc/aise_rfc_1.6.md` | 1.6.2 | ENFORCED -- active registered baseline for this treatment |
| Refactoring | (none yet) | -- | To be added under `refactoring/` when the Rust strangler plan starts |

## Layout note

This treatment is independent of `fastapi_treatment_rg/`. Do not read or copy that group. Read `../fastapi_baseline_snapshot/` as the only product reference. Author all Rust-stack code inside this group. Follow RFC section 0.8 (`impl/` / `proto/` per plane root) when code appears.
