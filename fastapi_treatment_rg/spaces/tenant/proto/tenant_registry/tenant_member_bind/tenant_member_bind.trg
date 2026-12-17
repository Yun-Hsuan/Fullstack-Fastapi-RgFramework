[header]
schema_version = "2.0"
trg_id = "trg_tenant_member_bind_001"
rg_ref = "spaces/tenant/proto/tenant_registry/tenant_member_bind/tenant_member_bind.rg"
site_id = "tenant_member_bind"
law_rank = 0
lang = "python"
source_digest = "sha256:9fa62374c44ad7457808c684a1665cc4a98bb9e3822730139719c12fc4d86f40"

[[edges]]
edge_id = "e001"
caller_symbol = "resolve_tenant_scope"
caller_file = "spaces/tenant/impl/tenant_registry/tenant_member_bind/tenant_member_bind.py"
caller_line = 9
callee_symbol = "resolve_tenant_scope"
callee_site = "tenant_member_bind"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/tenant/impl/tenant_registry/tenant_member_bind/tenant_member_bind.py"
target_start_line = 25
target_end_line = 41
