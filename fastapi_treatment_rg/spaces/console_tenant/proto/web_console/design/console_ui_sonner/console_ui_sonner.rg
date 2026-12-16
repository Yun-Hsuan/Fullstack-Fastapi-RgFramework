[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_ui_sonner.tsx"
role = "ADAPTER"
site_id = "console_ui_sonner"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "ui"
action = "sonner"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "sonner"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Sonner Toaster."

[[allowed_imports]]
target = "lucide-react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Toast status icons."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_ui_sonner_to_theme_provider"
reason = "useTheme for toaster theme."

[[interfaces]]
symbol = "Toaster"
inputs = ["props?: ToasterProps"]
outputs = ["JSX.Element"]
intent = "Theme-aware Sonner toaster mount"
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
