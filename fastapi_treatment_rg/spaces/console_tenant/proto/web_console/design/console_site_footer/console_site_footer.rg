[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_site_footer.tsx"
role = "ADAPTER"
site_id = "console_site_footer"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "site"
action = "footer"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Footer JSX."

[[allowed_imports]]
target = "react-icons/fa"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "GitHub LinkedIn icons."

[[allowed_imports]]
target = "react-icons/fa6"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "X Twitter icon."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_site_footer_to_i18n_resolve"
reason = "footer.copyright and footer.github_label via t()."

[[interfaces]]
symbol = "SiteFooter"
inputs = []
outputs = ["JSX.Element"]
intent = "Copyright year and GitHub X LinkedIn anchors."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STATIC_FOOTER"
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
error_domain = "FooterError"
