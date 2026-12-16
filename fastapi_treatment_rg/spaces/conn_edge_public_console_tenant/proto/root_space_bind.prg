[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_edge_public_console_tenant"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_edge_public_console_tenant"
cka = "conn.edge_public_console_tenant.bridge"
prg_path = "spaces/conn_edge_public_console_tenant/proto/transport/conn_edge_public_console_tenant_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_edge_public_console_tenant"

[[boundary]]
boundary_id = "@B_conn_edge_public_console_tenant"
boundary_path = "spaces/conn_edge_public_console_tenant/boundary/"
intent = "hard-acceptance companion of @S_conn_edge_public_console_tenant"
