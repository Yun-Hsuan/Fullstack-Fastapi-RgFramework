[header]
schema_version = "2.0"
trg_id = "trg_console_account_delete_001"
rg_ref = "spaces/console_tenant/proto/web_console/settings/console_account_delete/console_account_delete.rg"
site_id = "console_account_delete"
law_rank = 0
lang = "typescript"
source_digest = "sha256:1eaf9d6e5b4c8f6d1f95a40dd441464c4944ed85ca0d2b2c89392a01ea0d9d8e"

[[edges]]
edge_id = "e001"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 35
callee_symbol = "AccountDelete"
callee_site = "console_account_delete"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
target_start_line = 35
target_end_line = 103

[[edges]]
edge_id = "e002"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 10
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_account_delete_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 11
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_account_delete_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 15
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_account_delete_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 16
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_account_delete_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "AccountDelete"
caller_file = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
caller_line = 26
callee_symbol = "console_ui_dialog"
callee_site = "console_ui_dialog"
bond_id = "port_console_account_delete_to_ui_dialog"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dialog/console_ui_dialog.tsx"
target_start_line = 1
target_end_line = 1
