[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "SSOT"
law_rank = 10
plane_id = "@P_console_i18n"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "console"
aggregate = "i18n"
action = "catalog"

[layout]
proto_dir = "spaces/console_tenant/proto/console_i18n"
impl_dir = "spaces/console_tenant/impl/console_i18n"
test_dir = "spaces/console_tenant/test/console_i18n"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["PORT"]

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
impl_leaf_pattern = "<stem>.json"
export_spelling = "snake_case"
host_manifests = [
  "spaces/console_tenant/impl/console_i18n/locales/en.json",
  "spaces/console_tenant/impl/console_i18n/locales/zh-Hant.json",
]

[ast_binding]
port_dto_check = "STRICT"
host_rules = []

[capability_whitelist]
allowed_ambient_io = []

[domain_invariants]
rules = [
  "S = 0 inert locale catalogs only",
  "No executable t() on this plane; resolve lives on web_console design",
  "UTF-8 locale JSON is host_manifest non-AST data",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Phase 6A SSOT locales; zh-Hant may be partial",
]
