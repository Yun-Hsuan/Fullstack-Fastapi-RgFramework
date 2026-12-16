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
aggregate = "design"
action = "region"

[layout]
proto_dir = "spaces/console_tenant/proto/web_console/design"
impl_dir = "spaces/console_tenant/impl/web_console/design"
test_dir = "spaces/console_tenant/test/web_console/design"

[[sites]]
role = "ADAPTER"
impl_file = "console_theme_provider.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_theme_provider/console_theme_provider.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_theme_provider/console_theme_provider.trg"
topo_subdir = "NONE"
intent = "ThemeProvider dark light system localStorage"

[sites.cka_binding]
domain = "console"
aggregate = "theme"
action = "provider"

[[sites]]
role = "ADAPTER"
impl_file = "console_auth_layout.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_auth_layout/console_auth_layout.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_auth_layout/console_auth_layout.trg"
topo_subdir = "NONE"
intent = "AuthLayout chrome split panel Appearance footer"

[sites.cka_binding]
domain = "console"
aggregate = "auth"
action = "layout"

[[sites]]
role = "PORT"
impl_file = "console_i18n_resolve.ts"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_i18n_resolve/console_i18n_resolve.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_i18n_resolve/console_i18n_resolve.trg"
topo_subdir = "NONE"
intent = "t(key) resolve against SSOT locale catalogs"

[sites.cka_binding]
domain = "console"
aggregate = "i18n"
action = "resolve"

[[sites]]
role = "ADAPTER"
impl_file = "console_brand_logo.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_brand_logo/console_brand_logo.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_brand_logo/console_brand_logo.trg"
topo_subdir = "NONE"
intent = "Theme-aware FastAPI logo and icon images"

[sites.cka_binding]
domain = "console"
aggregate = "brand"
action = "logo"

[[sites]]
role = "ADAPTER"
impl_file = "console_appearance_menu.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_appearance_menu/console_appearance_menu.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_appearance_menu/console_appearance_menu.trg"
topo_subdir = "NONE"
intent = "Icon appearance menu Light Dark System"

[sites.cka_binding]
domain = "console"
aggregate = "appearance"
action = "menu"

[[sites]]
role = "ADAPTER"
impl_file = "console_site_footer.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_site_footer/console_site_footer.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_site_footer/console_site_footer.trg"
topo_subdir = "NONE"
intent = "Copyright year and social footer links"

[sites.cka_binding]
domain = "console"
aggregate = "site"
action = "footer"


[[sites]]
role = "PORT"
impl_file = "console_style_merge.ts"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_style_merge/console_style_merge.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_style_merge/console_style_merge.trg"
topo_subdir = "NONE"
intent = "cn className merge helper"

[sites.cka_binding]
domain = "console"
aggregate = "style"
action = "merge"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_button.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_button/console_ui_button.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_button/console_ui_button.trg"
topo_subdir = "NONE"
intent = "shadcn Button primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "button"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_input.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_input/console_ui_input.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_input/console_ui_input.trg"
topo_subdir = "NONE"
intent = "shadcn Input primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "input"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_skeleton.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_skeleton/console_ui_skeleton.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_skeleton/console_ui_skeleton.trg"
topo_subdir = "NONE"
intent = "shadcn Skeleton primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "skeleton"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_separator.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_separator/console_ui_separator.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_separator/console_ui_separator.trg"
topo_subdir = "NONE"
intent = "shadcn Separator primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "separator"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_sheet.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sheet/console_ui_sheet.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sheet/console_ui_sheet.trg"
topo_subdir = "NONE"
intent = "shadcn Sheet primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "sheet"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_tooltip.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_tooltip/console_ui_tooltip.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_tooltip/console_ui_tooltip.trg"
topo_subdir = "NONE"
intent = "shadcn Tooltip primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "tooltip"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_dropdown.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_dropdown/console_ui_dropdown.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_dropdown/console_ui_dropdown.trg"
topo_subdir = "NONE"
intent = "shadcn DropdownMenu primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "dropdown"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_avatar.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_avatar/console_ui_avatar.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_avatar/console_ui_avatar.trg"
topo_subdir = "NONE"
intent = "shadcn Avatar primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "avatar"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_sidebar.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sidebar/console_ui_sidebar.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sidebar/console_ui_sidebar.trg"
topo_subdir = "NONE"
intent = "shadcn SidebarProvider Sidebar Inset Trigger"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "sidebar"


[[sites]]
role = "ADAPTER"
impl_file = "console_ui_sonner.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sonner/console_ui_sonner.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_sonner/console_ui_sonner.trg"
topo_subdir = "NONE"
intent = "Sonner Toaster theme-aware mount"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "sonner"

[[sites]]
role = "PORT"
impl_file = "console_toast_notify.ts"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_toast_notify/console_toast_notify.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_toast_notify/console_toast_notify.trg"
topo_subdir = "NONE"
intent = "showSuccessToast showErrorToast via sonner"

[sites.cka_binding]
domain = "console"
aggregate = "toast"
action = "notify"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_tabs.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_tabs/console_ui_tabs.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_tabs/console_ui_tabs.trg"
topo_subdir = "NONE"
intent = "shadcn Tabs primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "tabs"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_dialog.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_dialog/console_ui_dialog.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_dialog/console_ui_dialog.trg"
topo_subdir = "NONE"
intent = "shadcn Dialog primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "dialog"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_label.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_label/console_ui_label.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_label/console_ui_label.trg"
topo_subdir = "NONE"
intent = "shadcn Label primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "label"


[[sites]]
role = "ADAPTER"
impl_file = "console_ui_table.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_table/console_ui_table.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_table/console_ui_table.trg"
topo_subdir = "NONE"
intent = "shadcn Table primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "table"

[[sites]]
role = "ADAPTER"
impl_file = "console_ui_select.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_ui_select/console_ui_select.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_ui_select/console_ui_select.trg"
topo_subdir = "NONE"
intent = "shadcn Select primitive"

[sites.cka_binding]
domain = "console"
aggregate = "ui"
action = "select"

[[sites]]
role = "ADAPTER"
impl_file = "console_data_table.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/design/console_data_table/console_data_table.rg"
trg_file = "spaces/console_tenant/proto/web_console/design/console_data_table/console_data_table.trg"
topo_subdir = "NONE"
intent = "TanStack DataTable with client pagination"

[sites.cka_binding]
domain = "console"
aggregate = "data"
action = "table"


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
host_manifests = [
  "spaces/console_tenant/impl/web_console/design/ui/button.tsx",
  "spaces/console_tenant/impl/web_console/design/ui/input.tsx",
  "spaces/console_tenant/impl/web_console/design/ui/label.tsx",
]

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
  "Design atoms ASCII only; locale via SSOT",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6A design subset",
]
