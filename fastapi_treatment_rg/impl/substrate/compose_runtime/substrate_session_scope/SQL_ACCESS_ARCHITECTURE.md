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

## Short TX policy

Items routes: one Depends(get_uow) per request. Commit only if mark_dirty. Login/password: UoW only around DB segments; FORBIDDEN across Argon2 or mail. `edge_users_tenant` and `edge_utils_mail` are on `A_session_scope` (SEG-C residual closed: one Depends(get_uow); directory payloads carry uow; Argon2 identity verify/apply/register omit request uow). Other residual long-hold stems: name under A_session_scope here; do not delete the seam.

## Pool / pre_ping

SQL_POOL_PRE_PING default 1 matches baseline create_engine. Record pre_ping_count in every SEG probe so blast attribution is not confused with ping tax.

## Latency honesty

SEG success is hard gates and probe notes. Do not claim items_list blast_p50 win without recorded probes.
