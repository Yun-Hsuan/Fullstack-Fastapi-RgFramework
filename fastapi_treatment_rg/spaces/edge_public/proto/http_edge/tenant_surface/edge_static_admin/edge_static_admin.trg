[header]
schema_version = "2.0"
trg_id = "trg_edge_static_admin_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_admin/edge_static_admin.rg"
site_id = "edge_static_admin"
law_rank = 0
lang = "python"
source_digest = "sha256:fb0259d979f1415141edc0344007e82bf35b2b0a9135937027ec6b3864201f0a"

[[edges]]
edge_id = "e001"
caller_symbol = "mount_admin_spa"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
caller_line = 26
callee_symbol = "mount_admin_spa"
callee_site = "edge_static_admin"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
target_start_line = 42
target_end_line = 52

[[edges]]
edge_id = "e002"
caller_symbol = "admin_dist_dir"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
caller_line = 27
callee_symbol = "admin_dist_dir"
callee_site = "edge_static_admin"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
target_start_line = 36
target_end_line = 39

[[edges]]
edge_id = "e003"
caller_symbol = "admin_dist_dir"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_admin/edge_static_admin.py"
caller_line = 22
callee_symbol = "dispatch"
callee_site = "bridge_edge_public_console_admin_dispatch"
bond_id = "@S_conn_edge_public_console_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_console_admin/impl/transport/bridge_edge_public_console_admin_dispatch/bridge_edge_public_console_admin_dispatch.py"
target_start_line = 10
target_end_line = 10
