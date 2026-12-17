# SQL access architecture (as-is vs landing)

AUTHORIZED=0. Daylight D5/D6 named below. Under-scoping inventored seams D3+D1+D2+D4 is forbidden.

## Seams

| Seam | Binding | Interface |
| --- | --- | --- |
| A_engine_binding | t_init | App-owned Engine via substrate_engine_bind; lifespan dispose; env pool knobs; checkout metrics |
| A_session_scope | t_runtime | Opaque UnitOfWork (mark_dirty/commit/rollback/context); adapter_session only in SQL ADAPTER |
| A_query_shape | impl | SQL WHERE/ORDER/OFFSET/LIMIT + SQL count |

## Debt

| ID | Status |
| --- | --- |
| D3 three Engines | IN (SEG-B) |
| D1 no request UoW | IN (SEG-C) |
| D2 workspace list full scan | IN (SEG-D) |
| D4 directory list full scan | IN (SEG-D) |
| D5 AccessScope / RLS fail-closed | Daylight OUT |
| D6 keyset / cached counts | Daylight OUT |

## Two disciplines (A_session_scope)

### Discipline 1 -- @S_edge_public hot-path Class A

High-frequency pure SQL (edge_items_route; tenant read_user_me / profile update_user_me / delete_user_me):

- Auth gate and business SQL share one `ScopedUow = Annotated[..., Depends(get_uow, scope="function")]`.
- Avoid thrashing the pool with S1 exit then S3 re-checkout on the hot path.
- Commit before response (`scope="function"`).
- FORBIDDEN: bare `Depends(get_uow)` without `scope="function"`.

### Discipline 2 -- all @S_edge_admin + all Class B

Admin routes (list/get/create/update/delete, recover HTML) and public Class B (signup, update_password_me, utils test-email, login short-with):

- Always **S1 short-TX auth** (exit; never `Depends(get_uow)` on admin `get_current_user`).
- Empty-handed **S2** Argon2 verify and/or hash when needed (pool idle).
- One handler **S3** business UoW for directory + hashed credential persist (`upsert_credential` / `set_password_hash`).
- **S6** mail/HTML only after UoW closed.
- FORBIDDEN: omit-uow-while-holding (calling identity short TX while a request UoW is still open).
- FORBIDDEN: `register_credential` / `apply_password` with plaintext under an open caller UoW.
- FORBIDDEN: force admin to use hot-path merged ScopedUow like items.

Admin and recover are IN under A_session_scope with this segmented discipline.

## Pool / pre_ping

SQL_POOL_PRE_PING default 1 matches baseline create_engine. Record pre_ping_count in every SEG probe so blast attribution is not confused with ping tax.

## Latency honesty

SEG success is hard gates and probe notes. Do not claim items_list blast_p50 win without recorded probes.

## Daylight

password_recovery_html Wave3 baseline 331 across labels remains catalog/daylight OUT until remeasured; do not claim fixed by this UoW residual alone.
