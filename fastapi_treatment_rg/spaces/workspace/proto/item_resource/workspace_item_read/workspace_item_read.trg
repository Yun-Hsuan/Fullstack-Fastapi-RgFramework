[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_read_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_read/workspace_item_read.rg"
site_id = "workspace_item_read"
law_rank = 0
lang = "python"
source_digest = "sha256:3c540654778ff06f7c55c3359d2d5885cc204209da4e238a19149a3183196894"

[[edges]]
edge_id = "e001"
caller_symbol = "read_item"
caller_file = "spaces/workspace/impl/item_resource/workspace_item_read/workspace_item_read.py"
caller_line = 8
callee_symbol = "read_item"
callee_site = "workspace_item_read"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/workspace/impl/item_resource/workspace_item_read/workspace_item_read.py"
target_start_line = 8
target_end_line = 21
