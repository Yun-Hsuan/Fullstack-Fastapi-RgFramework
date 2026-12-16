[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_item_resource"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "workspace"
aggregate = "item"
action = "resource"

[layout]
proto_dir = "spaces/workspace/proto/item_resource"
impl_dir = "spaces/workspace/impl/item_resource"
test_dir = "spaces/workspace/test/item_resource"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "workspace_item_list.py"
interface_file = "NONE"
rg_file = "spaces/workspace/proto/item_resource/workspace_item_list/workspace_item_list.rg"
trg_file = "spaces/workspace/proto/item_resource/workspace_item_list/workspace_item_list.trg"
topo_subdir = "NONE"
intent = "Phase 3C site workspace_item_list"

[sites.cka_binding]
domain = "workspace"
aggregate = "item"
action = "list"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "workspace_item_read.py"
interface_file = "NONE"
rg_file = "spaces/workspace/proto/item_resource/workspace_item_read/workspace_item_read.rg"
trg_file = "spaces/workspace/proto/item_resource/workspace_item_read/workspace_item_read.trg"
topo_subdir = "NONE"
intent = "Phase 3C site workspace_item_read"

[sites.cka_binding]
domain = "workspace"
aggregate = "item"
action = "read"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "workspace_item_write.py"
interface_file = "NONE"
rg_file = "spaces/workspace/proto/item_resource/workspace_item_write/workspace_item_write.rg"
trg_file = "spaces/workspace/proto/item_resource/workspace_item_write/workspace_item_write.trg"
topo_subdir = "NONE"
intent = "Phase 3C site workspace_item_write"

[sites.cka_binding]
domain = "workspace"
aggregate = "item"
action = "write"

[[sites]]
role = "ADAPTER"
impl_file = "workspace_item_persist.py"
interface_file = "NONE"
rg_file = "spaces/workspace/proto/item_resource/workspace_item_persist/workspace_item_persist.rg"
trg_file = "spaces/workspace/proto/item_resource/workspace_item_persist/workspace_item_persist.trg"
topo_subdir = "NONE"
intent = "Phase 3E SQL SoR adapter for item rows"

[sites.cka_binding]
domain = "workspace"
aggregate = "item"
action = "persist"

[[intra_plane_edges]]
edge_id = "port_workspace_persist_to_list"
edge_kind = "PORT"
from_site = "workspace_item_persist"
to_site = "workspace_item_list"
intent = "Persist adapter loads public ItemRecord types from list site"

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
  "Items SoR stays plane-local",
  "owner relation commanded here; tuples persist via access connector",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

