[header]
schema_version = "2.0"
trg_id = "trg_notify_mail_send_001"
rg_ref = "spaces/notify/proto/outbound_msg/notify_mail_send/notify_mail_send.rg"
site_id = "notify_mail_send"
law_rank = 0
lang = "python"
source_digest = "sha256:8e9bb057803dc21e4f41a3f068fb8309dc9cc24431e7a2fbc66f80377436824b"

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
target_end_line = 55

[[edges]]
edge_id = "e002"
caller_symbol = "build_new_account_email"
caller_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
caller_line = 58
callee_symbol = "build_new_account_email"
callee_site = "notify_mail_send"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/notify/impl/outbound_msg/notify_mail_send/notify_mail_send.py"
target_start_line = 58
target_end_line = 71
