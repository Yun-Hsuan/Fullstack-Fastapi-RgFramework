[header]
schema_version = "2.0"
trg_id = "trg_console_data_table_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_data_table/console_data_table.rg"
site_id = "console_data_table"
law_rank = 0
lang = "typescript"
source_digest = "sha256:bdd704fc64b31b6b962b4199bb9bdb62d64a277f6f1d4037d1eab6ca52ce9db3"

[[edges]]
edge_id = "e001"
caller_symbol = "DataTable"
caller_file = "spaces/console_tenant/impl/web_console/design/console_data_table/console_data_table.tsx"
caller_line = 17
callee_symbol = "console_ui_button"
callee_site = "console_ui_button"
bond_id = "port_console_data_table_to_ui_button"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_button/console_ui_button.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e002"
caller_symbol = "DataTable"
caller_file = "spaces/console_tenant/impl/web_console/design/console_data_table/console_data_table.tsx"
caller_line = 24
callee_symbol = "console_ui_select"
callee_site = "console_ui_select"
bond_id = "port_console_data_table_to_ui_select"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_select/console_ui_select.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "DataTable"
caller_file = "spaces/console_tenant/impl/web_console/design/console_data_table/console_data_table.tsx"
caller_line = 32
callee_symbol = "console_ui_table"
callee_site = "console_ui_table"
bond_id = "port_console_data_table_to_ui_table"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_table/console_ui_table.tsx"
target_start_line = 1
target_end_line = 1
