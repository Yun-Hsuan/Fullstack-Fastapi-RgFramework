[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "admin_i18n_resolve.ts"
role = "ADAPTER"
site_id = "admin_i18n_resolve"
human_audit = "PENDING"

[identity.cka_binding]
domain = "admin"
aggregate = "i18n"
action = "resolve"

[[allowed_imports]]
target = "spaces/console_admin/impl/admin_i18n/locales/en.json"
source_kind = "SSOT_TYPE_REF"
bond_id = "bind_admin_console_to_admin_i18n"
reason = "SSOT locale catalog."


[[interfaces]]
symbol = "t"
inputs = ["key: string"]
outputs = ["string"]
intent = "Resolve locale key."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "AdminUiError"
