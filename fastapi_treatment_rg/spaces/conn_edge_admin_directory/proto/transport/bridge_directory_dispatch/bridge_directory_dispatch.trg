[header]
schema_version = "2.0"
trg_id = "trg_bridge_directory_dispatch_001"
rg_ref = "spaces/conn_edge_admin_directory/proto/transport/bridge_directory_dispatch/bridge_directory_dispatch.rg"
site_id = "bridge_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:5312a9f70179def4e30ff3dbdf7651a20df9c92c90373298a74e4267a14a0294"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 93
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 93
target_end_line = 99
