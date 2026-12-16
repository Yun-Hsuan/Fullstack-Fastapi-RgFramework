[header]
schema_version = "2.0"
trg_id = "trg_bridge_access_dispatch_001"
rg_ref = "spaces/conn_edge_public_access/proto/transport/bridge_access_dispatch/bridge_access_dispatch.rg"
site_id = "bridge_access_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:35bb3d4e01fd0f22e4f3f4caefeda5858b7cc0ce66cd9dee041047c0be176b3b"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
caller_line = 25
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 25
target_end_line = 41

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
caller_line = 34
callee_symbol = "require_superuser"
callee_site = "access_superuser_check"
bond_id = "@S_conn_edge_public_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/access/impl/authz_policy/access_superuser_check/access_superuser_check.py"
target_start_line = 1
target_end_line = 1
