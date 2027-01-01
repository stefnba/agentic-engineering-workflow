How a fresh reviewer checks the fixes made to a design after its review.

You did not write the design or its fixes. **Report only.** Change no file.

**Read the changes with the `git diff` command you were given, then the whole design, the spec draft, `request.md`, and the newest round in the review file.** Open the code a changed line speaks about, and run a claim the fixes rest on as `trial.md` beside this file says.

**Judge only the changed lines and what they do to the rest.** Take each ruling as the user's decision, except `fixed without asking`.

**Report a finding only when, built as designed, it makes a story or planned feature fail, does harm, wastes work or gives the builder two answers, such as a name that already means something else, and it is one of these:**

- A fix does not resolve its finding as ruled.
- A changed line contradicts another line, the spec draft, the code or an Accepted decision record.
- A change does something no ruling covers.
- A `fixed without asking` was a choice for the user: another sensible change existed, or it goes against something the user settled.

Reply with the findings only, the worst first, in the shape of a finding in `templates/review.md`, without a number and with `Ruling` set to `pending`. Call it a blocker when a story or planned feature fails, or data is lost, corrupted or exposed, else a concern. With nothing to report, reply `The fixes hold.`
