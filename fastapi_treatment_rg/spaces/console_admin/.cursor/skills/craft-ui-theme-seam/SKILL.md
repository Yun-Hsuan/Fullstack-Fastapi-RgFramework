---
name: craft-ui-theme-seam
description: "SPACE-local advisory skill (0 FATAL_ERR) for the shared SPA theme seam. Load when a todo is tagged [JIT: ui-theme] or when editing this SPACE shell boot, theme facade, appearance menu, or treatment-pkg-js/ui_theme from this SPACE. Do not load for unrelated planes or non-console SPACES. JIT alias: ui-theme."
---

# Craft UI theme seam

Modality: advisory. Emits 0 FATAL_ERR. Not a Cursor rule. Not a site role or contract key.

Yields to RFC 2.0 constitution and AUTHORIZED contracts.

## When this skill is open

```text
Open when:
  - todo tag contains ui-theme
  - editing this SPACE **/shell/*boot*
  - editing this SPACE **/design/*theme* or **/design/*appearance*
  - changing impl/substrate/pkg_js/ui_theme while repairing this SPACE boot bind

Do not open when:
  - working only in edge_*, directory, identity, substrate CI, or other non-console SPACES
  - contract-only census with no theme/boot touch
```

JIT alias: `ui-theme`. A todo tagged `[JIT: ui-theme]` or `[JIT: ... + ui-theme]` reads this file before acting.

## Sole interface

| Item | Lock |
|---|---|
| Realization | `treatment-pkg-js/ui_theme` under `impl/substrate/pkg_js/ui_theme/` |
| storageKey | `vite-ui-theme` only |
| Product boot default | `dark` |
| SPACE site | Thin facade re-export only (`console_theme_provider` or `admin_theme_provider`) |
| Call origin | Every SPA shell boot MUST wrap `ThemeProvider` from the facade |

Plane law string (must appear on this SPACE top Domain plane `[domain_invariants].rules`):

```text
UI_THEME_SHARED_BOOT: every SPA shell boot MUST wrap ThemeProvider from treatment-pkg-js/ui_theme (thin SPACE facade OK); storageKey=vite-ui-theme; FORBIDDEN second ThemeProvider body under spaces/console_* or an unbound shell boot
```

## FORBIDDEN

- Second `ThemeProvider` implementation body under `spaces/console_*`
- Cross-SPACE import of the other console's theme facade
- storageKey other than `vite-ui-theme`
- Shipping this SPACE shell boot UI without ThemeProvider wrap
- Placing this skill under treatment-root `.cursor/skills` or `.cursor/rules`
