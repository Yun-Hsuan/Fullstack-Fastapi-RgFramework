[header]
schema_version = "2.0"
trg_id = "trg_console_ui_tabs_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_ui_tabs/console_ui_tabs.rg"
site_id = "console_ui_tabs"
law_rank = 0
lang = "typescript"
source_digest = "sha256:d4b9cbb058976314fc646d1e8192ab894f0ecc302f49ccd822a76d36ea868ea0"

[[edges]]
edge_id = "e001"
caller_symbol = "Tabs"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
caller_line = 6
callee_symbol = "Tabs"
callee_site = "console_ui_tabs"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
target_start_line = 6
target_end_line = 65

[[edges]]
edge_id = "e002"
caller_symbol = "TabsList"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
caller_line = 19
callee_symbol = "TabsList"
callee_site = "console_ui_tabs"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
target_start_line = 19
target_end_line = 65

[[edges]]
edge_id = "e003"
caller_symbol = "TabsTrigger"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
caller_line = 35
callee_symbol = "TabsTrigger"
callee_site = "console_ui_tabs"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
target_start_line = 35
target_end_line = 65

[[edges]]
edge_id = "e004"
caller_symbol = "TabsContent"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
caller_line = 51
callee_symbol = "TabsContent"
callee_site = "console_ui_tabs"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
target_start_line = 51
target_end_line = 65
