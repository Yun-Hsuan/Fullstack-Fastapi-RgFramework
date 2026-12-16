[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_http_edge"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "edge"
aggregate = "http"
action = "edge"

[layout]
proto_dir = "spaces/edge_public/proto/http_edge"
impl_dir = "spaces/edge_public/impl/http_edge"
test_dir = "spaces/edge_public/test/http_edge"

[[subplanes]]
cka = "edge.tenant.surface"
prg_path = "spaces/edge_public/proto/http_edge/tenant_surface/edge_tenant_surface.prg"
intent = "Tenant-facing HTTP surface; Phase 4 stays on edge_public"

[[sites]]
role = "ADAPTER"
impl_file = "edge_settings_load.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/edge_settings_load/edge_settings_load.rg"
trg_file = "spaces/edge_public/proto/http_edge/edge_settings_load/edge_settings_load.trg"
topo_subdir = "NONE"
intent = "Load HTTP AppSettings from process env; inject into compose"

[sites.cka_binding]
domain = "edge"
aggregate = "settings"
action = "load"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_settings_load"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_settings_load"
intent = "create_phase3a_app loads AppSettings via SAME_PLANE_PORT"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["DOMAIN_CORE", "PORT", "ADAPTER"]

[contract_syntax_profile.rg_profile.predicates]
hoare_mode = "OPTIONAL"
algorithm_bounds = "REQUIRED"
banned_ast_policy = "REQUIRED"

[contract_syntax_profile.rg_profile.rg_vocabulary.extensions]
strategy_tokens = []
banned_ast_categories = []
memory_policy_tokens = []
ownership_model_tokens = []
failure_mode_subset = []

[contract_syntax_profile.rg_profile.rg_vocabulary.host_ast_map]

[contract_syntax_profile.trg_profile.trg_vocabulary.extensions]
mechanism_tokens = []
bond_id_tokens = []
callee_site_tokens = []

[contract_syntax_profile.trg_profile.trg_vocabulary.column_map]

[naming_law]
impl_leaf_pattern = "<stem>.py"
export_spelling = "snake_case"
host_manifests = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = [
  "NETWORK",
  "PROCESS_ENV",
]

[domain_invariants]
rules = [
  "No business SoR tables in edge SPACE",
  "Admin HTTP lives in @S_edge_admin; compose via CONNECTOR_SPACE",
  "Fail-loud router registry; no speculative default into tenant_surface",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

