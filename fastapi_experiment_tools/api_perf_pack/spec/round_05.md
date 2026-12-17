# Round 5 -- freeze

PM: Read the four decisions back. One catalog. Shared routes only, health is a gate, private users is out, writes are serial. Three phases, `hey` for blast, hundreds of serial samples. A new route is uncovered until its row exists. Latency is printed and does not fail the run.

Test engineer: I am checking the defaults one more time. Warmup 30, serial samples 300, `hey -z 10s -c 20`. Blast default is on only for `GET` and `POST /login/access-token`. Every other write is `blast: false`, `serial: true`, `cold: true`. Errors stay out of percentiles.

Architect: I am checking the boundary. Spec files live under `fastapi_experiment_tools/api_perf_pack/spec/`. No `.prg`. No treatment edit. No git checkout inside the tool. No hand-written concurrent client. The runner is a later plan. This plan's execution writes the five round files and `SPEC.md` only.

PM: If a later round changes a default, it writes `round_06.md` and edits `SPEC.md`. It does not rewrite rounds 1 through 5.

Test engineer: Agreed. The round files are the history. `SPEC.md` is the current contract.

Architect: Agreed. `SPEC.md` copies the frozen bullets below and points at the rounds for the argument.

## Correction log

- No new objection changed a number.
- Added the rule that later changes append a round and edit `SPEC.md`. They do not rewrite earlier rounds.

## Decision

Freeze. `SPEC.md` contains only the frozen contract. The argument stays in rounds 1 through 5.
