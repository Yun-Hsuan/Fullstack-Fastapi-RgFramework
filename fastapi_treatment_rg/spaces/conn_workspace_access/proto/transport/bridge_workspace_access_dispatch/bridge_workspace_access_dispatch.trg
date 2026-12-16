[header]
schema_version = "2.0"
trg_id = "trg_bridge_workspace_access_dispatch_001"
rg_ref = "spaces/conn_workspace_access/proto/transport/bridge_workspace_access_dispatch/bridge_workspace_access_dispatch.rg"
site_id = "bridge_workspace_access_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:20d2d6788ebc0a4b47e24e49f87f59d9e4eb135122378c69448c005844a9b110"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_workspace_access/impl/transport/bridge_workspace_access_dispatch/bridge_workspace_access_dispatch.py"
caller_line = 8
callee_symbol = "dispatch"
callee_site = "bridge_workspace_access_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_workspace_access/impl/transport/bridge_workspace_access_dispatch/bridge_workspace_access_dispatch.py"
target_start_line = 8
target_end_line = 11
