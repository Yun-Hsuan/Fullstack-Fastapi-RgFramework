[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_auth_layout.tsx"
role = "ADAPTER"
site_id = "console_auth_layout"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "auth"
action = "layout"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Layout chrome."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_brand_logo/console_brand_logo.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_auth_layout_to_brand_logo"
reason = "Left panel brand logo."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_appearance_menu/console_appearance_menu.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_auth_layout_to_appearance_menu"
reason = "Auth appearance control."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_site_footer/console_site_footer.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_auth_layout_to_site_footer"
reason = "Auth footer chrome."

[[interfaces]]
symbol = "AuthLayout"
inputs = ["children: React.ReactNode"]
outputs = ["JSX.Element"]
intent = "Baseline AuthLayout split panel logo Appearance footer."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LAYOUT_SHELL"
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
error_domain = "LayoutError"
