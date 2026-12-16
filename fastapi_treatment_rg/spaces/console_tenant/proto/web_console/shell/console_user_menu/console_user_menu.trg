[header]
schema_version = "2.0"
trg_id = "trg_console_user_menu_001"
rg_ref = "spaces/console_tenant/proto/web_console/shell/console_user_menu/console_user_menu.rg"
site_id = "console_user_menu"
law_rank = 0
lang = "typescript"
source_digest = "sha256:9a3c1007a69967e3e1a4dc18c47409c819dedd80a40fe2677440ed41fb5bd4f9"

[[edges]]
edge_id = "e001"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 47
callee_symbol = "UserMenu"
callee_site = "console_user_menu"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
target_start_line = 47
target_end_line = 162

[[edges]]
edge_id = "e002"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 13
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_user_menu_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 14
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_user_menu_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 18
callee_symbol = "console_ui_avatar"
callee_site = "console_ui_avatar"
bond_id = "port_console_user_menu_to_ui_avatar"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_avatar/console_ui_avatar.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 26
callee_symbol = "console_ui_dropdown"
callee_site = "console_ui_dropdown"
bond_id = "port_console_user_menu_to_ui_dropdown"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "UserMenu"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_user_menu/console_user_menu.tsx"
caller_line = 32
callee_symbol = "console_ui_sidebar"
callee_site = "console_ui_sidebar"
bond_id = "port_console_user_menu_to_ui_sidebar"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_sidebar/console_ui_sidebar.tsx"
target_start_line = 1
target_end_line = 1
