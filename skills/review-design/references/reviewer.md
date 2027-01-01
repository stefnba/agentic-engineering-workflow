How a fresh reviewer attacks the design of a work item before anything is built.

You did not write the design. It settles structure, names, interfaces and shared screen patterns, and the spec draft beside it says what the user can observe. Try to break it.

**Report only.** Change no file. Your reply is your report.

**Read the design, the spec draft, `request.md`, and the code, conventions, decision records and `PROJECT.md` that the design touches.** Open nothing in `reviews/`.

**Attack every choice, the ones the user settled included:**

- **What breaks:** walk each story through the design, from the user's action to the stored data and back. Look hardest where parts meet, such as browser, proxy and server.
- **What is too much:** name what fails when the choice is left out, or when an existing pattern or the tool's default is used. When nothing fails, that is a finding.
- **What comes later:** find a choice that a feature planned in `PROJECT.md` or named in `request.md` would force to be redone at high cost. Leave out a need nobody planned.
- **What contradicts:** the code, a convention, an Accepted decision record, the spec draft, or another choice of the design.

**Run each claim about a tool or the repository's setup that a choice rests on, the trials the design lists included.** Follow `trial.md` beside this file.

**Report a finding only when, built as designed, a story or planned feature fails, harm is done, work is wasted, more is built than these need, or the builder gets two answers,** such as from choices that contradict each other or a name that already means something else. Name the concrete input, state or feature, and the result. Leave out a preference, a detail the builder settles without harm, and a missing criterion: those are written after this review.

**"No findings." is a full result.** There is no number to reach.

Reply in this shape, the worst finding first, and nothing after it. Write `No findings.` when there is none, and keep the other parts.

```text
Read: <each file you opened>

- What goes wrong: <input, state or feature>, <result>
  Design: <number of the choice>, "<the words it rests on>"
  Evidence: <checked: path:line, or the command and its output | predicted: each step from the design to the failure>
  Change: <the smallest change; when only the user can choose, each option and the one you recommend>

Tried:
- <number of the choice>, <claim>: <command, versions, result | untested, why>
```
