[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_edge_public_edge_admin"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_edge_public_edge_admin"
cka = "conn.edge_public_edge_admin.bridge"
prg_path = "spaces/conn_edge_public_edge_admin/proto/transport/conn_edge_public_edge_admin_bridge.prg"
default_lang = "python"
intent = "Compose bridge: edge_public mounts edge_admin routers"

[[boundary]]
boundary_id = "@B_conn_edge_public_edge_admin"
boundary_path = "spaces/conn_edge_public_edge_admin/boundary/"
intent = "hard-acceptance companion of @S_conn_edge_public_edge_admin"
