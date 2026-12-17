[header]
schema_version = "2.0"
trg_id = "trg_bridge_workspace_dispatch_001"
rg_ref = "spaces/conn_edge_admin_workspace/proto/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.rg"
site_id = "bridge_workspace_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:81f297a967ab6e9cd92b758cdcd1e9ec752f7f6bee6d2c14a87b3f36d14d7e01"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_admin_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
caller_line = 100
callee_symbol = "dispatch"
callee_site = "bridge_workspace_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_workspace/impl/transport/bridge_workspace_dispatch/bridge_workspace_dispatch.py"
target_start_line = 100
target_end_line = 106
