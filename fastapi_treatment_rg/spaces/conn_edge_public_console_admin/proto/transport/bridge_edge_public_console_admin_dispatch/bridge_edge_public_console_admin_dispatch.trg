[header]
schema_version = "2.0"
trg_id = "trg_bridge_edge_public_console_admin_dispatch_001"
rg_ref = "spaces/conn_edge_public_console_admin/proto/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.rg"
site_id = "bridge_edge_public_console_admin_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:8df4f0af6d71d09575aa63cb6e2927512f590a4a7508139eec0edf9bf2957fdb"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py"
caller_line = 10
callee_symbol = "dispatch"
callee_site = "bridge_edge_public_console_admin_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py"
target_start_line = 10
target_end_line = 15
