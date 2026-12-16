[header]
schema_version = "2.0"
trg_id = "trg_bridge_notify_dispatch_001"
rg_ref = "spaces/conn_edge_public_notify/proto/transport/bridge_notify_dispatch/bridge_notify_dispatch.rg"
site_id = "bridge_notify_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:41dbd7d86f5d6caaea1f1121fea69ef17b09ef15f51383377077e08f644c8be4"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
caller_line = 65
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 65
target_end_line = 70

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
caller_line = 39
callee_symbol = "send_mail"
callee_site = "notify_mail_send"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e003"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
caller_line = 48
callee_symbol = "build_new_account_email"
callee_site = "notify_mail_send"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 58
target_end_line = 58
