[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "edge_public"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_http_edge"
cka = "edge.http.edge"
prg_path = "spaces/edge_public/proto/http_edge/edge_http_edge.prg"
default_lang = "python"
intent = "Public HTTP edge plane; tenant_surface; settings load; admin promoted to @S_edge_admin"

[[boundary]]
boundary_id = "@B_edge_public"
boundary_path = "spaces/edge_public/boundary/"
intent = "hard-acceptance companion of @S_edge_public"
