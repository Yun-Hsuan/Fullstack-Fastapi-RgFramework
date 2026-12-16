[header]
schema_version = "2.0"
trg_id = "trg_bridge_notify_dispatch_001"
rg_ref = "spaces/conn_edge_public_notify/proto/transport/bridge_notify_dispatch/bridge_notify_dispatch.rg"
site_id = "bridge_notify_dispatch"
law_rank = 0
lang = "python"
source_digest = "sha256:e556e33a2c57d8ca03a159aa53170a0d81ef2da042fe6afe0f2dda53d6eaa56e"

[[edges]]
edge_id = "e001"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
caller_line = 25
callee_symbol = "dispatch"
callee_site = "bridge_notify_dispatch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
target_start_line = 25
target_end_line = 47

[[edges]]
edge_id = "e002"
caller_symbol = "dispatch"
caller_file = "spaces/conn_edge_public_notify/impl/transport/bridge_notify_dispatch/bridge_notify_dispatch.py"
caller_line = 31
callee_symbol = "send_mail"
callee_site = "notify_mail_send"
bond_id = "@S_conn_edge_public_notify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 1
target_end_line = 1
