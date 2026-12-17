# Round 1 -- one pack, one interface

PM: The thing we have to show is whether the hot path is still separate from startup, and whether treatment is slower or faster than baseline. Login alone is the example from the last change. It is not the product.

Test engineer: If the next feature gets its own script, nobody will run the old ones. I want one pack that already contains every route this refactor touched, and a rule that a new route joins the same pack.

Architect: Then the pack cannot be a Python function per route. That is how the second script appears. The pack is a catalog file. One runner reads it. A new feature adds a row.

PM: I do not want a row that only stores a path. I want the run to tell me cold versus hot, and treatment versus baseline, in one place.

Test engineer: Cold and hot are two phases of the same row, not two tools. Baseline versus treatment is two runs of the same catalog against two base URLs, then a compare.

Architect: Compare must not import treatment code, and treatment must not import this tool. The structural trip checkers stay the contract gate. This pack does not become a second constitution.

PM: "Must pass" is what I will tell people. If there is no latency budget, what fails?

Test engineer: A wrong HTTP status fails. A missing row fails. A latency number that we invented today will fail on a quiet laptop and pass on a busy one.

Architect: Agree. v1 reports latency and gates only on status and on the row being present. A budget can be a later field. It is unset now.

## Correction log

- Dropped the earlier two-endpoint runner. The artifact of this plan is the spec, not a script.
- Dropped a latency pass/fail. PM accepted status and coverage as the v1 gate.

## Decision

One catalog, one runner interface, one compare. A feature is uncovered until its row exists.
