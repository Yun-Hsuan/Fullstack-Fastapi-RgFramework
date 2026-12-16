# Boundary Playwright hard gate (DRAFT)

Hard-acceptance companion under `@B_root` for browser E2E against Full Stack Compose.
Not a Domain SITE. Not a `.rg` role. Specs live under `boundary/impl/playwright/`.
Orchestration recipe: `impl/substrate/ci_gate/run_playwright.sh`.

IN this wave:
- `login.spec.ts`
- `items.spec.ts`
- `admin.spec.ts`
- `sign-up.spec.ts`
- `reset-password.spec.ts` (Mailpit round-trip)
- `user-settings.spec.ts` (fixtures via `adminApi.createUser`, not private users)

OUT this wave:
- `POST /api/v1/private/users/`
- Jinja / React Email pixel-identical HTML (inline recovery HTML is daylight)
- AUTHORIZED stamps
