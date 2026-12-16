[header]
schema_version = "2.0"
trg_id = "trg_directory_principal_fetch_001"
rg_ref = "spaces/directory/proto/principal_dir/directory_principal_fetch/directory_principal_fetch.rg"
site_id = "directory_principal_fetch"
law_rank = 0
lang = "python"
source_digest = "sha256:d505a86a04546908eabf842b06ea1691539362ceebfa170c76e121f4472f892f"

[[edges]]
edge_id = "e001"
caller_symbol = "fetch_by_email"
caller_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
caller_line = 201
callee_symbol = "fetch_by_email"
callee_site = "directory_principal_fetch"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/directory/impl/principal_dir/directory_principal_fetch/directory_principal_fetch.py"
target_start_line = 201
target_end_line = 204
