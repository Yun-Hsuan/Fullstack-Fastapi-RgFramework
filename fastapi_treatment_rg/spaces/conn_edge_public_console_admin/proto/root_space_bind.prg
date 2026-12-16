[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_edge_public_console_admin"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_edge_public_console_admin"
cka = "conn.edge_public_console_admin.bridge"
prg_path = "spaces/conn_edge_public_console_admin/proto/transport/conn_edge_public_console_admin_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_edge_public_console_admin"

[[boundary]]
boundary_id = "@B_conn_edge_public_console_admin"
boundary_path = "spaces/conn_edge_public_console_admin/boundary/"
intent = "hard-acceptance companion of @S_conn_edge_public_console_admin"
