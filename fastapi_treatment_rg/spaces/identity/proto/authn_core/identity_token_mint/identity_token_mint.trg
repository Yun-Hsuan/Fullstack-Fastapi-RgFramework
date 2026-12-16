[header]
schema_version = "2.0"
trg_id = "trg_identity_token_mint_001"
rg_ref = "spaces/identity/proto/authn_core/identity_token_mint/identity_token_mint.rg"
site_id = "identity_token_mint"
law_rank = 0
lang = "python"
source_digest = "sha256:f12772296a6afd3404ae17d54c32461bc8e0f04a9932d56cc267a8fa75c23f8e"

[[edges]]
edge_id = "e001"
caller_symbol = "mint_access_token"
caller_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
caller_line = 13
callee_symbol = "mint_access_token"
callee_site = "identity_token_mint"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/identity/impl/authn_core/identity_token_mint/identity_token_mint.py"
target_start_line = 13
target_end_line = 20
