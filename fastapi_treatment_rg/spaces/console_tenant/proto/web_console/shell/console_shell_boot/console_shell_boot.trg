[header]
schema_version = "2.0"
trg_id = "trg_console_shell_boot_001"
rg_ref = "spaces/console_tenant/proto/web_console/shell/console_shell_boot/console_shell_boot.rg"
site_id = "console_shell_boot"
law_rank = 0
lang = "typescript"
source_digest = "sha256:46207a9168fccdd787e7f81783b3a90199888d1821d90f61d6f6c11173bf1b54"

[[edges]]
edge_id = "e001"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 159
callee_symbol = "mountConsole"
callee_site = "console_shell_boot"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
target_start_line = 159
target_end_line = 178

[[edges]]
edge_id = "e002"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 18
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_shell_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 19
callee_symbol = "console_login_form"
callee_site = "console_login_form"
bond_id = "port_console_shell_to_login_form"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 20
callee_symbol = "console_recover_form"
callee_site = "console_recover_form"
bond_id = "port_console_shell_to_recover_form"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/auth/console_recover_form/console_recover_form.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 21
callee_symbol = "console_reset_form"
callee_site = "console_reset_form"
bond_id = "port_console_shell_to_reset_form"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/auth/console_reset_form/console_reset_form.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 22
callee_symbol = "console_signup_form"
callee_site = "console_signup_form"
bond_id = "port_console_shell_to_signup_form"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/auth/console_signup_form/console_signup_form.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 23
callee_symbol = "console_theme_provider"
callee_site = "console_theme_provider"
bond_id = "port_console_shell_to_theme_provider"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e008"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 24
callee_symbol = "console_ui_sonner"
callee_site = "console_ui_sonner"
bond_id = "port_console_shell_to_ui_sonner"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_sonner/console_ui_sonner.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e009"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 25
callee_symbol = "console_settings_page"
callee_site = "console_settings_page"
bond_id = "port_console_shell_to_settings_page"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/settings/console_settings_page/console_settings_page.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e010"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 26
callee_symbol = "console_items_panel"
callee_site = "console_items_panel"
bond_id = "port_console_shell_to_items_panel"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e011"
caller_symbol = "mountConsole"
caller_file = "spaces/console_tenant/impl/web_console/shell/console_shell_boot/console_shell_boot.ts"
caller_line = 30
callee_symbol = "console_app_layout"
callee_site = "console_app_layout"
bond_id = "port_console_shell_to_app_layout"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/shell/console_app_layout/console_app_layout.tsx"
target_start_line = 1
target_end_line = 1
