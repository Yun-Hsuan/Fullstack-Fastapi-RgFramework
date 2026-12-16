[header]
schema_version = "2.0"
trg_id = "trg_console_app_layout_001"
rg_ref = "spaces/console_tenant/proto/web_console/shell/console_app_layout/console_app_layout.rg"
site_id = "console_app_layout"
law_rank = 0
lang = "typescript"
source_digest = "sha256:edcd3a77e87cacd8d5d5fe13d20ad85ad1287c054ce9654b19ec2a5fa6bbc01d"

[[edges]]
edge_id = "e001"
caller_symbol = "AppLayout"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
caller_line = 19
callee_symbol = "AppLayout"
callee_site = "console_app_layout"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
target_start_line = 19
target_end_line = 46

[[edges]]
edge_id = "e002"
caller_symbol = "DashboardPage"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
caller_line = 38
callee_symbol = "DashboardPage"
callee_site = "console_app_layout"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
target_start_line = 38
target_end_line = 46
