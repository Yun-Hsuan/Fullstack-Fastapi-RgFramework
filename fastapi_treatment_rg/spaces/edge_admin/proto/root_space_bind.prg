[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge_admin"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_http_admin"
cka = "edge.http.admin"
prg_path = "spaces/edge_admin/proto/http_admin/edge_http_admin.prg"
default_lang = "python"
intent = "Admin HTTP edge plane; baseline superuser routes"

[[boundary]]
boundary_id = "@B_edge_admin"
boundary_path = "spaces/edge_admin/boundary/"
intent = "hard-acceptance companion of @S_edge_admin"
