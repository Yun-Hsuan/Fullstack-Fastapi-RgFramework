# users_me_delete serial -- head

- N_deletes: 20
- method: per-DELETE pool bracketing
- statuses: 200 x20
- mean_checkouts_per_delete: 1.0000
- per_delete_samples: [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0]
- pool artifacts: `users_me_delete/pool/head_serial_before.json`, `users_me_delete/pool/head_serial_after.json`
- sql log: `users_me_delete/sql/head_serial_echo.log`

## SQL multiset (DELETE windows only)

keyword_counts: {'SELECT': 60, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 4

top statements:
  40x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR


# users_me_delete serial -- hot-cold

- N_deletes: 20
- method: per-DELETE pool bracketing
- statuses: 200 x20
- mean_checkouts_per_delete: UNAVAILABLE
- per_delete_samples: ['UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE', 'UNAVAILABLE']
- pool artifacts: `users_me_delete/pool/hotcold_serial_before.json`, `users_me_delete/pool/hotcold_serial_after.json`
- sql log: `users_me_delete/sql/hotcold_serial_echo.log`

## SQL multiset (DELETE windows only)

keyword_counts: {'SELECT': 60, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 40, 'OTHER': 0}
distinct_statements: 4

top statements:
  40x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO
  20x  DELETE FROM s_directory.principal WHERE s_directory.principal.id = %(id)s::VARCHAR
  20x  DELETE FROM s_identity.credential WHERE s_identity.credential.principal_id = %(principal_id)s::VARCHAR
  20x  SELECT s_identity.credential.principal_id, s_identity.credential.email, s_identity.credential.hashed_password FROM s_identity.credential WHERE s_identity.credential.principal_id = %(pk_1)s::VARCHAR


# Diff head vs hot-cold

| metric | head | hot-cold |
| --- | --- | --- |
| mean_checkouts_per_delete | (see head section) | UNAVAILABLE |
| SELECT count | 60 | 60 |
| INSERT count | 0 | 0 |
| UPDATE count | 0 | 0 |
| DELETE count | 40 | 40 |

## head-only statements

- none

## hot-cold-only statements

- none

