# Full Stack FastAPI template -- rg re-implementation experiment

This repository holds experiment groups side by side. The project root is the git root; there is no outer container directory.

| Directory | Purpose |
| --- | --- |
| `fastapi_baseline_snapshot/` | Frozen Full Stack FastAPI Template (upstream template tree). Read-only reference. |
| `fastapi_control_plain/` | Control group. Agent guidance files only; no application code. |
| `fastapi_treatment_rg/` | Treatment A. rg-framework rules plus docs; from-scratch FastAPI-stack re-implementation while reading baseline. |
| `rust_treatment_rg/` | Treatment B. Independent rg-framework treatment; from-scratch Rust-stack re-implementation while reading baseline. |
| `fastapi_experiment_docs/` | Comparison experiment records only. Belongs to no group. |

Control and each treatment receive a from-scratch re-implementation of the same product surface, written while reading baseline. Treatment document indexes live under each treatment's `docs/README.md`.

Each group is its own workspace: open a group directory, not the project root, when working on it. Build output goes to `<group>/build/` (and language-specific caches) and is git-ignored.

Baseline GitHub Actions under `fastapi_baseline_snapshot/.github/workflows` are inactive in the subdirectory by design.
