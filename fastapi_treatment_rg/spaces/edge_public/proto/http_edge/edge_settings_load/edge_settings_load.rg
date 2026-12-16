[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "edge_settings_load.py"
role = "ADAPTER"
site_id = "edge_settings_load"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge"
aggregate = "settings"
action = "load"

[[allowed_imports]]
target = "spaces/edge_public/impl/http_edge/edge_settings_load/edge_settings_load.py"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "Local settings loader module."

[[interfaces]]
symbol = "AppSettings"
inputs = []
outputs = ["type"]
intent = "HTTP knob DTO; not a process-global singleton."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "load_settings"
inputs = []
outputs = ["AppSettings"]
intent = "Read baseline env keys into AppSettings; fail-loud on changethis SECRET_KEY outside development."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "PROCESS_ENV"
banned_ast = []

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "ValueError"
