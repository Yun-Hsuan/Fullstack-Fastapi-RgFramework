[header]
schema_version = "2.0"
trg_id = "trg_edge_settings_load_001"
rg_ref = "spaces/edge_public/proto/http_edge/edge_settings_load/edge_settings_load.rg"
site_id = "edge_settings_load"
law_rank = 0
lang = "python"
source_digest = "sha256:9f55cf3816171a6b5b4a366411c28bb8b5ae719778d61780274441505de13a0f"

[[edges]]
edge_id = "e001"
caller_symbol = "AppSettings"
caller_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
caller_line = 11
callee_symbol = "AppSettings"
callee_site = "edge_settings_load"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
target_start_line = 11
target_end_line = 22

[[edges]]
edge_id = "e002"
caller_symbol = "load_settings"
caller_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
caller_line = 36
callee_symbol = "load_settings"
callee_site = "edge_settings_load"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
target_start_line = 36
target_end_line = 56
