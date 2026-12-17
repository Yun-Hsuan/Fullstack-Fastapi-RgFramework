[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_dispatch_001"
rg_ref = "spaces/conn_edge_public_identity/proto/transport/bridge_identity_dispatch/bridge_identity_dispatch.rg"
site_id = "bridge_identity_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:9af1df5020c7e08ffac930687945455337214c1b47472f1c9df0f5becbc8ef5e"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 204
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 204
target_end_line = 210
