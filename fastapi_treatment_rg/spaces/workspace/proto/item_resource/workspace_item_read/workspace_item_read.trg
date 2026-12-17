[header]
schema_version = "2.0"
trg_id = "trg_workspace_item_read_001"
rg_ref = "spaces/workspace/proto/item_resource/workspace_item_read/workspace_item_read.rg"
site_id = "workspace_item_read"
law_rank = 0
lang = "python"
source_digest = "sha256:cc4aa9f2d2cfe28e77cff59d2016c1c98a1899c4ad63b6d85d33fd250ba42e52"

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
target_end_line = 22
