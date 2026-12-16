[header]
schema_version = "2.0"
trg_id = "trg_edge_utils_health_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_health/edge_utils_health.rg"
site_id = "edge_utils_health"
law_rank = 0
lang = "python"
source_digest = "sha256:cf3496980540c9b2495976020b422b0410c32244e84933e4df9101b3a65e331d"

[[edges]]
edge_id = "e001"
caller_symbol = "health_check"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
caller_line = 8
callee_symbol = "health_check"
callee_site = "edge_utils_health"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
target_start_line = 8
target_end_line = 11

[[edges]]
edge_id = "e002"
caller_symbol = "build_health_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
caller_line = 12
callee_symbol = "build_health_router"
callee_site = "edge_utils_health"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_health/edge_utils_health.py"
target_start_line = 12
target_end_line = 20
