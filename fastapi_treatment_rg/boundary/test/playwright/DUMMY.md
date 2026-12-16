# DUMMY -- Playwright suite is Compose-driven

Browser E2E runs via `docker compose run --rm playwright` from
`impl/substrate/ci_gate/run_playwright.sh`. No pytest mirror applies under
`boundary/test/playwright/`. This note keeps the boundary proto/impl/test
relative path inhabited.
