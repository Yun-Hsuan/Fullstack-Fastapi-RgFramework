[header]
schema_version = "2.0"
trg_id = "trg_audit_event_record_001"
rg_ref = "spaces/audit/proto/authn_trail/audit_event_record/audit_event_record.rg"
site_id = "audit_event_record"
law_rank = 0
lang = "python"
source_digest = "sha256:ce6d8b019b6b9cce5bd01fdf220d51aae88dbec0be93ce338566e3317b1af61f"

[[edges]]
edge_id = "e001"
caller_symbol = "record_authn_event"
caller_file = "spaces/audit/impl/authn_trail/audit_event_record/audit_event_record.py"
caller_line = 20
callee_symbol = "record_authn_event"
callee_site = "audit_event_record"
bond_id = "LOCAL"
resolution = "explicit"
mechanism = "direct_call"
target_file = "spaces/audit/impl/authn_trail/audit_event_record/audit_event_record.py"
target_start_line = 20
target_end_line = 25
