[header]
schema_version = "2.0"
trg_id = "trg_edge_recover_html_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_recover_html/edge_recover_html.rg"
site_id = "edge_recover_html"
law_rank = 0
lang = "python"
source_digest = "sha256:7412c29cc2cc5235d710deeda9a9083cb24905639dd533fdab1f62a4d5fc37f3"

[[edges]]
edge_id = "e001"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 45
callee_symbol = "build_recover_html_router"
callee_site = "edge_recover_html"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
target_start_line = 45
target_end_line = 141

[[edges]]
edge_id = "e002"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 53
callee_symbol = "dispatch"
callee_site = "bridge_identity_dispatch"
bond_id = "@S_conn_edge_admin_identity"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_identity/impl/transport/bridge_identity_dispatch/bridge_identity_dispatch.py"
target_start_line = 161
target_end_line = 161

[[edges]]
edge_id = "e003"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 57
callee_symbol = "dispatch"
callee_site = "bridge_directory_dispatch"
bond_id = "@S_conn_edge_admin_directory"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_directory/impl/transport/bridge_directory_dispatch/bridge_directory_dispatch.py"
target_start_line = 122
target_end_line = 122

[[edges]]
edge_id = "e004"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 61
callee_symbol = "dispatch"
callee_site = "bridge_access_dispatch"
bond_id = "@S_conn_edge_admin_access"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_admin_access/impl/transport/bridge_access_dispatch/bridge_access_dispatch.py"
target_start_line = 59
target_end_line = 59
