[header]
schema_version = "2.0"
trg_id = "trg_tenant_member_bind_001"
rg_ref = "spaces/tenant/proto/tenant_registry/tenant_member_bind/tenant_member_bind.rg"
site_id = "tenant_member_bind"
law_rank = 0
lang = "python"
source_digest = "sha256:e4acf5e916c0c14461274b6b0609af86c4db00dad3453294f5e7cec1213b9d22"

[[edges]]
edge_id = "e001"
caller_symbol = "resolve_tenant_scope"
caller_file = "spaces/tenant/impl/tenant_registry/tenant_member_bind/tenant_member_bind.py"
caller_line = 25
callee_symbol = "resolve_tenant_scope"
callee_site = "tenant_member_bind"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/tenant/impl/tenant_registry/tenant_member_bind/tenant_member_bind.py"
target_start_line = 25
target_end_line = 41
