# Risks

Question: what goes wrong in honest use that the spec does not cover?

Reads: the draft and the repository.

Checks:

- A dependency fails or is slow partway: what is left half done, and what does the user see?
- Data already stored is overwritten, deleted, left in an old form or misread.
- A step cannot be undone, and no line says how a mistake is prevented or recovered.
- The work cannot be built without a choice that is hard to reverse, and no line or decision record settles it, such as a new datastore, a new outside service, a stored format, or work done at once or in the background. Name the options and what in the repository speaks for each.
- The same action runs twice or at once, by retry or concurrency, and doubles or corrupts its effect.
- A realistic volume makes a criterion fail. Name the volume and why it is realistic.

When the repository already guards against one for this work, it is no finding.

Another angle's: who may see, change or trigger something, and hostile input (security), ordinary empty or invalid input (clarity), clashes with code that relies on current behaviour (fit).
