# Security

Question: who could see, change or spend something they should not?

Reads: the draft and the repository. When the work touches none of the checks below, report no findings.

Checks:

- A story names no limit on who may do it, or no criterion keeps one user or tenant out of another's data.
- Input from outside reaches a query, command, path, page or prompt.
- A secret or personal data is stored, logged, shown or sent to a third party without need.
- The work adds an entry point, a permission or an outside dependency that widens access.
- Deliberate repetition of an action costs money, sends messages or blocks others.

Another angle's: accidents and load from honest use (risks), ordinary invalid input with no hostile use (clarity).
