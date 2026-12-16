[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 5
plane_id = "@P_admin_console"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "admin.web.console"

[identity.cka_binding]
domain = "admin"
aggregate = "users"
action = "region"

[layout]
proto_dir = "spaces/console_admin/proto/admin_console/users"
impl_dir = "spaces/console_admin/impl/admin_console/users"
test_dir = "spaces/console_admin/test/admin_console/users"

[[sites]]
role = "ADAPTER"
impl_file = "admin_users_panel.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/users/admin_users_panel/admin_users_panel.rg"
trg_file = "spaces/console_admin/proto/admin_console/users/admin_users_panel/admin_users_panel.trg"
topo_subdir = "NONE"
intent = "Users hub DataTable"

[sites.cka_binding]
domain = "admin"
aggregate = "users"
action = "panel"

[[sites]]
role = "ADAPTER"
impl_file = "admin_user_create.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/users/admin_user_create/admin_user_create.rg"
trg_file = "spaces/console_admin/proto/admin_console/users/admin_user_create/admin_user_create.trg"
topo_subdir = "NONE"
intent = "Add User dialog"

[sites.cka_binding]
domain = "admin"
aggregate = "user"
action = "create"

[[sites]]
role = "ADAPTER"
impl_file = "admin_user_edit.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/users/admin_user_edit/admin_user_edit.rg"
trg_file = "spaces/console_admin/proto/admin_console/users/admin_user_edit/admin_user_edit.trg"
topo_subdir = "NONE"
intent = "Edit User dialog"

[sites.cka_binding]
domain = "admin"
aggregate = "user"
action = "edit"

[[sites]]
role = "ADAPTER"
impl_file = "admin_user_delete.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/users/admin_user_delete/admin_user_delete.rg"
trg_file = "spaces/console_admin/proto/admin_console/users/admin_user_delete/admin_user_delete.trg"
topo_subdir = "NONE"
intent = "Delete User dialog"

[sites.cka_binding]
domain = "admin"
aggregate = "user"
action = "delete"

[[sites]]
role = "ADAPTER"
impl_file = "admin_user_actions.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/users/admin_user_actions/admin_user_actions.rg"
trg_file = "spaces/console_admin/proto/admin_console/users/admin_user_actions/admin_user_actions.trg"
topo_subdir = "NONE"
intent = "Row menu hide current user"

[sites.cka_binding]
domain = "admin"
aggregate = "user"
action = "actions"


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
impl_leaf_pattern = "<stem>.tsx|<stem>.ts"
export_spelling = "snake_case"
host_manifests = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = ["NETWORK", "PROCESS_ENV"]

[domain_invariants]
rules = []

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = []

