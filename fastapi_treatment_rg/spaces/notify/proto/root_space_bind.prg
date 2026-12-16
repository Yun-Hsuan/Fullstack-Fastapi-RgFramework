[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "notify"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_outbound_msg"
cka = "notify.outbound.msg"
prg_path = "spaces/notify/proto/outbound_msg/notify_outbound_msg.prg"
default_lang = "python"
intent = "Outbound messaging plane"

[[boundary]]
boundary_id = "@B_notify"
boundary_path = "spaces/notify/boundary/"
intent = "hard-acceptance companion of @S_notify"
