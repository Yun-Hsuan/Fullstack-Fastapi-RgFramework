# Round 4 -- the interface a new feature must satisfy

Architect: A row has only these fields: `id`, `method`, `path`, `auth` (`none`, `user`, `superuser`), `body_kind` (`none`, `form`, `json`), `body`, `expect_status`, `setup` (another row id, or empty), `cold`, `serial`, `blast`. A field we did not list is an error. That is the whole extension surface.

PM: The rule I will write down is: the change that adds or edits an HTTP route also adds or edits the row. If the row is missing, we do not say the pack covers that feature.

Test engineer: Setup has to be a row id, not a blob of Python. Login is a row. Creating an item is a row. A `GET /items/{id}` names the create row in `setup`. The runner does not grow a special case for items.

Architect: Compare takes two result files. For each catalog id it prints cold milliseconds, hot-serial p50/p95/p99, blast p50/p95/p99, and error counts on side A and side B. Exit 0 only when every catalog id is present on both sides and status errors are zero. Latency never changes the exit code.

PM: I still want a place to put a budget later without a new tool.

Test engineer: An optional `budget_ms` that defaults to unset. v1 ignores it. The field is not in the closed set until a later round adds it. Do not add it now and then ignore a loaded gun.

Architect: Accepted. The closed set stays as I listed. A later spec may add `budget_ms`. This one does not.

Test engineer: Credentials come from flags or from `FIRST_SUPERUSER` and `FIRST_SUPERUSER_PASSWORD`. Results go to `fastapi_experiment_tools/api_perf_pack/out/<label>-<utc>.json`. The `out` samples are gitignored. The catalog is not.

Architect: Treatment must not import this tree. Baseline stays read-only. The runner, when a later plan writes it, lives beside `spec/` and is not a treatment site.

## Correction log

- Setup is a row id, not embedded code. PM's coverage rule is adopted.
- `budget_ms` was proposed and then kept out of v1. The closed field list stands.
- Compare exit code is status and coverage only.

## Decision

The catalog fields, the compare exit, and the new-feature rule above are the interface.
