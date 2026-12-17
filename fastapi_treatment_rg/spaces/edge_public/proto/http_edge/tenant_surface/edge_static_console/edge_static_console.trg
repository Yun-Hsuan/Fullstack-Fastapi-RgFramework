[header]
schema_version = "2.0"
trg_id = "trg_edge_static_console_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_console/edge_static_console.rg"
site_id = "edge_static_console"
law_rank = 0
lang = "python"
source_digest = "sha256:afb75ffd5d18a21bb23b42d016313addfab107684efea61d0b48cc1519ddc315"

[[edges]]
edge_id = "e001"
caller_symbol = "mount_console_spa"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
caller_line = 26
callee_symbol = "mount_console_spa"
callee_site = "edge_static_console"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
target_start_line = 42
target_end_line = 52

[[edges]]
edge_id = "e002"
caller_symbol = "console_dist_dir"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
caller_line = 27
callee_symbol = "console_dist_dir"
callee_site = "edge_static_console"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
target_start_line = 36
target_end_line = 39

[[edges]]
edge_id = "e003"
caller_symbol = "console_dist_dir"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_static_console/edge_static_console.py"
caller_line = 22
callee_symbol = "dispatch"
callee_site = "bridge_edge_public_console_tenant_dispatch"
bond_id = "@S_conn_edge_public_console_tenant"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_console_tenant/impl/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.py"
target_start_line = 10
target_end_line = 10
