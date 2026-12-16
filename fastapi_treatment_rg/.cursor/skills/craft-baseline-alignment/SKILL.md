---
name: craft-baseline-alignment
description: "Project skill for FastAPI baseline observable semantic parity, request-path optimization floor, and daylight verification. Load together with craft-seam-heuristics when drafting or revising a Cursor plan. Load again during implementation when the step meets an HTTP/API route, auth gate, CRUD use-case, email side-effect, persistence adapter, or a Cross-Port parity test against fastapi_baseline_snapshot. Same rank as seam: seam governs form; this skill governs observable semantics, performance floor, and verification. SITE, PORT, ADAPTER, CKA naming, and dispatch seams stay free to decompose. A contract-only census that does not claim baseline parity does not load it. Yields to the RFC 2.0 constitution. JIT alias: align."
---

# Craft baseline alignment

Scope: project skill for this FastAPI treatment repository. It is not an always-on rule.

Modality: advisory project skill. This skill emits 0 FATAL_ERR. It does not add a site role, an edge_kind, or a contract key.

## When this skill is open

Same rank as `craft-seam-heuristics`. Neither outranks the other. Seam governs form. This skill governs observable baseline semantics, the request-path optimization floor, and daylight verification. RFC 2.0 wins if either conflicts with the constitution.

```text
Plan / planning harness
  Load together with seam when drafting or revising a Cursor plan
  that claims baseline parity or strangler observable behavior.

impl/ or test/ encounter
  Load when the step meets an HTTP/API route, auth/JWT gate,
  CRUD use-case, email side-effect, persistence adapter, or a
  Cross-Port parity test against fastapi_baseline_snapshot.

Contract-only census that does not claim baseline parity
  Do not load this skill.
```

Baseline oracle root (read-only): `../fastapi_baseline_snapshot/`.

JIT alias: `align`. A todo tagged `[JIT: align]` or `[JIT: seam + align]` reads this file before acting.

## Form versus computation

`SITE` / `PORT` / `ADAPTER`, CKA naming, and dispatch seams stay free to decompose. The computational mandate applies to route handlers, use-case functions, auth checks, and persistence adapters that realize baseline-observable behavior.

## 0. Channeling principle (decouple form, match semantics, optimize mechanics)

This Strangler Fig refactoring separates structural architecture from product substance:

- **Architectural freedom.** Module decomposition (`SITE` / `PORT` / `ADAPTER`), CKA naming, dispatch seams, and connector envelopes follow the new RFC 2.0 layout freely.
- **Computational mandate.** Across every route, use-case, and adapter that claims baseline parity, achieve exact observable equivalence with `fastapi_baseline_snapshot` while matching or beating baseline request-path efficiency (no needless extra queries or round-trips as the default shape).

## 1. Observable semantics and the optimization floor

1. **Oracle surfaces.** Before implementing a parity-claimed function, read the baseline counterpart under `../fastapi_baseline_snapshot/` (routes, deps, security, crud, models, utils). Preserve:
   - HTTP method, path, status codes, and error `detail` strings that callers rely on
   - Response body shapes (public DTOs)
   - Auth gates (`is_superuser`, ownership / `owner_id`, active-user checks)
   - Side effects that baseline exposes (e.g. password-recovery email when the user exists; anti-enumeration response text)
2. **Active optimization mindset.** Treat baseline's dependency injection and query pattern as the minimum floor. Prefer clear seams over convenience wrappers that add N+1 queries or duplicate auth work. Do not invent JWT refresh or other non-baseline routes.

## 2. Self-driven equivalence proof and daylight transparency

Verification is engineering proof of equivalence, not a gate to game:

- **Prove parity autonomously (Cross-Port).** Use site-local and connector-facing tests with baseline fixtures/oracles to show the same statuses, bodies, and auth outcomes. Stress inactive users, wrong passwords, missing emails, superuser-only paths, and owner filters where those routes apply.
- **Daylight over concealment.** Surface phased gaps (stub email backend, in-memory store before SQL) openly in `.rg` intent, test notes, or refactoring docs. An honest documented gap is lawful progress; masking drift behind weak self-canceling tests is not.
