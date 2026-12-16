[header]
schema_version = "2.0"
trg_id = "trg_access_superuser_check_001"
rg_ref = "spaces/access/proto/authz_policy/access_superuser_check/access_superuser_check.rg"
site_id = "access_superuser_check"
law_rank = 0
lang = "python"
source_digest = "sha256:caa7fa75b289c045bc567c5f5c09bb2b8c4f1ff478796067ae198598701c02f8"

[[edges]]
edge_id = "e001"
caller_symbol = "require_superuser"
caller_file = "spaces/access/impl/authz_policy/access_superuser_check/access_superuser_check.py"
caller_line = 13
callee_symbol = "require_superuser"
callee_site = "access_superuser_check"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/access/impl/authz_policy/access_superuser_check/access_superuser_check.py"
target_start_line = 13
target_end_line = 18
