[header]
schema_version = "2.0"
trg_id = "trg_console_theme_provider_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_theme_provider/console_theme_provider.rg"
site_id = "console_theme_provider"
law_rank = 0
lang = "typescript"
source_digest = "sha256:5d451e7c2dea5fa43c2cfb9e887d76abc6b2c6e0c46ba31edcad41e2a81fe774"

[[edges]]
edge_id = "e001"
caller_symbol = "ThemeProvider"
caller_file = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
caller_line = 4
callee_symbol = "ThemeProvider"
callee_site = "EXTERNAL"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
target_start_line = 3
target_end_line = 8
