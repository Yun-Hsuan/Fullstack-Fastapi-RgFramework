[header]
schema_version = "2.0"
trg_id = "trg_bridge_edge_admin_dispatch_001"
rg_ref = "spaces/conn_edge_public_edge_admin/proto/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.rg"
site_id = "bridge_edge_admin_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:b82db0ca6c191ffc206e872b40b717483be0d720dc616e0ffda5cf454812cc75"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
caller_line = 39
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 39
target_end_line = 45
