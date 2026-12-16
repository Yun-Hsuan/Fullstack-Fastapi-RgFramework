[header]
schema_version = "2.0"
trg_id = "trg_console_app_sidebar_001"
rg_ref = "spaces/console_tenant/proto/web_console/shell/console_app_sidebar/console_app_sidebar.rg"
site_id = "console_app_sidebar"
law_rank = 0
lang = "typescript"
source_digest = "sha256:c838e8eab01c66a7ab3b1afec397a26e3126042ae5a00f1d6af3c12f1fb424d3"

[[edges]]
edge_id = "e001"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 43
callee_symbol = "AppSidebar"
callee_site = "console_app_sidebar"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
target_start_line = 43
target_end_line = 131

[[edges]]
edge_id = "e002"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 10
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_app_sidebar_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 11
callee_symbol = "console_appearance_menu"
callee_site = "console_appearance_menu"
bond_id = "port_console_app_sidebar_to_appearance_menu"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_appearance_menu/console_appearance_menu.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 12
callee_symbol = "console_brand_logo"
callee_site = "console_brand_logo"
bond_id = "port_console_app_sidebar_to_brand_logo"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_brand_logo/console_brand_logo.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 13
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_app_sidebar_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 25
callee_symbol = "console_ui_sidebar"
callee_site = "console_ui_sidebar"
bond_id = "port_console_app_sidebar_to_ui_sidebar"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "AppSidebar"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_app_sidebar/console_app_sidebar.tsx"
caller_line = 26
callee_symbol = "console_user_menu"
callee_site = "console_user_menu"
bond_id = "port_console_app_sidebar_to_user_menu"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
target_start_line = 1
target_end_line = 1
