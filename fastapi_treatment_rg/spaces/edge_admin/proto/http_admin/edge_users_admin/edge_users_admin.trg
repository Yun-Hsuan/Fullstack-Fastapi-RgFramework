[header]
schema_version = "2.0"
trg_id = "trg_edge_users_admin_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_users_admin/edge_users_admin.rg"
site_id = "edge_users_admin"
law_rank = 0
lang = "python"
source_digest = "sha256:dea9d977fc04bdb9ca6513492118d1431ff4442fc6a15ab3e4587dd268f9369a"

[[edges]]
edge_id = "e001"
caller_symbol = "build_users_admin_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
caller_line = 62
callee_symbol = "build_users_admin_router"
callee_site = "edge_users_admin"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
target_start_line = 62
target_end_line = 383
