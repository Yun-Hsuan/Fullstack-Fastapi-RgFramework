[header]
schema_version = "2.0"
trg_id = "trg_edge_utils_mail_001"
rg_ref = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.rg"
site_id = "edge_utils_mail"
law_rank = 0
lang = "python"
source_digest = "sha256:5093f1815423798deaee7b6379a72a6ac5de1647c96a9d752ee52b4054ebbfb5"

[[edges]]
edge_id = "e001"
caller_symbol = "build_utils_mail_router"
caller_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
caller_line = 59
callee_symbol = "build_utils_mail_router"
callee_site = "edge_utils_mail"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.py"
target_start_line = 59
target_end_line = 144
