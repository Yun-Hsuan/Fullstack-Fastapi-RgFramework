[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_directory_dispatch_001"
rg_ref = "spaces/conn_identity_directory/proto/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.rg"
site_id = "bridge_identity_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:be40f5da528c0da6b896717ebb1fc989cd7263c362d50d5954f50138ca8d129d"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
caller_line = 75
callee_symbol = "dispatch"
callee_site = "bridge_identity_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_identity_directory/impl/transport/bridge_identity_directory_dispatch/bridge_identity_directory_dispatch.py"
target_start_line = 75
target_end_line = 81
