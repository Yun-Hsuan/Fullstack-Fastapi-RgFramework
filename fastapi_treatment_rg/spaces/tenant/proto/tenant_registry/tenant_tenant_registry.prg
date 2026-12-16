[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_tenant_registry"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "tenant"
aggregate = "registry"
action = "plane"

[layout]
proto_dir = "spaces/tenant/proto/tenant_registry"
impl_dir = "spaces/tenant/impl/tenant_registry"
test_dir = "spaces/tenant/test/tenant_registry"


[[sites]]
role = "PORT"
impl_file = "tenant_isolation_mode.py"
interface_file = "NONE"
rg_file = "spaces/tenant/proto/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.rg"
trg_file = "spaces/tenant/proto/tenant_registry/tenant_isolation_mode/tenant_isolation_mode.trg"
topo_subdir = "NONE"
intent = "Resolve live isolation mode token; IMPLICIT_SINGLE only"

[sites.cka_binding]
domain = "tenant"
aggregate = "isolation"
action = "mode"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "tenant_org_registry.py"
interface_file = "NONE"
rg_file = "spaces/tenant/proto/tenant_registry/tenant_org_registry/tenant_org_registry.rg"
trg_file = "spaces/tenant/proto/tenant_registry/tenant_org_registry/tenant_org_registry.trg"
topo_subdir = "NONE"
intent = "In-memory default tenant org registry"

[sites.cka_binding]
domain = "tenant"
aggregate = "org"
action = "registry"

[[sites]]
role = "ADAPTER"
impl_file = "tenant_member_bind.py"
interface_file = "NONE"
rg_file = "spaces/tenant/proto/tenant_registry/tenant_member_bind/tenant_member_bind.rg"
trg_file = "spaces/tenant/proto/tenant_registry/tenant_member_bind/tenant_member_bind.trg"
topo_subdir = "NONE"
intent = "Bind principal to tenant scope under isolation mode"

[sites.cka_binding]
domain = "tenant"
aggregate = "member"
action = "bind"

[[intra_plane_edges]]
edge_id = "port_tenant_member_to_isolation"
edge_kind = "PORT"
from_site = "tenant_member_bind"
to_site = "tenant_isolation_mode"
intent = "Member bind reads isolation mode token"

[[intra_plane_edges]]
edge_id = "port_tenant_member_to_org_registry"
edge_kind = "PORT"
from_site = "tenant_member_bind"
to_site = "tenant_org_registry"
intent = "Member bind reads default tenant id from org registry"

[[intra_plane_edges]]
edge_id = "port_tenant_org_to_isolation"
edge_kind = "PORT"
from_site = "tenant_org_registry"
to_site = "tenant_isolation_mode"
intent = "Org registry may consult isolation mode"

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
allowed_ambient_io = []

[domain_invariants]
rules = [
  "Live isolation mode token is IMPLICIT_SINGLE only in this Part",
  "Future tokens RLS_SHARED_SCHEMA and SCHEMA_PER_TENANT named but not implemented; selecting them fail-loud",
  "DEFAULT_TENANT_ID is the ASCII string default",
  "No tenant_id column on User or Item SoR in this Part",
  "In-memory org registry only; no Alembic or Postgres SoR in @S_tenant this Part",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Part E DRAFT: IMPLICIT_SINGLE seam; connectors fail-loud empty routing_keys",
]
