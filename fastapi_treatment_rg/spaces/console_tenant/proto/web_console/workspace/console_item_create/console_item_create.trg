[header]
schema_version = "2.0"
trg_id = "trg_console_item_create_001"
rg_ref = "spaces/console_tenant/proto/web_console/workspace/console_item_create/console_item_create.rg"
site_id = "console_item_create"
law_rank = 0
lang = "typescript"
source_digest = "sha256:af769451f2741ecdbe3aae72d1d55bdcf5dcfb6a7acce5c91692c6b1703a4777"

[[edges]]
edge_id = "e001"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 45
callee_symbol = "ItemCreate"
callee_site = "console_item_create"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
target_start_line = 45
target_end_line = 130

[[edges]]
edge_id = "e002"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 13
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_item_create_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 14
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_item_create_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 18
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_item_create_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 19
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_item_create_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 29
callee_symbol = "console_ui_dialog"
callee_site = "console_ui_dialog"
bond_id = "port_console_item_create_to_ui_dialog"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_dialog/console_ui_dialog.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 30
callee_symbol = "console_ui_input"
callee_site = "console_ui_input"
bond_id = "port_console_item_create_to_ui_input"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e008"
caller_symbol = "ItemCreate"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
caller_line = 31
callee_symbol = "console_ui_label"
callee_site = "console_ui_label"
bond_id = "port_console_item_create_to_ui_label"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_label/console_ui_label.tsx"
target_start_line = 1
target_end_line = 1
