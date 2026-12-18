# users_me_delete Phase 2A serial

- N_deletes: 20
- method: per-DELETE pool bracketing + D1 wall + D2 sql_timing + D3 residual
- paths: `users_me_delete/wall_samples.json`, `users_me_delete/sql_timing/*.jsonl`, `users_me_delete/sql/*.log`, `users_me_delete/pool/*`, `users_me_delete/engine/*`

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | 17.9721 | 18.9656 |
| wall_ms mean | 17.3035 | 19.6249 |
| checkouts_per_delete mean | 1.0 | UNAVAILABLE |
| statement_ms_sum mean | 3.6294 | 7.8971 |
| commit_count mean | 1.0 | 2.0 |
| commit_ms_sum mean | 5.6808 | 6.5125 |
| residual_ms mean | 7.9933 | 5.2153 |
| SELECT count (N deletes) | 60 | 60 |
| DELETE count (N deletes) | 40 | 40 |

## SQL multiset head

keyword_counts: {'SELECT': 60, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 4

top statements:
  40x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR

## SQL multiset hot-cold

keyword_counts: {'SELECT': 60, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 4

top statements:
  40x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR

## head-only statements

- none

## hot-cold-only statements

- none
