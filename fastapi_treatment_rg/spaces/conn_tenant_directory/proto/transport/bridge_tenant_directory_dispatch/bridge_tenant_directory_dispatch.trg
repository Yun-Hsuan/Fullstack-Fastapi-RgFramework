[header]
schema_version = "2.0"
trg_id = "trg_bridge_tenant_directory_dispatch_001"
rg_ref = "spaces/conn_tenant_directory/proto/transport/bridge_tenant_directory_dispatch/bridge_tenant_directory_dispatch.rg"
site_id = "bridge_tenant_directory_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:c5803773d70da321c2119c0bae4d86a2cc810c5003509342837d7f92f873d9fb"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_tenant_directory/impl/transport/bridge_tenant_directory_dispatch/bridge_tenant_directory_dispatch.py"
caller_line = 10
callee_symbol = "dispatch"
callee_site = "bridge_tenant_directory_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_tenant_directory/impl/transport/bridge_tenant_directory_dispatch/bridge_tenant_directory_dispatch.py"
target_start_line = 10
target_end_line = 15
