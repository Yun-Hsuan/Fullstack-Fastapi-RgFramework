[header]
schema_version = "2.0"
trg_id = "trg_bridge_directory_dispatch_001"
rg_ref = "spaces/conn_edge_public_directory/proto/transport/bridge_directory_dispatch/bridge_directory_dispatch.rg"
site_id = "bridge_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:af6aa25f4889e060a8c13c5f025a143b2f7cdcd8217fdf95740e5602e7d58317"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
caller_line = 93
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 93
target_end_line = 99
