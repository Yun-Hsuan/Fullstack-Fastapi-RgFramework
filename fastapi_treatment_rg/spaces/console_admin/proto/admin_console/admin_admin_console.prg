[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_admin_console"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "admin"
aggregate = "web"
action = "console"

[layout]
proto_dir = "spaces/console_admin/proto/admin_console"
impl_dir = "spaces/console_admin/impl/admin_console"
test_dir = "spaces/console_admin/test/admin_console"

[[subplanes]]
cka = "admin.shell.region"
prg_path = "spaces/console_admin/proto/admin_console/shell/admin_shell.prg"
intent = "Admin shell DDD region"

[[subplanes]]
cka = "admin.users.region"
prg_path = "spaces/console_admin/proto/admin_console/users/admin_users.prg"
intent = "Admin users DDD region"

[[subplanes]]
cka = "admin.api.region"
prg_path = "spaces/console_admin/proto/admin_console/api_client/admin_api_client.prg"
intent = "Admin api_client DDD region"

[[subplanes]]
cka = "admin.design.region"
prg_path = "spaces/console_admin/proto/admin_console/design/admin_design.prg"
intent = "Admin design DDD region"


[[intra_plane_edges]]
edge_id = "port_admin_shell_to_layout"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_app_layout"
intent = "Shell mounts layout"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_sidebar"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_app_sidebar"
intent = "Shell mounts sidebar via layout"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_users_panel"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_users_panel"
intent = "Shell mounts users panel"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_auth_users"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_auth_users"
intent = "Shell beforeLoad reads me"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_design_kit"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_design_kit"
intent = "Shell uses toaster"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_i18n"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_i18n_resolve"
intent = "Shell may resolve copy"

[[intra_plane_edges]]
edge_id = "port_admin_layout_to_sidebar"
edge_kind = "PORT"
from_site = "admin_app_layout"
to_site = "admin_app_sidebar"
intent = "Layout embeds sidebar"

[[intra_plane_edges]]
edge_id = "port_admin_layout_to_design_kit"
edge_kind = "PORT"
from_site = "admin_app_layout"
to_site = "admin_design_kit"
intent = "Layout chrome primitives"

[[intra_plane_edges]]
edge_id = "port_admin_sidebar_to_auth_users"
edge_kind = "PORT"
from_site = "admin_app_sidebar"
to_site = "admin_auth_users"
intent = "Sidebar reads current user"

[[intra_plane_edges]]
edge_id = "port_admin_sidebar_to_design_kit"
edge_kind = "PORT"
from_site = "admin_app_sidebar"
to_site = "admin_design_kit"
intent = "Sidebar UI atoms"

[[intra_plane_edges]]
edge_id = "port_admin_sidebar_to_i18n"
edge_kind = "PORT"
from_site = "admin_app_sidebar"
to_site = "admin_i18n_resolve"
intent = "Sidebar t()"

[[intra_plane_edges]]
edge_id = "port_admin_shell_to_theme_provider"
edge_kind = "PORT"
from_site = "admin_shell_boot"
to_site = "admin_theme_provider"
intent = "Boot wraps ThemeProvider"

[[intra_plane_edges]]
edge_id = "port_admin_appearance_to_theme_provider"
edge_kind = "PORT"
from_site = "admin_appearance_menu"
to_site = "admin_theme_provider"
intent = "Appearance uses useTheme"

[[intra_plane_edges]]
edge_id = "port_admin_appearance_to_design_kit"
edge_kind = "PORT"
from_site = "admin_appearance_menu"
to_site = "admin_design_kit"
intent = "Appearance dropdown atoms"

[[intra_plane_edges]]
edge_id = "port_admin_sidebar_to_appearance"
edge_kind = "PORT"
from_site = "admin_app_sidebar"
to_site = "admin_appearance_menu"
intent = "Sidebar mounts Appearance"

[[intra_plane_edges]]
edge_id = "port_admin_users_panel_to_actions"
edge_kind = "PORT"
from_site = "admin_users_panel"
to_site = "admin_user_actions"
intent = "Panel row actions"

[[intra_plane_edges]]
edge_id = "port_admin_users_panel_to_create"
edge_kind = "PORT"
from_site = "admin_users_panel"
to_site = "admin_user_create"
intent = "Panel Add User"

[[intra_plane_edges]]
edge_id = "port_admin_users_panel_to_auth_users"
edge_kind = "PORT"
from_site = "admin_users_panel"
to_site = "admin_auth_users"
intent = "Panel lists users"

[[intra_plane_edges]]
edge_id = "port_admin_users_panel_to_design_kit"
edge_kind = "PORT"
from_site = "admin_users_panel"
to_site = "admin_design_kit"
intent = "Panel table UI"

[[intra_plane_edges]]
edge_id = "port_admin_users_panel_to_i18n"
edge_kind = "PORT"
from_site = "admin_users_panel"
to_site = "admin_i18n_resolve"
intent = "Panel t()"

[[intra_plane_edges]]
edge_id = "port_admin_user_actions_to_edit"
edge_kind = "PORT"
from_site = "admin_user_actions"
to_site = "admin_user_edit"
intent = "Actions open edit"

[[intra_plane_edges]]
edge_id = "port_admin_user_actions_to_delete"
edge_kind = "PORT"
from_site = "admin_user_actions"
to_site = "admin_user_delete"
intent = "Actions open delete"

[[intra_plane_edges]]
edge_id = "port_admin_user_actions_to_design_kit"
edge_kind = "PORT"
from_site = "admin_user_actions"
to_site = "admin_design_kit"
intent = "Actions dropdown UI"

[[intra_plane_edges]]
edge_id = "port_admin_user_create_to_auth_users"
edge_kind = "PORT"
from_site = "admin_user_create"
to_site = "admin_auth_users"
intent = "Create POSTs user"

[[intra_plane_edges]]
edge_id = "port_admin_user_create_to_design_kit"
edge_kind = "PORT"
from_site = "admin_user_create"
to_site = "admin_design_kit"
intent = "Create dialog UI"

[[intra_plane_edges]]
edge_id = "port_admin_user_create_to_i18n"
edge_kind = "PORT"
from_site = "admin_user_create"
to_site = "admin_i18n_resolve"
intent = "Create t()"

[[intra_plane_edges]]
edge_id = "port_admin_user_edit_to_auth_users"
edge_kind = "PORT"
from_site = "admin_user_edit"
to_site = "admin_auth_users"
intent = "Edit PATCHes user"

[[intra_plane_edges]]
edge_id = "port_admin_user_edit_to_design_kit"
edge_kind = "PORT"
from_site = "admin_user_edit"
to_site = "admin_design_kit"
intent = "Edit dialog UI"

[[intra_plane_edges]]
edge_id = "port_admin_user_edit_to_i18n"
edge_kind = "PORT"
from_site = "admin_user_edit"
to_site = "admin_i18n_resolve"
intent = "Edit t()"

[[intra_plane_edges]]
edge_id = "port_admin_user_delete_to_auth_users"
edge_kind = "PORT"
from_site = "admin_user_delete"
to_site = "admin_auth_users"
intent = "Delete DELETEs user"

[[intra_plane_edges]]
edge_id = "port_admin_user_delete_to_design_kit"
edge_kind = "PORT"
from_site = "admin_user_delete"
to_site = "admin_design_kit"
intent = "Delete dialog UI"

[[intra_plane_edges]]
edge_id = "port_admin_user_delete_to_i18n"
edge_kind = "PORT"
from_site = "admin_user_delete"
to_site = "admin_i18n_resolve"
intent = "Delete t()"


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
rules = [
  "Admin SPA basename /admin; HTTP to edge_admin users only",
  "No Domain SoR tables in this SPACE",
  "No import from spaces/console_tenant/impl",
  "UI_THEME_SHARED_BOOT: every SPA shell boot MUST wrap ThemeProvider from treatment-pkg-js/ui_theme (thin SPACE facade OK); storageKey=vite-ui-theme; FORBIDDEN second ThemeProvider body under spaces/console_* or an unbound shell boot",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Part C admin console DRAFT",
]

