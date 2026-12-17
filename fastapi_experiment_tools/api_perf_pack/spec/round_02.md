# Round 2 -- which routes are in the pack

Test engineer: I listed every `/api/v1` route that exists on both baseline and treatment: login and token check, password recovery and reset, recovery HTML, items list/get/create/update/delete, signup, me get/patch/password/delete, admin user list/create/get/patch/delete, and test email.

PM: Health check is the first call I would time. Users notice a dead server before a slow list.

Architect: Health is how we know the process is listening. If we time it, we time the ready probe and then call that number cold. The ready probe stays outside the samples.

Test engineer: Baseline also has a private `POST /users/` that treatment does not serve. I almost added it.

Architect: A one-sided route is not a comparison. Leave it out. If treatment grows a route baseline lacks, that row waits until both sides have it, or it is marked treatment-only and compare skips the baseline column. v1 has no treatment-only rows.

PM: Password reset and the deletes are part of the story. The refactor touched those paths. Cutting them makes the pack a read-only demo.

Test engineer: If the blast calls delete-me, every later sample has no user. I will not put those in the concurrent hammer. I still want them in the catalog.

Architect: Add a `blast` flag on the row. Concurrent phase reads the flag. Serial phase still runs the row once the setup row has built a disposable target. The catalog keeps the write. The hammer does not.

PM: Who decides the flag for a new route?

Test engineer: Default is the conservative one. `GET` and `POST /login/access-token` may be blasted. Everything that creates, updates, or deletes starts with `blast: false` until someone writes why it is safe.

Architect: That default belongs in the spec, not in a review comment that will be forgotten.

## Correction log

- Health moved from "sample" to "ready gate".
- Private `POST /users/` removed.
- Writes stay in the pack and gain `blast: false` instead of being deleted from the list.

## Decision

The shared route list from the test engineer is the v1 catalog, with the blast default above.
