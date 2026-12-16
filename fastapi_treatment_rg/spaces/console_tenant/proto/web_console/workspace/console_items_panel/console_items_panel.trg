[header]
schema_version = "2.0"
trg_id = "trg_console_items_panel_001"
rg_ref = "spaces/console_tenant/proto/web_console/workspace/console_items_panel/console_items_panel.rg"
site_id = "console_items_panel"
law_rank = 0
lang = "typescript"
source_digest = "sha256:7059b1f05fe382392effaa0facf138863517c0a012b5c8b35b389dad08b0dabe"

[[edges]]
edge_id = "e001"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 26
callee_symbol = "ItemsPanel"
callee_site = "console_items_panel"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
target_start_line = 26
target_end_line = 139

[[edges]]
edge_id = "e002"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 12
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_items_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 16
callee_symbol = "console_data_table"
callee_site = "console_data_table"
bond_id = "port_console_items_panel_to_data_table"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_data_table/console_data_table.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 17
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_items_panel_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e005"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 18
callee_symbol = "console_toast_notify"
callee_site = "console_toast_notify"
bond_id = "port_console_items_panel_to_toast_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e006"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 19
callee_symbol = "console_item_actions"
callee_site = "console_item_actions"
bond_id = "port_console_items_panel_to_item_actions"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_actions/console_item_actions.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e007"
caller_symbol = "ItemsPanel"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_items_panel/console_items_panel.tsx"
caller_line = 20
callee_symbol = "console_item_create"
callee_site = "console_item_create"
bond_id = "port_console_items_panel_to_item_create"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_create/console_item_create.tsx"
target_start_line = 1
target_end_line = 1
