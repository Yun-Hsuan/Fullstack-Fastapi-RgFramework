[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_directory_access"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_directory_access"
cka = "conn.directory_access.bridge"
prg_path = "spaces/conn_directory_access/proto/transport/conn_directory_access_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_directory_access"

[[boundary]]
boundary_id = "@B_conn_directory_access"
boundary_path = "spaces/conn_directory_access/boundary/"
intent = "hard-acceptance companion of @S_conn_directory_access"
