[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_substrate"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "substrate"
aggregate = "build"
action = "entry"

[layout]
proto_dir = "proto/substrate"
impl_dir = "impl/substrate"
test_dir = "test/substrate"

[[subplanes]]
cka = "substrate.pkg.python"
prg_path = "proto/substrate/pkg_python/substrate_pkg_python.prg"
intent = "Python package manager seam uv workspace emit"

[[subplanes]]
cka = "substrate.pkg.js"
prg_path = "proto/substrate/pkg_js/substrate_pkg_js.prg"
intent = "JS package manager seam bun workspace emit"

[[subplanes]]
cka = "substrate.compose.runtime"
prg_path = "proto/substrate/compose_runtime/substrate_compose_runtime.prg"
intent = "Container orchestration recipes behind thin compose hubs"

[[subplanes]]
cka = "substrate.ci.gate"
prg_path = "proto/substrate/ci_gate/substrate_ci_gate.prg"
intent = "CI check recipes called from workflow hubs"

[[subplanes]]
cka = "substrate.host.toolchain"
prg_path = "proto/substrate/host_toolchain/substrate_host_toolchain.prg"
intent = "Pinned project-local bun and uv CLIs under .tools/bin clean grid"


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
  "DRAFT substrate census; fat compose and vite deferred",
]

