# Risks

Question: what goes wrong in real use that the spec does not cover?

Reads: the draft and the repository.

Checks:

- A dependency fails or is slow partway: what is left half done, and what does the user see?
- Data already stored is overwritten, deleted, left in an old form or misread.
- A step cannot be undone, and no line says how a mistake is prevented or recovered.
- The same action runs twice or at once, by retry or concurrency, and doubles or corrupts its effect.
- A realistic volume makes a criterion fail. Name the volume and why it is realistic.

Another angle's: what a hostile user does (security), ordinary empty or invalid input (clarity), clashes with code that relies on current behaviour (fit).
