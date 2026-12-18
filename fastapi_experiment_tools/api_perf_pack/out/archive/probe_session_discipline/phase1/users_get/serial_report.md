# users_get serial -- head

- N_requests: 20
- statuses: 200 x20 (all must be 200)
- checkouts_per_request: 2.0000
- pool before: `users_get/pool/head_serial_before.json`
- pool after: `users_get/pool/head_serial_after.json`
- sql log: `users_get/sql/head_serial_echo.log`
- checkout before: 4
- checkout after: 44

## SQL multiset (serial window)

keyword_counts: {'SELECT': 40, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 0, 'OTHER': 0}
distinct_statements: 1

top statements:
  40x  SELECT s_directory.principal.id, s_directory.principal.email, s_directory.principal.is_active, s_directory.principal.is_superuser, s_directory.principal.full_name, s_directory.principal.created_at FRO


# users_get serial -- baseline

- N_requests: 20
- statuses: 200 x20 (all must be 200)
- checkouts_per_request: UNAVAILABLE
- pool before: `users_get/pool/baseline_serial_before.json`
- pool after: `users_get/pool/baseline_serial_after.json`
- sql log: `users_get/sql/baseline_serial_echo.log`
- checkout before: UNAVAILABLE
- checkout after: UNAVAILABLE

## SQL multiset (serial window)

keyword_counts: {'SELECT': 40, 'INSERT': 0, 'UPDATE': 0, 'DELETE': 0, 'OTHER': 0}
distinct_statements: 1

top statements:
  40x  SELECT "user".email AS user_email, "user".is_active AS user_is_active, "user".is_superuser AS user_is_superuser, "user".full_name AS user_full_name, "user".id AS user_id, "user".hashed_password AS use

