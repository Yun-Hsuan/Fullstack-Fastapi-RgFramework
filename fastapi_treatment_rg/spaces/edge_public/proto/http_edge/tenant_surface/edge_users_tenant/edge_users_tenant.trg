[header]
schema_version = "2.0"
trg_id = "trg_edge_users_tenant_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.rg"
site_id = "edge_users_tenant"
law_rank = 0
lang = "python"
source_digest = "sha256:877759ddc5b20ca9027805fc797d2cd5ef218a2f87562283309ac2a818e1a22e"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_tenant_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
caller_line = 54
callee_symbol = "build_users_tenant_router"
callee_site = "edge_users_tenant"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.py"
target_start_line = 54
target_end_line = 300
