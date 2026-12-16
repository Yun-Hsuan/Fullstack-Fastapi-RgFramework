[header]
schema_version = "2.0"
trg_id = "trg_bridge_edge_public_console_tenant_dispatch_001"
rg_ref = "spaces/conn_edge_public_console_tenant/proto/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.rg"
site_id = "bridge_edge_public_console_tenant_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:88f23b9d4c8bf4a434c513ca747e84650491ddea6fdb041d40346fc1015ec0a8"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_console_tenant/impl/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.py"
caller_line = 10
callee_symbol = "dispatch"
callee_site = "bridge_edge_public_console_tenant_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_console_tenant/impl/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.py"
target_start_line = 10
target_end_line = 14
