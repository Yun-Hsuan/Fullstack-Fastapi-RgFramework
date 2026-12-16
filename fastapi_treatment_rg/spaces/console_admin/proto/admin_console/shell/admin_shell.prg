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
aggregate = "shell"
action = "region"

[layout]
proto_dir = "spaces/console_admin/proto/admin_console/shell"
impl_dir = "spaces/console_admin/impl/admin_console/shell"
test_dir = "spaces/console_admin/test/admin_console/shell"

[[sites]]
role = "ADAPTER"
impl_file = "admin_shell_boot.ts"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/shell/admin_shell_boot/admin_shell_boot.rg"
trg_file = "spaces/console_admin/proto/admin_console/shell/admin_shell_boot/admin_shell_boot.trg"
topo_subdir = "NONE"
intent = "Router boot basename /admin"

[sites.cka_binding]
domain = "admin"
aggregate = "shell"
action = "boot"

[[sites]]
role = "ADAPTER"
impl_file = "admin_app_layout.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/shell/admin_app_layout/admin_app_layout.rg"
trg_file = "spaces/console_admin/proto/admin_console/shell/admin_app_layout/admin_app_layout.trg"
topo_subdir = "NONE"
intent = "Admin shell chrome"

[sites.cka_binding]
domain = "admin"
aggregate = "app"
action = "layout"

[[sites]]
role = "ADAPTER"
impl_file = "admin_app_sidebar.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/shell/admin_app_sidebar/admin_app_sidebar.rg"
trg_file = "spaces/console_admin/proto/admin_console/shell/admin_app_sidebar/admin_app_sidebar.trg"
topo_subdir = "NONE"
intent = "Nav Users + link to tenant /"

[sites.cka_binding]
domain = "admin"
aggregate = "app"
action = "sidebar"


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

