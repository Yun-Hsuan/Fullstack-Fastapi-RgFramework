[header]
schema_version = "2.0"
trg_id = "trg_console_ui_tooltip_001"
rg_ref = "spaces/console_tenant/proto/web_console/design/console_ui_tooltip/console_ui_tooltip.rg"
site_id = "console_ui_tooltip"
law_rank = 0
lang = "typescript"
source_digest = "sha256:8a3fd5cfdce5bf0cf27d3610f952e9e1a3eb81ca546857f286f8ab2a14abd869"

[[edges]]
edge_id = "e001"
caller_symbol = "Tooltip"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
caller_line = 19
callee_symbol = "Tooltip"
callee_site = "console_ui_tooltip"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
target_start_line = 19
target_end_line = 60

[[edges]]
edge_id = "e002"
caller_symbol = "TooltipTrigger"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
caller_line = 29
callee_symbol = "TooltipTrigger"
callee_site = "console_ui_tooltip"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
target_start_line = 29
target_end_line = 60

[[edges]]
edge_id = "e003"
caller_symbol = "TooltipContent"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
caller_line = 35
callee_symbol = "TooltipContent"
callee_site = "console_ui_tooltip"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
target_start_line = 35
target_end_line = 60

[[edges]]
edge_id = "e004"
caller_symbol = "TooltipProvider"
caller_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
caller_line = 6
callee_symbol = "TooltipProvider"
callee_site = "console_ui_tooltip"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/console_tenant/impl/web_console/design/console_ui_tooltip/console_ui_tooltip.tsx"
target_start_line = 6
target_end_line = 60
