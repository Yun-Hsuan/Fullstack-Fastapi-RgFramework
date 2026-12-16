[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_label.tsx"
role = "ADAPTER"
site_id = "console_ui_label"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "label"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "@radix-ui/react-label"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Radix Label."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_label_to_style_merge"
reason = "cn class merge."

[[interfaces]]
symbol = "Label"
inputs = []
outputs = ["JSX.Element"]
intent = "shadcn Label"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "UI_PRIMITIVE"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BOUNDED_DYNAMIC"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = "NONE"
banned_ast = ["SHARED_MUTABLE_GLOBAL"]

[failure_mode]
mode = "THROW_EXCEPTION"
error_domain = "UiKitError"
