# users_delete Phase 2A serial

- N_deletes: 20
- method: per-DELETE pool bracketing + D1 wall + D2 sql_timing + D3 residual
- paths: `users_delete/wall_samples.json`, `users_delete/sql_timing/*.jsonl`, `users_delete/sql/*.log`, `users_delete/pool/*`, `users_delete/engine/*`

| metric | head | hot-cold |
| --- | --- | --- |
| wall_ms p50 | 25.2182 | 31.699 |
| wall_ms mean | 26.9861 | 30.7853 |
| checkouts_per_delete mean | 2.0 | UNAVAILABLE |
| statement_ms_sum mean | 11.4104 | 9.968 |
| commit_count mean | 1.0 | 3.0 |
| commit_ms_sum mean | 13.4514 | 9.1454 |
| residual_ms mean | 2.1243 | 11.6719 |
| SELECT count (N deletes) | 100 | 100 |
| DELETE count (N deletes) | 40 | 40 |

## SQL multiset head

keyword_counts: {'SELECT': 100, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 5

top statements:
  60x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR
  20x  SELECT s_workspace.item.id, s_workspace.item.title, s_workspace.item.description, s_workspace.item.owner_id, s_workspace.item.created_at FROM s_workspace.item WHERE s_workspace.item.owner_id = %(owner

## SQL multiset hot-cold

keyword_counts: {'SELECT': 100, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 5

top statements:
  60x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR
  20x  SELECT s_workspace.item.id, s_workspace.item.title, s_workspace.item.description, s_workspace.item.owner_id, s_workspace.item.created_at FROM s_workspace.item WHERE s_workspace.item.owner_id = %(owner

## head-only statements

- none

## hot-cold-only statements

- none
