[header]
schema_version = "2.0"
trg_id = "trg_bridge_access_dispatch_001"
rg_ref = "spaces/conn_edge_public_access/proto/transport/bridge_access_dispatch/bridge_access_dispatch.rg"
site_id = "bridge_access_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:e0b379bef1c2162d2315cb8d31c4fb0ed7c70ad7cf7e70ad26358e495bea6256"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
caller_line = 59
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 59
target_end_line = 64

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
caller_line = 41
callee_symbol = "require_superuser"
callee_site = "access_superuser_check"
bond_id = "@S_conn_edge_public_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/access/impl/authz_policy/access_superuser_check/access_superuser_check.py"
target_start_line = 13
target_end_line = 13
