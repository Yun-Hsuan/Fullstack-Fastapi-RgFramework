[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_edge_admin_identity"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_edge_admin_identity"
cka = "conn.edge_admin_identity.bridge"
prg_path = "spaces/conn_edge_admin_identity/proto/transport/conn_edge_admin_identity_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_edge_admin_identity"

[[boundary]]
boundary_id = "@B_conn_edge_admin_identity"
boundary_path = "spaces/conn_edge_admin_identity/boundary/"
intent = "hard-acceptance companion of @S_conn_edge_admin_identity"
