[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_i18n_resolve.ts"
role = "PORT"
site_id = "console_i18n_resolve"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "i18n"
action = "resolve"

[[allowed_imports]]
target = "spaces/console_tenant/impl/console_i18n/locales/en.json"
source_kind = "SSOT_TYPE_REF"
bond_id = "bind_web_console_to_console_i18n"
reason = "English catalog host_manifest."

[[allowed_imports]]
target = "spaces/console_tenant/impl/console_i18n/locales/zh-Hant.json"
source_kind = "SSOT_TYPE_REF"
bond_id = "bind_web_console_to_console_i18n"
reason = "zh-Hant catalog host_manifest."

[[interfaces]]
symbol = "t"
inputs = ["key: string"]
outputs = ["string"]
intent = "Resolve message key; missing locale key falls back to en; missing en key throws."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "setLocale"
inputs = ["locale: string"]
outputs = ["void"]
intent = "Set active locale code en or zh-Hant."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEY_LOOKUP"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "SCOPED_SINGLETON_EXPLICIT"
mutation = "OWNED_STATE_MUTATION"
ambient_io = "PROCESS_ENV"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "I18nResolveError"
