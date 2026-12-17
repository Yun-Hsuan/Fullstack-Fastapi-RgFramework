[header]
schema_version = "2.0"
trg_id = "trg_bridge_identity_dispatch_001"
rg_ref = "spaces/conn_edge_public_identity/proto/transport/bridge_identity_dispatch/bridge_identity_dispatch.rg"
site_id = "bridge_identity_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:7de04874efb182a0a4e614b203f51b856b372e5a0066410c51d8ed93faeedb77"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
caller_line = 179
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 179
target_end_line = 185
