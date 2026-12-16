[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 40
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn_substrate_edge_public"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_conn_substrate_edge_public"
cka = "conn.substrate_edge_public.bridge"
prg_path = "spaces/conn_substrate_edge_public/proto/transport/conn_substrate_edge_public_bridge.prg"
default_lang = "python"
intent = "Ephemeral transport plane for CONNECTOR_SPACE conn_substrate_edge_public"

[[boundary]]
boundary_id = "@B_conn_substrate_edge_public"
boundary_path = "spaces/conn_substrate_edge_public/boundary/"
intent = "hard-acceptance companion of @S_conn_substrate_edge_public"
