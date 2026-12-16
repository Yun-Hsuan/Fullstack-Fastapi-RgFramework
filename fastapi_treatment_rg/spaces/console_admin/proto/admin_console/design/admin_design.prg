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
aggregate = "design"
action = "region"

[layout]
proto_dir = "spaces/console_admin/proto/admin_console/design"
impl_dir = "spaces/console_admin/impl/admin_console/design"
test_dir = "spaces/console_admin/test/admin_console/design"

[[sites]]
role = "ADAPTER"
impl_file = "admin_design_kit.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/design/admin_design_kit/admin_design_kit.rg"
trg_file = "spaces/console_admin/proto/admin_console/design/admin_design_kit/admin_design_kit.trg"
topo_subdir = "NONE"
intent = "UI primitives + toast helpers"

[sites.cka_binding]
domain = "admin"
aggregate = "design"
action = "kit"

[[sites]]
role = "ADAPTER"
impl_file = "admin_i18n_resolve.ts"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.rg"
trg_file = "spaces/console_admin/proto/admin_console/design/admin_i18n_resolve/admin_i18n_resolve.trg"
topo_subdir = "NONE"
intent = "t() against admin locales"

[sites.cka_binding]
domain = "admin"
aggregate = "i18n"
action = "resolve"

[[sites]]
role = "ADAPTER"
impl_file = "admin_theme_provider.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/design/admin_theme_provider/admin_theme_provider.rg"
trg_file = "spaces/console_admin/proto/admin_console/design/admin_theme_provider/admin_theme_provider.trg"
topo_subdir = "NONE"
intent = "Thin facade re-export ThemeProvider from treatment-pkg-js/ui_theme"

[sites.cka_binding]
domain = "admin"
aggregate = "theme"
action = "provider"

[[sites]]
role = "ADAPTER"
impl_file = "admin_appearance_menu.tsx"
interface_file = "NONE"
rg_file = "spaces/console_admin/proto/admin_console/design/admin_appearance_menu/admin_appearance_menu.rg"
trg_file = "spaces/console_admin/proto/admin_console/design/admin_appearance_menu/admin_appearance_menu.trg"
topo_subdir = "NONE"
intent = "Appearance Light Dark System via shared useTheme"

[sites.cka_binding]
domain = "admin"
aggregate = "appearance"
action = "menu"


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

