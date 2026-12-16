[header]
schema_version = "2.0"
trg_id = "trg_bridge_edge_admin_dispatch_001"
rg_ref = "spaces/conn_edge_public_edge_admin/proto/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.rg"
site_id = "bridge_edge_admin_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:219df0f03a42f8be78956c4ab8ea9ba62ae032ad559878a432bbb708740ba62b"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
caller_line = 25
callee_symbol = "dispatch"
callee_site = "bridge_edge_admin_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
target_start_line = 25
target_end_line = 52

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
caller_line = 32
callee_symbol = "build_users_admin_router"
callee_site = "edge_users_admin"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_users_admin/edge_users_admin.py"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_edge_admin/impl/transport/bridge_edge_admin_dispatch/bridge_edge_admin_dispatch.py"
caller_line = 45
callee_symbol = "build_recover_html_router"
callee_site = "edge_recover_html"
bond_id = "@S_conn_edge_public_edge_admin"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
target_start_line = 1
target_end_line = 1
