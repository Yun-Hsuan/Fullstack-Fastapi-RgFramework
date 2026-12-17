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
aggregate = "compose"
action = "runtime"

[layout]
proto_dir = "proto/substrate/compose_runtime"
impl_dir = "impl/substrate/compose_runtime"
test_dir = "test/substrate/compose_runtime"

[[sites]]
role = "ADAPTER"
impl_file = "substrate_schema_migrate.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.rg"
trg_file = "proto/substrate/compose_runtime/substrate_schema_migrate/substrate_schema_migrate.trg"
topo_subdir = "NONE"
intent = "Alembic migrate runner and engine factory; zero Domain SoR writes; metadata in substrate_alembic_env/env.py only"

[sites.cka_binding]
domain = "substrate"
aggregate = "schema"
action = "migrate"

[[sites]]
role = "ADAPTER"
impl_file = "env.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_alembic_env/substrate_alembic_env.rg"
trg_file = "proto/substrate/compose_runtime/substrate_alembic_env/substrate_alembic_env.trg"
topo_subdir = "NONE"
intent = "Alembic env: DATABASE_URL only; empty MetaData; no Domain model imports"

[sites.cka_binding]
domain = "substrate"
aggregate = "alembic"
action = "env"

[[sites]]
role = "ADAPTER"
impl_file = "substrate_phase3e_harness.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.rg"
trg_file = "proto/substrate/compose_runtime/substrate_phase3e_harness/substrate_phase3e_harness.trg"
topo_subdir = "NONE"
intent = "Cross-Port Postgres harness; truncate and seed via CONNECTOR_SPACE only"

[sites.cka_binding]
domain = "substrate"
aggregate = "phase3e"
action = "harness"

[[sites]]
role = "ADAPTER"
impl_file = "substrate_asgi_factory.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.rg"
trg_file = "proto/substrate/compose_runtime/substrate_asgi_factory/substrate_asgi_factory.trg"
topo_subdir = "NONE"
intent = "DELEGATE_HUB ASGI trampoline: create_app importlib-loads edge_login_route.create_phase3a_app"

[sites.cka_binding]
domain = "substrate"
aggregate = "asgi"
action = "factory"

[[sites]]
role = "ADAPTER"
impl_file = "substrate_engine_bind.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.rg"
trg_file = "proto/substrate/compose_runtime/substrate_engine_bind/substrate_engine_bind.trg"
topo_subdir = "NONE"
intent = "App-owned shared Engine factory; env pool knobs; checkout metrics; lifespan dispose"

[sites.cka_binding]
domain = "substrate"
aggregate = "engine"
action = "bind"

[[sites]]
role = "ADAPTER"
impl_file = "substrate_session_scope.py"
interface_file = "NONE"
rg_file = "proto/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.rg"
trg_file = "proto/substrate/compose_runtime/substrate_session_scope/substrate_session_scope.trg"
topo_subdir = "NONE"
intent = "Opaque UnitOfWork Protocol and SqlAlchemy realization; adapter_session private to SQL ADAPTER"

[sites.cka_binding]
domain = "substrate"
aggregate = "session"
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
host_manifests = [
  "impl/substrate/compose_runtime/compose.yml",
  "impl/substrate/compose_runtime/compose.override.yml",
  "impl/substrate/compose_runtime/compose.deploy.yml",
  "impl/substrate/compose_runtime/Dockerfile.backend",
  "impl/substrate/compose_runtime/Dockerfile.playwright",
  "impl/substrate/compose_runtime/rebuild_phase3a_trg.py",
  "impl/substrate/compose_runtime/substrate_session_scope/SQL_ACCESS_ARCHITECTURE.md",
  "impl/substrate/compose_runtime/substrate_session_scope/SKILL.md",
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
  "DRAFT subplane compose_runtime; sites empty until recipes land",
]

