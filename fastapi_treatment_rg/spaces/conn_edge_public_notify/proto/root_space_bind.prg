[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_edge_public_notify"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_edge_public_notify"
cka = "conn.edge_public_notify.bridge"
prg_path = "spaces/conn_edge_public_notify/proto/transport/conn_edge_public_notify_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_edge_public_notify"

[[boundary]]
boundary_id = "@B_conn_edge_public_notify"
boundary_path = "spaces/conn_edge_public_notify/boundary/"
intent = "hard-acceptance companion of @S_conn_edge_public_notify"
