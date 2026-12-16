[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_workspace_access"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_workspace_access"
cka = "conn.workspace_access.bridge"
prg_path = "spaces/conn_workspace_access/proto/transport/conn_workspace_access_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_workspace_access"

[[boundary]]
boundary_id = "@B_conn_workspace_access"
boundary_path = "spaces/conn_workspace_access/boundary/"
intent = "hard-acceptance companion of @S_conn_workspace_access"
