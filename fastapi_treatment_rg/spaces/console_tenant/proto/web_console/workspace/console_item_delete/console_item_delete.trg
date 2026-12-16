[header]
schema_version = "2.0"
trg_id = "trg_console_item_delete_001"
rg_ref = "spaces/console_tenant/proto/web_console/workspace/console_item_delete/console_item_delete.rg"
site_id = "console_item_delete"
law_rank = 0
lang = "typescript"
source_digest = "sha256:8432526452f721b2850f5ae9c9a23ab9e719862ce00b499f599ba4c6a9e26481"

[[edges]]
edge_id = "e001"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 34
callee_symbol = "ItemDelete"
callee_site = "console_item_delete"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
target_start_line = 34
target_end_line = 96

[[edges]]
edge_id = "e002"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 10
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_item_delete_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 11
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_item_delete_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 15
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_item_delete_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 16
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_item_delete_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 25
callee_symbol = "console_ui_dialog"
callee_site = "console_ui_dialog"
bond_id = "port_console_item_delete_to_ui_dialog"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dialog/console_ui_dialog.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "ItemDelete"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_delete/console_item_delete.tsx"
caller_line = 26
callee_symbol = "console_ui_dropdown"
callee_site = "console_ui_dropdown"
bond_id = "port_console_item_delete_to_ui_dropdown"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
target_start_line = 1
target_end_line = 1
