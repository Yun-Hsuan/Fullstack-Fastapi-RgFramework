# Round 7 -- four labeled subjects

PM: The cold/hot split now has its own tag. The shared Engine/UoW SQL path is a later commit. Three columns hide which change moved the number.

Test engineer: Compare takes four result files. The labels stay a closed set: `baseline`, `treatment-record-011`, `treatment-hot-cold`, `treatment-head`. Column order is that tuple. Every catalog id must be present on all four. A missing label is the same failure as a missing row.

Architect: The tool still does not run git. The human checks out the commit, starts one server with no `--reload`, and passes the label.

- `baseline`: `fastapi_baseline_snapshot`. The tool does not checkout `experiment-baseline`.
- `treatment-record-011`: tag `experiment-treatment-record-011` at `54483afc4329cba900991051684df55d830f2cf5`.
- `treatment-hot-cold`: tag `experiment-hot-cold-path-separation` at `ca93f3d51149e07c4dba9e91dba6fdafb612f2d5`.
- `treatment-head`: commit `00911d0bc53e818f194f62d07b55845c10557156`. The `/users/me` fix in that commit stays inside this label. It is not a fifth label. There is no tag on this commit.

PM: I still do not want a latency budget. I want the four numbers printed so I can read them.

Test engineer: Same error rule. Status other than `expect_status` stays out of the percentiles and fails the compare. Four latency columns are printed. They do not change the exit code.

Architect: Rounds 1 through 6 stay as history. `SPEC.md` becomes the four-label contract. A later change appends `round_08.md`.

## Correction log

- Compare moves from three files to four labeled files.
- `treatment-head` is no longer "whatever tree is checked out". It is commit `00911d0bc53e818f194f62d07b55845c10557156`.
- `treatment-hot-cold` is the tagged cold/hot tree, not a rename of the 2026-12-17 `treatment-head` JSON.

## Decision

Freeze the four labels. Exit rules stay status and coverage. Latency stays a report.
