[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_utils_mail.py"
role = "ADAPTER"
site_id = "edge_utils_mail"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "utils"
action = "mail"

[[allowed_imports]]
target = "spaces/conn_edge_public_access/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_access"
reason = "Superuser gate for test-email."

[[allowed_imports]]
target = "spaces/conn_edge_public_notify/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_notify"
reason = "Outbound test email via notify sink."

[[allowed_imports]]
target = "spaces/conn_edge_public_identity/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_identity"
reason = "Decode access token."

[[allowed_imports]]
target = "spaces/conn_edge_public_directory/impl/transport/"
source_kind = "CROSS_SPACE_CONNECTOR"
bond_id = "@S_conn_edge_public_directory"
reason = "Current principal profile."

[[allowed_imports]]
target = "fastapi"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "HTTP adapter."

[[allowed_imports]]
target = "impl/substrate/compose_runtime/substrate_session_scope/"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Opaque UnitOfWork for S1 short auth fetch only; mail after UoW closed."

[[interfaces]]
symbol = "build_utils_mail_router"
inputs = ["user_store: Any", "settings: Any", "mail_sink: Any | None", "engine: Engine"]
outputs = ["APIRouter"]
intent = "POST /utils/test-email/ baseline parity (201, superuser). Class B: S1 short-TX get_current_user (no Depends get_uow spanning SMTP); S6 send_mail after auth UoW closed. Daylight: inline HTML vs baseline Jinja."
requires = []
ensures = []
invariant = ["peers are module-level static imports; this symbol does not call importlib, spec_from_file_location, or exec_module"]

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NETWORK"
banned_ast = []

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "HTTPException"
