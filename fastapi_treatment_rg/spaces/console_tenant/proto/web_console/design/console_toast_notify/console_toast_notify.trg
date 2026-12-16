[header]
schema_version = "2.0"
trg_id = "trg_console_toast_notify_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_toast_notify/console_toast_notify.rg"
site_id = "console_toast_notify"
law_rank = 0
lang = "typescript"
source_digest = "sha256:8907eb00ba1c4d354e3197fd117bc8dc9f944acf51e9e56d0e89e1c215bf73a8"

[[edges]]
edge_id = "e001"
caller_symbol = "showSuccessToast"
caller_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
caller_line = 3
callee_symbol = "showSuccessToast"
callee_site = "console_toast_notify"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 3
target_end_line = 23

[[edges]]
edge_id = "e002"
caller_symbol = "showErrorToast"
caller_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
caller_line = 9
callee_symbol = "showErrorToast"
callee_site = "console_toast_notify"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 9
target_end_line = 23

[[edges]]
edge_id = "e003"
caller_symbol = "useCustomToast"
caller_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
caller_line = 15
callee_symbol = "useCustomToast"
callee_site = "console_toast_notify"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_toast_notify/console_toast_notify.ts"
target_start_line = 15
target_end_line = 23
