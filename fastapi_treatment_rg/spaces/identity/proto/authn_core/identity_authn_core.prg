[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_authn_core"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "identity"
aggregate = "authn"
action = "core"

[layout]
proto_dir = "spaces/identity/proto/authn_core"
impl_dir = "spaces/identity/impl/authn_core"
test_dir = "spaces/identity/test/authn_core"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "identity_credential_check.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_credential_check/identity_credential_check.rg"
trg_file = "spaces/identity/proto/authn_core/identity_credential_check/identity_credential_check.trg"
topo_subdir = "NONE"
intent = "Phase 3A site identity_credential_check"

[sites.cka_binding]
domain = "identity"
aggregate = "credential"
action = "check"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "identity_token_mint.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_token_mint/identity_token_mint.rg"
trg_file = "spaces/identity/proto/authn_core/identity_token_mint/identity_token_mint.trg"
topo_subdir = "NONE"
intent = "Phase 3A site identity_token_mint"

[sites.cka_binding]
domain = "identity"
aggregate = "token"
action = "mint"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "identity_recovery_flow.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_recovery_flow/identity_recovery_flow.rg"
trg_file = "spaces/identity/proto/authn_core/identity_recovery_flow/identity_recovery_flow.trg"
topo_subdir = "NONE"
intent = "Phase 3A site identity_recovery_flow"

[sites.cka_binding]
domain = "identity"
aggregate = "recovery"
action = "flow"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "identity_password_apply.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_password_apply/identity_password_apply.rg"
trg_file = "spaces/identity/proto/authn_core/identity_password_apply/identity_password_apply.trg"
topo_subdir = "NONE"
intent = "Phase 3A site identity_password_apply"

[sites.cka_binding]
domain = "identity"
aggregate = "password"
action = "apply"


[[sites]]
role = "DOMAIN_CORE"
impl_file = "identity_credential_register.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_credential_register/identity_credential_register.rg"
trg_file = "spaces/identity/proto/authn_core/identity_credential_register/identity_credential_register.trg"
topo_subdir = "NONE"
intent = "Phase 3B site identity_credential_register"

[sites.cka_binding]
domain = "identity"
aggregate = "credential"
action = "register"

[[sites]]
role = "ADAPTER"
impl_file = "identity_credential_persist.py"
interface_file = "NONE"
rg_file = "spaces/identity/proto/authn_core/identity_credential_persist/identity_credential_persist.rg"
trg_file = "spaces/identity/proto/authn_core/identity_credential_persist/identity_credential_persist.trg"
topo_subdir = "NONE"
intent = "Phase 3E SQL SoR adapter for credential rows"

[sites.cka_binding]
domain = "identity"
aggregate = "credential"
action = "persist"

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
]

[domain_invariants]
rules = [
  "Authn credentials SoR stays plane-local",
  "No shared ORM mapped class across Domain SPACES",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 2 DRAFT census only; sites empty until Phase 3",
]

