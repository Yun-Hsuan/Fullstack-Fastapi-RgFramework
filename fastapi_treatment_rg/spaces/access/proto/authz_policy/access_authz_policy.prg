[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_authz_policy"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "access"
aggregate = "authz"
action = "policy"

[layout]
proto_dir = "spaces/access/proto/authz_policy"
impl_dir = "spaces/access/impl/authz_policy"
test_dir = "spaces/access/test/authz_policy"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "access_superuser_check.py"
interface_file = "NONE"
rg_file = "spaces/access/proto/authz_policy/access_superuser_check/access_superuser_check.rg"
trg_file = "spaces/access/proto/authz_policy/access_superuser_check/access_superuser_check.trg"
topo_subdir = "NONE"
intent = "Phase 3A site access_superuser_check"

[sites.cka_binding]
domain = "access"
aggregate = "superuser"
action = "check"

[[sites]]
role = "ADAPTER"
impl_file = "access_tenant_scope.py"
interface_file = "NONE"
rg_file = "spaces/access/proto/authz_policy/access_tenant_scope/access_tenant_scope.rg"
trg_file = "spaces/access/proto/authz_policy/access_tenant_scope/access_tenant_scope.trg"
topo_subdir = "NONE"
intent = "Unit-callable tenant scope assert; IMPLICIT_SINGLE no-op paths"

[sites.cka_binding]
domain = "access"
aggregate = "tenant"
action = "scope"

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

]

[domain_invariants]
rules = [
  "PDP sole writer of persisted authz bindings in this SPACE",
  "Domain PEP enforce-only when present",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

