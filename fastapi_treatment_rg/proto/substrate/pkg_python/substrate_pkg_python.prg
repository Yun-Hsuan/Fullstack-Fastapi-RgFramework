[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 5
plane_id = "@P_substrate"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "substrate.build.entry"

[identity.cka_binding]
domain = "substrate"
aggregate = "pkg"
action = "python"

[layout]
proto_dir = "proto/substrate/pkg_python"
impl_dir = "impl/substrate/pkg_python"
test_dir = "test/substrate/pkg_python"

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
host_manifests = [
  "impl/substrate/pkg_python/pyproject.toml",
]

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = [
  "FILESYSTEM",
  "PROCESS_ENV",
  "NETWORK",
]

[domain_invariants]
rules = [
  "Substrate intent only: build packaging CI orchestration",
  "Zero product SoR tables",
  "Root DELEGATE_HUB sink plane; never import root hubs from impl",
  "Fail-loud unmapped workspace or compose flavor; no speculative default",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "DRAFT subplane pkg_python; sites empty until recipes land",
]

