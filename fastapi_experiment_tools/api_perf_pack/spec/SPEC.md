# API performance pack

Current contract. The argument is in `round_01.md` through `round_07.md`. A later change appends a new round and edits this file. It does not rewrite those rounds.

- Purpose: measure the shared `/api/v1` catalog as cold, hot serial, and `hey` blast, so `baseline`, `treatment-record-011`, `treatment-hot-cold`, and `treatment-head` can be compared from saved JSON.
- Catalog: round 2's route list and round 4's closed fields. Blast defaults as round 5 restated.
- Phases: ready gate on `GET /api/v1/utils/health-check/` (not a sample); cold is the first call after that gate; hot serial is warmup 30 then 300; hot concurrent is `hey -z 10s -c 20` per row with `blast: true`.
- Errors: a status other than `expect_status` is an error and is outside the percentiles.
- Compare: exit 1 on a missing label, a missing row, or a status error. Latency does not change the exit code.
- New feature: the change that adds or edits an HTTP route adds or edits a catalog row, or the pack does not cover it.
- Non-goals: structural trip checks, product edits, git checkout, a latency budget, a custom load client, a runner in this plan.

Closed row fields are `id`, `method`, `path`, `auth` (`none`, `user`, `superuser`), `body_kind` (`none`, `form`, `json`), `body`, `expect_status`, `setup` (another row id, or empty), `cold`, `serial`, `blast`. Any other field is an error.

Shared routes, prefix `/api/v1`:

- `POST /login/access-token` (form)
- `POST /login/test-token`
- `POST /password-recovery/{email}`
- `POST /reset-password/`
- `POST /password-recovery-html-content/{email}` (superuser)
- `GET /items/`, `GET /items/{id}`, `POST /items/`, `PUT /items/{id}`, `DELETE /items/{id}`
- `POST /users/signup`, `GET /users/me`, `PATCH /users/me`, `PATCH /users/me/password`, `DELETE /users/me`
- `GET /users/`, `POST /users/`, `GET /users/{user_id}`, `PATCH /users/{user_id}`, `DELETE /users/{user_id}` (superuser)
- `POST /utils/test-email/` (superuser, expect status 201)

`GET /utils/health-check/` is the ready gate and is not a sample. Baseline private `POST /users/` is not in the catalog.

Blast default: on for `GET` rows and `POST /login/access-token`. Every other write is `blast: false`, `serial: true`, `cold: true`.

Subjects, closed set. Any other label is an error.

- `baseline`: the human starts `fastapi_baseline_snapshot`. The tool does not checkout `experiment-baseline`.
- `treatment-record-011`: the human starts `fastapi_treatment_rg` at tag `experiment-treatment-record-011` (`54483afc4329cba900991051684df55d830f2cf5`). This is the treatment before cold/hot path separation.
- `treatment-hot-cold`: the human starts `fastapi_treatment_rg` at tag `experiment-hot-cold-path-separation` (`ca93f3d51149e07c4dba9e91dba6fdafb612f2d5`). This is the cold/hot path split.
- `treatment-head`: the human starts `fastapi_treatment_rg` at commit `00911d0bc53e818f194f62d07b55845c10557156`. This commit is the shared Engine/UoW SQL path. The `/users/me` fix in that commit is part of this label. It is not a fifth label. There is no tag on this commit.

Credentials come from flags or from `FIRST_SUPERUSER` and `FIRST_SUPERUSER_PASSWORD`. Results go to `fastapi_experiment_tools/api_perf_pack/out/<label>-<utc>.json`. Compare reads exactly four files whose labels are the closed set, in the order baseline, treatment-record-011, treatment-hot-cold, treatment-head. For each catalog id it prints cold milliseconds, hot-serial p50/p95/p99, blast p50/p95/p99, and error counts in four columns. Latency does not change the exit code.
