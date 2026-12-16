[header]
schema_version = "2.0"
trg_id = "trg_console_password_change_001"
rg_ref = "spaces/console_tenant/proto/web_console/settings/console_password_change/console_password_change.rg"
site_id = "console_password_change"
law_rank = 0
lang = "typescript"
source_digest = "sha256:fbdeff4b291c88195e53424cbebd516c4d442964fbdfadbb721476e7fd086979"

[[edges]]
edge_id = "e001"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 93
callee_symbol = "PasswordChange"
callee_site = "console_password_change"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
target_start_line = 93
target_end_line = 167

[[edges]]
edge_id = "e002"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 12
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_password_change_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 13
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_password_change_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 17
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_password_change_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 18
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_password_change_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 19
callee_symbol = "console_ui_input"
callee_site = "console_ui_input"
bond_id = "port_console_password_change_to_ui_input"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "PasswordChange"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
caller_line = 20
callee_symbol = "console_ui_label"
callee_site = "console_ui_label"
bond_id = "port_console_password_change_to_ui_label"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_label/console_ui_label.tsx"
target_start_line = 1
target_end_line = 1
