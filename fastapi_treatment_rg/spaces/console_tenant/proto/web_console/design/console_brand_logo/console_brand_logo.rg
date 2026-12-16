[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_brand_logo.tsx"
role = "ADAPTER"
site_id = "console_brand_logo"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "brand"
action = "logo"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Logo JSX."

[[allowed_imports]]
target = "@tanstack/react-router"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Optional Link wrapper to /."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_theme_provider/console_theme_provider.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_brand_logo_to_theme_provider"
reason = "resolvedTheme selects light or dark asset URI."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_style_merge/console_style_merge.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_brand_logo_to_style_merge"
reason = "cn for collapsible logo classes."

[[interfaces]]
symbol = "BrandLogo"
inputs = ["variant?: full | icon | responsive", "className?: string", "asLink?: boolean"]
outputs = ["JSX.Element"]
intent = "Theme-aware FastAPI logo and icon images."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "THEME_ASSET_MAP"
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
error_domain = "LogoError"
