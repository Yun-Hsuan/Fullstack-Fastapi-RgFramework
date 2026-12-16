[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "SSOT"
law_rank = 10
plane_id = "@P_shared_types"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "platform"
aggregate = "shared"
action = "types"

[layout]
proto_dir = "spaces/platform_types/proto/shared_types"
impl_dir = "spaces/platform_types/impl/shared_types"
test_dir = "spaces/platform_types/test/shared_types"


[[sites]]
role = "PORT"
impl_file = "platform_shared_dto.py"
interface_file = "NONE"
rg_file = "spaces/platform_types/proto/shared_types/platform_shared_dto/platform_shared_dto.rg"
trg_file = "spaces/platform_types/proto/shared_types/platform_shared_dto/platform_shared_dto.trg"
topo_subdir = "NONE"
intent = "Inert PrincipalId and EmailAddress type aliases"

[sites.cka_binding]
domain = "platform"
aggregate = "shared"
action = "dto"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["PORT"]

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
  "S = 0 inert types only",
  "No ORM table classes",
  "No runtime state",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

