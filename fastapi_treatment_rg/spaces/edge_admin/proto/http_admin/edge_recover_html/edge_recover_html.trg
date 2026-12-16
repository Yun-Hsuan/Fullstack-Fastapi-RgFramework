[header]
schema_version = "2.0"
trg_id = "trg_edge_recover_html_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_recover_html/edge_recover_html.rg"
site_id = "edge_recover_html"
law_rank = 0
lang = "python"
source_digest = "sha256:bc7b3e65b67a72abc45a4467d3310fba9d4e43eb096f1012da2a4c0b685bb6c9"

[[edges]]
edge_id = "e001"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 38
callee_symbol = "build_recover_html_router"
callee_site = "edge_recover_html"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
target_start_line = 38
target_end_line = 143

[[edges]]
edge_id = "e002"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 57
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e003"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 66
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e004"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 82
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "@S_conn_edge_admin_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e005"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 109
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 36
target_end_line = 36

[[edges]]
edge_id = "e006"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 119
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e007"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 127
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 25
target_end_line = 25
