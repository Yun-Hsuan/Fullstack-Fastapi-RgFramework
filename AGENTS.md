# Project layout guardrails

- The project root is `/home/cloud/workspace/Fullstack-Fastapi-RgFramework`. Only these top-level directories may exist: `fastapi_baseline_snapshot`, `fastapi_control_plain`, `fastapi_treatment_rg`, `rust_treatment_rg`, `fastapi_experiment_docs`, and `fastapi_experiment_tools`. Never create, rename, or move top-level directories outside this set.
- Work only inside the assigned group directory. Open that group as the workspace, not the project root, when implementing.
- `fastapi_baseline_snapshot` is a read-only reference for every task. Reading it is allowed from any group; writing to it never is.
- Never read or write another group's directory, and never copy files from one group to another. New files are authored inside the assigned group; behavior may be adapted by reading baseline.
- `fastapi_experiment_tools` may read `fastapi_treatment_rg` and `fastapi_baseline_snapshot`. It must not write those trees, must not copy files across groups, and must not replace `fastapi_treatment_rg/boundary/impl/structural_trip`. Structural trip stays the contract gate. This directory holds measurement specs and later runners.
- The two treatment groups (`fastapi_treatment_rg` and `rust_treatment_rg`) are independent. Do not share trees or copy code between them.
- Branch off `master`, never push to `master`, keep commits small and Conventional, add the `Co-Authored-By:` trailer when committing as an agent.
- Observable product behavior of a re-implementation must match baseline unless a human-approved experiment record says otherwise; flag suspected drift for human review.
- All plans, notes, commit messages, and code comments are English only, ASCII only.
