[header]
schema_version = "2.0"
trg_id = "trg_edge_recover_html_001"
rg_ref = "spaces/edge_admin/proto/http_admin/edge_recover_html/edge_recover_html.rg"
site_id = "edge_recover_html"
law_rank = 0
lang = "python"
source_digest = "sha256:0004a0eb38a2959fa75b667bc951a6d9ee7d101c347ad478b4f382bc315df56e"

[[edges]]
edge_id = "e001"
caller_symbol = "build_recover_html_router"
caller_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
caller_line = 23
callee_symbol = "build_recover_html_router"
callee_site = "edge_recover_html"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_admin/impl/http_admin/edge_recover_html/edge_recover_html.py"
target_start_line = 23
target_end_line = 111
