[header]
schema_version = "2.0"
trg_id = "trg_edge_items_route_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_items_route/edge_items_route.rg"
site_id = "edge_items_route"
law_rank = 0
lang = "python"
source_digest = "sha256:56643827046cdf2ba5de4f6e323540c85abcf8e2e611eaf5bab6cb578228d577"

[[edges]]
edge_id = "e001"
caller_symbol = "build_items_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
caller_line = 47
callee_symbol = "build_items_router"
callee_site = "edge_items_route"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_items_route/edge_items_route.py"
target_start_line = 47
target_end_line = 206
