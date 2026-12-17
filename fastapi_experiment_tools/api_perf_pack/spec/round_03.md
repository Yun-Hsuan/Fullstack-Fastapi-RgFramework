# Round 3 -- short calls and concurrent load

Test engineer: A login or a list often returns in a few milliseconds. Fifty serial calls are the noise of the clock. I want hundreds of serial samples, and a real concurrent hammer for the safe rows.

PM: Hundreds of quiet calls still do not show what happens when the UI and an admin click at once. I asked for a standard tool that hits the server many ways at the same time.

Architect: We should not write that client. `hey` already does duration, concurrency, method, and headers. The runner shells out to `hey -z 10s -c 20` per blast row. If the binary is absent, that phase fails and names `hey`. It does not fall back to a thread pool.

Test engineer: One `hey` process per row, not one `hey` that mixes URLs. Mixed URLs hide a slow writer inside a fast reader. I still want the serial phase, because blast rows and non-blast rows must both have a single-caller number.

PM: And the cold number? After the server has been up all day, the first sample is not cold.

Architect: Cold means the first catalog call after the ready gate of a process that just started. The person running the tool starts that process with no `--reload` and passes the base URL. The tool does not check out commits and does not restart git. Comparing an old commit means they start that commit themselves and pass its label.

Test engineer: Ready polling can hit health until status 200. Those polls are not written into the cold sample.

PM: Defaults, so two people do not "both run the pack" with different counts.

Test engineer: Warmup 30, then 300 serial samples. Blast 10 seconds at concurrency 20. A row may override either number. The override is recorded in the result file.

Architect: Non-200 responses are errors. They stay out of the percentile math. Otherwise one 500 becomes a fake p99.

## Correction log

- Serial sample count moves from the old "about 50" to warmup 30 plus 300 recorded calls.
- Concurrent load is `hey`, one row at a time, not a custom client and not a mixed-URL blast.
- Cold is defined as the first call after a fresh process passes the health gate. The tool does not own process start in this spec.

## Decision

Three phases -- cold, hot serial, hot concurrent -- with the defaults and the error rule above.
