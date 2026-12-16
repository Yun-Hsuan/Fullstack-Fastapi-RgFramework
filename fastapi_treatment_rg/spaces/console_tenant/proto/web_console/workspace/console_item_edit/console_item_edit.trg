[header]
schema_version = "2.0"
trg_id = "trg_console_item_edit_001"
rg_ref = "spaces/console_tenant/proto/web_console/workspace/console_item_edit/console_item_edit.rg"
site_id = "console_item_edit"
law_rank = 0
lang = "typescript"
source_digest = "sha256:8bb1b2aa928d1661345826f15766359041146302157ad1431282640150a3aa5e"

[[edges]]
edge_id = "e001"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 47
callee_symbol = "ItemEdit"
callee_site = "console_item_edit"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
target_start_line = 47
target_end_line = 141

[[edges]]
edge_id = "e002"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 14
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_item_edit_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 15
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_item_edit_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 19
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_item_edit_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 20
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_item_edit_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 29
callee_symbol = "console_ui_dialog"
callee_site = "console_ui_dialog"
bond_id = "port_console_item_edit_to_ui_dialog"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dialog/console_ui_dialog.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 30
callee_symbol = "console_ui_dropdown"
callee_site = "console_ui_dropdown"
bond_id = "port_console_item_edit_to_ui_dropdown"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dropdown/console_ui_dropdown.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e008"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 31
callee_symbol = "console_ui_input"
callee_site = "console_ui_input"
bond_id = "port_console_item_edit_to_ui_input"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e009"
caller_symbol = "ItemEdit"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_edit/console_item_edit.tsx"
caller_line = 32
callee_symbol = "console_ui_label"
callee_site = "console_ui_label"
bond_id = "port_console_item_edit_to_ui_label"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_label/console_ui_label.tsx"
target_start_line = 1
target_end_line = 1
