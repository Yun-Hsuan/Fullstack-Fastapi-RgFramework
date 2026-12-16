[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 5
plane_id = "@P_web_console"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "console.web.console"

[identity.cka_binding]
domain = "console"
aggregate = "workspace"
action = "region"

[layout]
proto_dir = "spaces/console_tenant/proto/web_console/workspace"
impl_dir = "spaces/console_tenant/impl/web_console/workspace"
test_dir = "spaces/console_tenant/test/web_console/workspace"

[[sites]]
role = "ADAPTER"
impl_file = "console_items_panel.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/workspace/console_items_panel/console_items_panel.rg"
trg_file = "spaces/console_tenant/proto/web_console/workspace/console_items_panel/console_items_panel.trg"
topo_subdir = "NONE"
intent = "Items hub Add + DataTable + actions"

[sites.cka_binding]
domain = "console"
aggregate = "items"
action = "panel"

[[sites]]
role = "ADAPTER"
impl_file = "console_item_create.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_create/console_item_create.rg"
trg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_create/console_item_create.trg"
topo_subdir = "NONE"
intent = "Add Item dialog POST items"

[sites.cka_binding]
domain = "console"
aggregate = "item"
action = "create"

[[sites]]
role = "ADAPTER"
impl_file = "console_item_edit.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_edit/console_item_edit.rg"
trg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_edit/console_item_edit.trg"
topo_subdir = "NONE"
intent = "Edit Item dialog PUT items/id"

[sites.cka_binding]
domain = "console"
aggregate = "item"
action = "edit"

[[sites]]
role = "ADAPTER"
impl_file = "console_item_delete.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_delete/console_item_delete.rg"
trg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_delete/console_item_delete.trg"
topo_subdir = "NONE"
intent = "Delete Item dialog DELETE items/id"

[sites.cka_binding]
domain = "console"
aggregate = "item"
action = "delete"

[[sites]]
role = "ADAPTER"
impl_file = "console_item_actions.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_actions/console_item_actions.rg"
trg_file = "spaces/console_tenant/proto/web_console/workspace/console_item_actions/console_item_actions.trg"
topo_subdir = "NONE"
intent = "Row actions Edit Delete menu"

[sites.cka_binding]
domain = "console"
aggregate = "item"
action = "actions"


[[intra_plane_edges]]
edge_id = "port_console_items_to_auth_token"
edge_kind = "PORT"
from_site = "console_items_panel"
to_site = "console_auth_token"
intent = "Items panel Bearer fetch and logout"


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
impl_leaf_pattern = "<stem>.ts|<stem>.tsx"
export_spelling = "snake_case"
host_manifests = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = [
  "NETWORK",
  "PROCESS_ENV",
  "FILESYSTEM",
]

[domain_invariants]
rules = [
  "Items list create edit delete via DataTable dialogs",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6D-C items DataTable edit delete inhabited",
]
