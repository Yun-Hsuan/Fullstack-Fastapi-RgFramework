[header]
schema_version = "2.0"
trg_id = "trg_console_i18n_resolve_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_i18n_resolve/console_i18n_resolve.rg"
site_id = "console_i18n_resolve"
law_rank = 0
lang = "typescript"
source_digest = "sha256:be8607928cc2b994f9f7e639fe99f2414acc2263e9e574981b9ad604dd8e3e8a"

[[edges]]
edge_id = "e001"
caller_symbol = "t"
caller_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
caller_line = 24
callee_symbol = "t"
callee_site = "console_i18n_resolve"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 24
target_end_line = 35

[[edges]]
edge_id = "e002"
caller_symbol = "setLocale"
caller_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
caller_line = 17
callee_symbol = "setLocale"
callee_site = "console_i18n_resolve"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 17
target_end_line = 35
