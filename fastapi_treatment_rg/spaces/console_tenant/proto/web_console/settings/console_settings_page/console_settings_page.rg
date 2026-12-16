[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "console_settings_page.tsx"
role = "ADAPTER"
site_id = "console_settings_page"
human_audit = "PENDING"

[identity.cka_binding]
domain = "console"
aggregate = "settings"
action = "page"

[[allowed_imports]]
target = "react"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "React JSX."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_ui_tabs/console_ui_tabs.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_settings_page_to_ui_tabs"
reason = "Tabs kit."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/settings/console_profile_edit/console_profile_edit.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_settings_page_to_profile_edit"
reason = "Profile tab body."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/settings/console_password_change/console_password_change.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_settings_page_to_password_change"
reason = "Password tab body."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/settings/console_account_delete/console_account_delete.tsx"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_settings_page_to_account_delete"
reason = "Danger tab body."

[[allowed_imports]]
target = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "port_console_settings_page_to_i18n_resolve"
reason = "t() settings copy."

[[interfaces]]
symbol = "SettingsPage"
inputs = []
outputs = ["JSX.Element"]
intent = "User settings three tabs hub"
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "SETTINGS_TABS_HUB"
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
error_domain = "SettingsPageError"
