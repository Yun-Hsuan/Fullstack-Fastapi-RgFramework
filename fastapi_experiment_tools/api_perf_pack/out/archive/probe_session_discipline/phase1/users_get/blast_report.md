# users_get blast -- head

- hey: `-z 10s -c 20 -m GET`
- checkout_delta: 5082
- checkin_delta: 5082
- pre_ping_delta: 0
- approx_rps (csv rows / 10s): 254.10
- hey exit: 0
- pool before: `users_get/pool/head_blast_before.json`
- pool after: `users_get/pool/head_blast_after.json`
- sql log: `users_get/sql/head_serial_echo.log` (BLAST window)


# users_get blast -- baseline

- hey: `-z 10s -c 20 -m GET`
- checkout_delta: UNAVAILABLE
- checkin_delta: UNAVAILABLE
- pre_ping_delta: UNAVAILABLE
- approx_rps (csv rows / 10s): 314.50
- hey exit: 0
- pool before: `users_get/pool/baseline_blast_before.json`
- pool after: `users_get/pool/baseline_blast_after.json`
- sql log: `users_get/sql/baseline_serial_echo.log` (BLAST window)

