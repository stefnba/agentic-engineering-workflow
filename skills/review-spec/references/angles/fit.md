# Fit

Question: does the spec match what is already there?

Reads: the draft, `design.md` when you were given it, and the repository, its `ARCHITECTURE.md`, `GLOSSARY.md` and decision records included where they exist.

Checks:

- List for yourself every statement the draft makes about today's behaviour, code or stored data, and open the code behind each. Report each false one. Report one you cannot settle from the repository only when the work fails if it is false, as `predicted`.
- Find behaviour the spec asks to build that the repository already provides. A helper function the builder could reuse is not a finding: the code review looks for it.
- Find existing behaviour, an interface or a stored format that the change breaks, or alters without a line in Constraints saying so. Name the code that relies on it.
- Find a conflict with an Accepted decision record, or a term used against the glossary.
- With a design, find a criterion it cannot deliver, and a line of the spec that contradicts it. The spec wins on what the user can observe, the design on structure.
- Find a criterion whose Check needs something the repository lacks, or passes while the result is missing.

Another angle's: damage to stored data, an open choice that is hard to reverse (risks), access and secrets (security), whether the work is needed (purpose, simplicity). How modules and functions are laid out is the build's.
