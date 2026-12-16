[header]
schema_version = "2.0"
trg_id = "trg_console_item_actions_001"
rg_ref = "spaces/console_tenant/proto/web_console/workspace/console_item_actions/console_item_actions.rg"
site_id = "console_item_actions"
law_rank = 0
lang = "typescript"
source_digest = "sha256:5e96a4f387731f7b89b7cc3ea171d99067a134d78e9ebc300b39681a42d65f9b"

[[edges]]
edge_id = "e001"
caller_symbol = "ItemActionsMenu"
caller_file = "spaces/console_tenant/impl/web_console/workspace/console_item_actions/console_item_actions.tsx"
caller_line = 22
callee_symbol = "ItemActionsMenu"
callee_site = "console_item_actions"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/workspace/console_item_actions/console_item_actions.tsx"
target_start_line = 22
target_end_line = 54
