[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "directory"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_principal_dir"
cka = "directory.principal.dir"
prg_path = "spaces/directory/proto/principal_dir/directory_principal_dir.prg"
default_lang = "python"
intent = "Principal directory plane"

[[boundary]]
boundary_id = "@B_directory"
boundary_path = "spaces/directory/boundary/"
intent = "hard-acceptance companion of @S_directory"
