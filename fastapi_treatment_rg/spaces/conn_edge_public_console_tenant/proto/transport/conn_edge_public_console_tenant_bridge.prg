[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "CONNECTOR"
law_rank = 10
plane_id = "@P_conn_edge_public_console_tenant"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "conn"
aggregate = "edge_public_console_tenant"
action = "bridge"

[layout]
proto_dir = "spaces/conn_edge_public_console_tenant/proto/transport"
impl_dir = "spaces/conn_edge_public_console_tenant/impl/transport"
test_dir = "spaces/conn_edge_public_console_tenant/test/transport"


[[sites]]
role = "ADAPTER"
impl_file = "bridge_edge_public_console_tenant_dispatch.py"
interface_file = "NONE"
rg_file = "spaces/conn_edge_public_console_tenant/proto/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.rg"
trg_file = "spaces/conn_edge_public_console_tenant/proto/transport/bridge_edge_public_console_tenant_dispatch/bridge_edge_public_console_tenant_dispatch.trg"
topo_subdir = "NONE"
intent = "Forward static_dist_rel envelope for tenant SPA dist"

[sites.cka_binding]
domain = "bridge"
aggregate = "edge_public_console_tenant"
action = "dispatch"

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
  "CONNECTOR_SPACE Envelope R/W on closed vocab only",
  "Payload serialize deserialize forward only",
  "No business SoR",
  "Live routing_key frozenset is static_dist_rel only",
]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = []

[draft_fill_notes]
notes = [
  "Knife DRAFT; static dist path constant lives here",
]
