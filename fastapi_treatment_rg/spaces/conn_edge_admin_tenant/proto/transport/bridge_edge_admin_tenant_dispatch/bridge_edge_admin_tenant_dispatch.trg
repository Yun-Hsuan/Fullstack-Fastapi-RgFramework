[header]
schema_version = "2.0"
trg_id = "trg_bridge_edge_admin_tenant_dispatch_001"
rg_ref = "spaces/conn_edge_admin_tenant/proto/transport/bridge_edge_admin_tenant_dispatch/bridge_edge_admin_tenant_dispatch.rg"
site_id = "bridge_edge_admin_tenant_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:c5803773d70da321c2119c0bae4d86a2cc810c5003509342837d7f92f873d9fb"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_admin_tenant/impl/transport/bridge_edge_admin_tenant_dispatch/bridge_edge_admin_tenant_dispatch.py"
caller_line = 10
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_tenant_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_tenant/impl/transport/bridge_edge_admin_tenant_dispatch/bridge_edge_admin_tenant_dispatch.py"
target_start_line = 10
target_end_line = 15
