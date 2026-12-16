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
aggregate = "settings"
action = "region"

[layout]
proto_dir = "spaces/console_tenant/proto/web_console/settings"
impl_dir = "spaces/console_tenant/impl/web_console/settings"
test_dir = "spaces/console_tenant/test/web_console/settings"




[[sites]]
role = "ADAPTER"
impl_file = "console_settings_page.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/settings/console_settings_page/console_settings_page.rg"
trg_file = "spaces/console_tenant/proto/web_console/settings/console_settings_page/console_settings_page.trg"
topo_subdir = "NONE"
intent = "User settings tabs hub profile password danger"

[sites.cka_binding]
domain = "console"
aggregate = "settings"
action = "page"

[[sites]]
role = "ADAPTER"
impl_file = "console_profile_edit.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/settings/console_profile_edit/console_profile_edit.rg"
trg_file = "spaces/console_tenant/proto/web_console/settings/console_profile_edit/console_profile_edit.trg"
topo_subdir = "NONE"
intent = "PATCH users/me profile form"

[sites.cka_binding]
domain = "console"
aggregate = "profile"
action = "edit"

[[sites]]
role = "ADAPTER"
impl_file = "console_password_change.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/settings/console_password_change/console_password_change.rg"
trg_file = "spaces/console_tenant/proto/web_console/settings/console_password_change/console_password_change.trg"
topo_subdir = "NONE"
intent = "PATCH users/me/password form"

[sites.cka_binding]
domain = "console"
aggregate = "password"
action = "change"

[[sites]]
role = "ADAPTER"
impl_file = "console_account_delete.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/settings/console_account_delete/console_account_delete.rg"
trg_file = "spaces/console_tenant/proto/web_console/settings/console_account_delete/console_account_delete.trg"
topo_subdir = "NONE"
intent = "DELETE users/me confirmation dialog"

[sites.cka_binding]
domain = "console"
aggregate = "account"
action = "delete"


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
  "Settings tabs length 3; mutations via console_auth_token",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6D-A inhabited settings sites",
]
