[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_principal_dir"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "directory"
aggregate = "principal"
action = "dir"

[layout]
proto_dir = "spaces/directory/proto/principal_dir"
impl_dir = "spaces/directory/impl/principal_dir"
test_dir = "spaces/directory/test/principal_dir"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "directory_principal_fetch.py"
interface_file = "NONE"
rg_file = "spaces/directory/proto/principal_dir/directory_principal_fetch/directory_principal_fetch.rg"
trg_file = "spaces/directory/proto/principal_dir/directory_principal_fetch/directory_principal_fetch.trg"
topo_subdir = "NONE"
intent = "Phase 3A site directory_principal_fetch"

[sites.cka_binding]
domain = "directory"
aggregate = "principal"
action = "fetch"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "directory_principal_list.py"
interface_file = "NONE"
rg_file = "spaces/directory/proto/principal_dir/directory_principal_list/directory_principal_list.rg"
trg_file = "spaces/directory/proto/principal_dir/directory_principal_list/directory_principal_list.trg"
topo_subdir = "NONE"
intent = "Phase 3B site directory_principal_list"

[sites.cka_binding]
domain = "directory"
aggregate = "principal"
action = "list"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "directory_principal_write.py"
interface_file = "NONE"
rg_file = "spaces/directory/proto/principal_dir/directory_principal_write/directory_principal_write.rg"
trg_file = "spaces/directory/proto/principal_dir/directory_principal_write/directory_principal_write.trg"
topo_subdir = "NONE"
intent = "Phase 3B site directory_principal_write"

[sites.cka_binding]
domain = "directory"
aggregate = "principal"
action = "write"

[[sites]]
role = "ADAPTER"
impl_file = "directory_principal_persist.py"
interface_file = "NONE"
rg_file = "spaces/directory/proto/principal_dir/directory_principal_persist/directory_principal_persist.rg"
trg_file = "spaces/directory/proto/principal_dir/directory_principal_persist/directory_principal_persist.trg"
topo_subdir = "NONE"
intent = "Phase 3E SQL SoR adapter for principal profile rows"

[sites.cka_binding]
domain = "directory"
aggregate = "principal"
action = "persist"

[[sites]]
role = "ADAPTER"
impl_file = "directory_principal_seed.py"
interface_file = "NONE"
rg_file = "spaces/directory/proto/principal_dir/directory_principal_seed/directory_principal_seed.rg"
trg_file = "spaces/directory/proto/principal_dir/directory_principal_seed/directory_principal_seed.trg"
topo_subdir = "NONE"
intent = "FIRST_SUPERUSER seed via same-plane persist and identity-directory connector"

[sites.cka_binding]
domain = "directory"
aggregate = "principal"
action = "seed"

[[intra_plane_edges]]
edge_id = "port_directory_persist_to_fetch"
edge_kind = "PORT"
from_site = "directory_principal_persist"
to_site = "directory_principal_fetch"
intent = "Persist adapter loads public UserRecord types from fetch site"

[[intra_plane_edges]]
edge_id = "port_directory_seed_to_persist"
edge_kind = "PORT"
from_site = "directory_principal_seed"
to_site = "directory_principal_persist"
intent = "Seed adapter loads SQL principal store from persist site"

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
  "User profile and membership SoR stays plane-local",
  "No password hash columns in this plane",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

