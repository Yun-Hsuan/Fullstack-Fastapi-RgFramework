[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "workspace"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_item_resource"
cka = "workspace.item.resource"
prg_path = "spaces/workspace/proto/item_resource/workspace_item_resource.prg"
default_lang = "python"
intent = "Item resource product plane"

[[boundary]]
boundary_id = "@B_workspace"
boundary_path = "spaces/workspace/boundary/"
intent = "hard-acceptance companion of @S_workspace"
