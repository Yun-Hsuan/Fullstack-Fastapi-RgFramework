[header]
schema_version = "2.0"
trg_id = "trg_console_login_form_001"
rg_ref = "spaces/console_tenant/proto/web_console/auth/console_login_form/console_login_form.rg"
site_id = "console_login_form"
law_rank = 0
lang = "typescript"
source_digest = "sha256:a96a8e2bf988aad9e95451aab562d57773ff285819f575b164b504e9a2b7c8f4"

[[edges]]
edge_id = "e001"
caller_symbol = "LoginForm"
caller_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
caller_line = 28
callee_symbol = "LoginForm"
callee_site = "console_login_form"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
target_start_line = 28
target_end_line = 144

[[edges]]
edge_id = "e002"
caller_symbol = "LoginForm"
caller_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
caller_line = 12
callee_symbol = "console_auth_token"
callee_site = "console_auth_token"
bond_id = "port_console_login_to_auth_token"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/api_client/console_auth_token/console_auth_token.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e003"
caller_symbol = "LoginForm"
caller_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
caller_line = 13
callee_symbol = "console_auth_layout"
callee_site = "console_auth_layout"
bond_id = "port_console_login_to_auth_layout"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_auth_layout/console_auth_layout.tsx"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e004"
caller_symbol = "LoginForm"
caller_file = "spaces/console_tenant/impl/web_console/auth/console_login_form/console_login_form.tsx"
caller_line = 14
callee_symbol = "console_i18n_resolve"
callee_site = "console_i18n_resolve"
bond_id = "port_console_login_to_i18n_resolve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_i18n_resolve/console_i18n_resolve.ts"
target_start_line = 1
target_end_line = 1
