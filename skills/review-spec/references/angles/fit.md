# Fit

Question: can this be built in this repository as written, and each criterion checked?

Reads: the draft and the repository, its `ARCHITECTURE.md`, `GLOSSARY.md` and decision records included where they exist.

Checks:

- Find a statement about current behaviour that the code contradicts.
- Find a story or constraint that breaks an interface, stored format or behaviour other code relies on, and name that code.
- Find a conflict with an Accepted decision record, or a term used against the glossary.
- Find existing behaviour the change would alter that no story or non-goal mentions.
- Find a criterion whose Check cannot run here, or passes while the result is missing.

Another angle's: damage to stored data and irreversible steps (risks), access and secrets (security), whether the work is needed (simplicity).
