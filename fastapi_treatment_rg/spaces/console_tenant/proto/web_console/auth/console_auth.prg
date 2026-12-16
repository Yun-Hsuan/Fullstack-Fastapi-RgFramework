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
aggregate = "auth"
action = "region"

[layout]
proto_dir = "spaces/console_tenant/proto/web_console/auth"
impl_dir = "spaces/console_tenant/impl/web_console/auth"
test_dir = "spaces/console_tenant/test/web_console/auth"

[[sites]]
role = "ADAPTER"
impl_file = "console_login_form.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/auth/console_login_form/console_login_form.rg"
trg_file = "spaces/console_tenant/proto/web_console/auth/console_login_form/console_login_form.trg"
topo_subdir = "NONE"
intent = "AuthLayout-parity login form"

[sites.cka_binding]
domain = "console"
aggregate = "login"
action = "form"

[[sites]]
role = "ADAPTER"
impl_file = "console_signup_form.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/auth/console_signup_form/console_signup_form.rg"
trg_file = "spaces/console_tenant/proto/web_console/auth/console_signup_form/console_signup_form.trg"
topo_subdir = "NONE"
intent = "AuthLayout signup form POST users/signup"

[sites.cka_binding]
domain = "console"
aggregate = "signup"
action = "form"

[[sites]]
role = "ADAPTER"
impl_file = "console_recover_form.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/auth/console_recover_form/console_recover_form.rg"
trg_file = "spaces/console_tenant/proto/web_console/auth/console_recover_form/console_recover_form.trg"
topo_subdir = "NONE"
intent = "AuthLayout recover form POST password-recovery"

[sites.cka_binding]
domain = "console"
aggregate = "recover"
action = "form"

[[sites]]
role = "ADAPTER"
impl_file = "console_reset_form.tsx"
interface_file = "NONE"
rg_file = "spaces/console_tenant/proto/web_console/auth/console_reset_form/console_reset_form.rg"
trg_file = "spaces/console_tenant/proto/web_console/auth/console_reset_form/console_reset_form.trg"
topo_subdir = "NONE"
intent = "AuthLayout reset form POST reset-password"

[sites.cka_binding]
domain = "console"
aggregate = "reset"
action = "form"


[[intra_plane_edges]]
edge_id = "port_console_login_to_auth_token"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_auth_token"
intent = "Login form calls loginAccessToken"

[[intra_plane_edges]]
edge_id = "port_console_login_to_auth_layout"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_auth_layout"
intent = "Login form wrapped by AuthLayout"

[[intra_plane_edges]]
edge_id = "port_console_login_to_i18n_resolve"
edge_kind = "PORT"
from_site = "console_login_form"
to_site = "console_i18n_resolve"
intent = "Login form uses t() for copy"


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
  "Public auth pages; signup recover reset bodies inhabited",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6D-B auth bodies inhabited",
]
