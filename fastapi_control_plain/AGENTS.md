# Control group -- Full Stack FastAPI re-implementation

This directory is the **control** arm of the experiment. There is no rg-framework contract tree here and no application code yet.

## Mission

Re-implement the product surface of `fastapi_baseline_snapshot/` from scratch while reading that baseline as a read-only reference. Do not use rg `.prg` / `.rg` / `.trg` contracts or the treatment always-on rules.

## Hard limits

- Read `../fastapi_baseline_snapshot/` as needed. Never write to it.
- Do not read or copy from `../fastapi_treatment_rg/` or `../rust_treatment_rg/`.
- Author all new files inside `fastapi_control_plain/` only.
- English / ASCII only for plans, notes, commit messages, and comments.
- Prefer small Conventional commits on a branch off `master`; never push to `master`.

## Workspace

Open this directory as the workspace when implementing the control re-implementation. Put build artifacts under `build/` (git-ignored at the experiment root).
