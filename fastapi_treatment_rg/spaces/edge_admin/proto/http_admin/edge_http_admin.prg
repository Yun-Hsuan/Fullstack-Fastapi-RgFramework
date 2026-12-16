[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_http_admin"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "edge"
aggregate = "http"
action = "admin"

[layout]
proto_dir = "spaces/edge_admin/proto/http_admin"
impl_dir = "spaces/edge_admin/impl/http_admin"
test_dir = "spaces/edge_admin/test/http_admin"

[[sites]]
role = "ADAPTER"
impl_file = "edge_recover_html.py"
interface_file = "NONE"
rg_file = "spaces/edge_admin/proto/http_admin/edge_recover_html/edge_recover_html.rg"
trg_file = "spaces/edge_admin/proto/http_admin/edge_recover_html/edge_recover_html.trg"
topo_subdir = "NONE"
intent = "Superuser password-recovery HTML content route"

[sites.cka_binding]
domain = "edge"
aggregate = "recover"
action = "html"

[[sites]]
role = "ADAPTER"
impl_file = "edge_users_admin.py"
interface_file = "NONE"
rg_file = "spaces/edge_admin/proto/http_admin/edge_users_admin/edge_users_admin.rg"
trg_file = "spaces/edge_admin/proto/http_admin/edge_users_admin/edge_users_admin.trg"
topo_subdir = "NONE"
intent = "Superuser /users CRUD admin routes"

[sites.cka_binding]
domain = "edge"
aggregate = "users"
action = "admin"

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
]

[domain_invariants]
rules = [
  "Admin/superuser HTTP only; baseline is_superuser gates",
  "No business SoR tables in edge_admin SPACE",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 4 DRAFT promote from edge_public http_admin",
]
