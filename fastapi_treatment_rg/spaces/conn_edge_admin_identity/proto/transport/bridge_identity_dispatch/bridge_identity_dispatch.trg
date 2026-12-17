[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_dispatch_001"
rg_ref = "spaces/conn_edge_admin_identity/proto/transport/bridge_identity_dispatch/bridge_identity_dispatch.rg"
site_id = "bridge_identity_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:ef82c81a42084780b37fad58e2cb90b5bec7b4c2659536f3f874147e1bfaef4b"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 179
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 179
target_end_line = 185
