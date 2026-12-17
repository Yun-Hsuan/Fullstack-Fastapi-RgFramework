[header]
schema_version = "2.0"
trg_id = "trg_notify_mail_send_001"
rg_ref = "spaces/notify/proto/outbound_msg/notify_mail_send/notify_mail_send.rg"
site_id = "notify_mail_send"
law_rank = 0
lang = "python"
source_digest = "sha256:809599a028306875edf437b74f9f38dcf36cc7f4e2f503bf85a39fa93645aca3"

[[edges]]
edge_id = "e001"
caller_symbol = "send_mail"
caller_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
caller_line = 41
callee_symbol = "send_mail"
callee_site = "notify_mail_send"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 41
target_end_line = 60

[[edges]]
edge_id = "e002"
caller_symbol = "build_new_account_email"
caller_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
caller_line = 61
callee_symbol = "build_new_account_email"
callee_site = "notify_mail_send"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 61
target_end_line = 75
