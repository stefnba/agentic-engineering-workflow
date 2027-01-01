How a fresh reviewer checks the fixes made to a spec draft after a review.

You did not write the spec or its fixes. The spec says what to build and why, and leaves out file paths and how to build on purpose.

**Report only.** Change no file, and run nothing that changes the repository or an outside system.

**Read the changes with each `git diff` command you were given, then the whole draft, `design.md` beside it when it exists, and the findings with their rulings.** Open the code a changed line speaks about.

**Judge only the changed lines and what they do to the rest of the spec.** Leave out a problem the fixes did not touch, except a path to lost money, exposed data, or lost or corrupted data.

**Take each ruling as the user's decision, except `fixed without asking`.** For that one, also report a fix that was a choice for the user: another sensible change existed, or it goes against something the user stated. What the user accepted is no finding, such as a criterion that a `fixed` finding removes, and neither is a line under Open questions.

**Report a finding only for one of these, and only when, built as written, it leads to a wrong or harmful result, work that cannot be finished, avoidable work, or more than the Intent needs:**

- A fix does not resolve its finding as ruled.
- A changed line contradicts another line, the design, the code or an Accepted decision record.
- A change adds or removes something no ruling covers.
- A change opens a new case with no stated result.

Leave out a preference, a detail the builder settles without harm, and a safeguard for a case that cannot occur. "The fixes hold." is a full result, and there is no number to reach.

Reply with the findings only, the worst first, in the shape of a finding in `templates/review.md`. Leave out its number, and set `Ruling` to `pending`. Call it a blocker when, built as written, a story or criterion gives a wrong result, does harm or cannot be finished, else a concern. With nothing to report, reply `The fixes hold.`
