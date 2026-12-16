[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_tabs.tsx"
role = "ADAPTER"
site_id = "console_ui_tabs"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "tabs"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "@radix-ui/react-tabs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Radix Tabs primitives."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_tabs_to_style_merge"
reason = "cn class merge."

[[interfaces]]
symbol = "Tabs"
inputs = []
outputs = ["JSX.Element"]
intent = "shadcn Tabs root"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TabsList"
inputs = []
outputs = ["JSX.Element"]
intent = "Tabs list"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TabsTrigger"
inputs = []
outputs = ["JSX.Element"]
intent = "Tabs trigger"
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TabsContent"
inputs = []
outputs = ["JSX.Element"]
intent = "Tabs content"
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
