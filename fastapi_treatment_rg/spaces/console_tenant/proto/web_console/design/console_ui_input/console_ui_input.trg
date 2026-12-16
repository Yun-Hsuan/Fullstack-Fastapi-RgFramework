[header]
schema_version = "2.0"
trg_id = "trg_console_ui_input_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_ui_input/console_ui_input.rg"
site_id = "console_ui_input"
law_rank = 0
lang = "typescript"
source_digest = "sha256:408cc99b585c9abb3d0fbd168da369367640fae889d260e78d02c240475c524d"

[[edges]]
edge_id = "e001"
caller_symbol = "Input"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
caller_line = 5
callee_symbol = "Input"
callee_site = "console_ui_input"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_input/console_ui_input.tsx"
target_start_line = 5
target_end_line = 22
