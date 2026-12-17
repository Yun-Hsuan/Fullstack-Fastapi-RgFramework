---
name: craft-sql-linear-process
description: "Linear SQL access discipline for Domain SQL ADAPTER and substrate Engine/UoW sites. JIT alias: sql-linear."
---

# SQL linear-process discipline

Modality: advisory process guidance. Executable gates enforce Wave/SEG Accepts. Markdown alone is not the gate.

Load when editing SQL ADAPTER SoR, substrate_engine_bind, substrate_session_scope, or edge routes that open UnitOfWork.

## N0-N5

- N0: Read SQL_ACCESS_ARCHITECTURE.md in this site directory.
- N1: Name which seam this change set touches: A_engine_binding, A_session_scope, A_query_shape.
- N2: Census/contracts before impl (Sec 2.1). AUTHORIZED=0 for A_draft.
- N3: Implement behind the locked seam interface (shared Engine; opaque UoW; SQL pushdown).
- N4: Hard gates — before_cursor_execute WHERE owner_id for non-superuser list+count; LIMIT; engine id equality via create_phase3a_app; session_enter==1 on items GET; stub sha pin.
- N5: Rebuild .trg; write SEG probe notes; do not strip D5/D6 daylight.

## Hard rules

- UnitOfWork Protocol has mark_dirty/commit/rollback/context; FORBIDDEN .session on Protocol.
- Only SQL ADAPTER may call adapter_session(uow).
- Sql* methods require uow; FORBIDDEN Optional uow or Session(self._engine) fallback.
- One Depends(get_uow) per request; commit only if dirty.
- FORBIDDEN hold UoW across Argon2 or mail.
- CREATE INDEX must use CONCURRENTLY inside autocommit_block; ORM __table_args__ Index must match.
- FORBIDDEN unbounded .all() then Python filter/slice for API list predicates.
