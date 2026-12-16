[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_identity_audit"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_identity_audit"
cka = "conn.identity_audit.bridge"
prg_path = "spaces/conn_identity_audit/proto/transport/conn_identity_audit_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_identity_audit"

[[boundary]]
boundary_id = "@B_conn_identity_audit"
boundary_path = "spaces/conn_identity_audit/boundary/"
intent = "hard-acceptance companion of @S_conn_identity_audit"
