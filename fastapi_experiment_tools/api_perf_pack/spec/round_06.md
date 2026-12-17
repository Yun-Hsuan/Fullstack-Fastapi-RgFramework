# Round 6 -- three labeled subjects

PM: Two columns cannot answer the question. We have to see baseline, the treatment from before the cold/hot split, and the treatment we have now. A win against baseline alone does not show that the split moved the number.

Test engineer: Then compare takes three result files, not two. The labels are a closed set: `baseline`, `treatment-record-011`, `treatment-head`. Every catalog id must be present on all three. A missing label is the same failure as a missing row.

Architect: The pre-split tree is tag `experiment-treatment-record-011` at `54483afc`. The tool still does not run git. The person checks that tag out, starts it with no `--reload`, and passes `treatment-record-011`. Current `experiment/layout` is `treatment-head`. The commit between the tag and HEAD is part of the current subject, not a fourth column.

PM: I still do not want a latency budget. I want the three numbers printed so I can read them.

Test engineer: Same error rule. Status other than `expect_status` stays out of the percentiles and fails the compare. Three latency columns are printed. They do not change the exit code.

Architect: Rounds 1 through 5 stay as history, including the sentence that compare takes two files. `SPEC.md` becomes the three-label contract. A later change appends `round_07.md`.

## Correction log

- Compare moves from two files to three labeled files.
- The pre-split subject is tag `experiment-treatment-record-011`, not "the previous commit" in the abstract.
- `d18212ec` is not its own axis. It ships inside `treatment-head` together with the static-import commit.

## Decision

Freeze the three labels `baseline`, `treatment-record-011`, and `treatment-head`. Exit rules stay status and coverage. Latency stays a report.
