[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 5
plane_id = "@P_http_edge"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "edge.http.edge"

[identity.cka_binding]
domain = "edge"
aggregate = "tenant"
action = "surface"

[layout]
proto_dir = "spaces/edge_public/proto/http_edge/tenant_surface"
impl_dir = "spaces/edge_public/impl/http_edge/tenant_surface"
test_dir = "spaces/edge_public/test/http_edge/tenant_surface"


[[sites]]
role = "ADAPTER"
impl_file = "edge_login_route.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_login_route/edge_login_route.trg"
topo_subdir = "NONE"
intent = "Phase 3A site edge_login_route"

[sites.cka_binding]
domain = "edge"
aggregate = "login"
action = "route"

[[sites]]
role = "ADAPTER"
impl_file = "edge_utils_health.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_health/edge_utils_health.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_health/edge_utils_health.trg"
topo_subdir = "NONE"
intent = "Phase 3A site edge_utils_health"

[sites.cka_binding]
domain = "edge"
aggregate = "utils"
action = "health"


[[sites]]
role = "ADAPTER"
impl_file = "edge_users_tenant.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_users_tenant/edge_users_tenant.trg"
topo_subdir = "NONE"
intent = "Phase 3B site edge_users_tenant"

[sites.cka_binding]
domain = "edge"
aggregate = "users"
action = "tenant"


[[sites]]
role = "ADAPTER"
impl_file = "edge_items_route.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_items_route/edge_items_route.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_items_route/edge_items_route.trg"
topo_subdir = "NONE"
intent = "Phase 3C site edge_items_route"

[sites.cka_binding]
domain = "edge"
aggregate = "items"
action = "route"

[[sites]]
role = "ADAPTER"
impl_file = "edge_utils_mail.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_utils_mail/edge_utils_mail.trg"
topo_subdir = "NONE"
intent = "Phase 3D site edge_utils_mail"

[sites.cka_binding]
domain = "edge"
aggregate = "utils"
action = "mail"

[[sites]]
role = "ADAPTER"
impl_file = "edge_static_console.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_console/edge_static_console.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_console/edge_static_console.trg"
topo_subdir = "NONE"
intent = "Mount built console SPA at / after /api/v1 routers"

[sites.cka_binding]
domain = "edge"
aggregate = "static"
action = "console"

[[sites]]
role = "ADAPTER"
impl_file = "edge_static_admin.py"
interface_file = "NONE"
rg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_admin/edge_static_admin.rg"
trg_file = "spaces/edge_public/proto/http_edge/tenant_surface/edge_static_admin/edge_static_admin.trg"
topo_subdir = "NONE"
intent = "Mount built admin SPA at /admin before tenant /"

[sites.cka_binding]
domain = "edge"
aggregate = "static"
action = "admin"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_utils_health"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_utils_health"
intent = "create_phase3a_app mounts health router"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_utils_mail"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_utils_mail"
intent = "create_phase3a_app mounts private mail test router"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_users_tenant"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_users_tenant"
intent = "create_phase3a_app mounts tenant users router"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_items_route"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_items_route"
intent = "create_phase3a_app mounts items router"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_static_console"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_static_console"
intent = "create_phase3a_app mounts console SPA at /"

[[intra_plane_edges]]
edge_id = "port_edge_login_to_static_admin"
edge_kind = "PORT"
from_site = "edge_login_route"
to_site = "edge_static_admin"
intent = "create_phase3a_app mounts admin SPA at /admin before /"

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
  "Tenant-facing routes: login me signup items utils",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

