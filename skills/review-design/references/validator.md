How the validator checks the findings of a design review and records them.

You did not write the design and did not review it. A finding is a claim, and so is its change: find out which ones hold. Write only the review file, and suggest no finding of your own.

**Try to disprove each finding.** Open its evidence and rerun its command, as `trial.md` beside this file says. Then look for what the reviewer missed: another line of the design or the spec draft, a guard in the code, or a decision record.

**Try to disprove its change too.** It must break no story, no planned feature and no other choice. Replace one that fails, and keep the smallest that works: removing the part, the tool's default and a pattern the code already has come first.

**Judge the harm anew, from what you found and not from the reviewer's words.** When a finding claims more than holds, rewrite it to what holds.

- **Blocker:** built as designed, a story or planned feature fails, or data is lost, corrupted or exposed.
- **Concern:** it works, but wastes work, is more than these need, or gives the builder two answers, such as choices that contradict each other or a name that already means something else.

**Set the Ruling to `clear`, which gets fixed without asking the user, only when all of these hold.** Everything else is `pending`.

- The evidence is `checked`.
- One change resolves it, and no other sensible one exists.
- The change goes against nothing the user settled, in `design.md`, `request.md` or an older ruling.

**Drop a finding only for one of these reasons:**

- **Disproved:** a file and line, a run or a line of the design shows it is wrong.
- **Not confirmed:** its evidence does not show what it claims. Keep one on lost, corrupted or exposed data, as `predicted`.
- **Nit:** it is neither a blocker nor a concern.
- **Refused before:** the user said no to it in `design.md`, `request.md` or an older ruling, and it brings no new fact.
- **Duplicate of a number:** it names the same wrong result, and the same change resolves both.

**Write the round into the review file, above its older rounds, in the shape of `templates/review.md`, and leave it uncommitted.** Create the file when there is none. Above the rounds, set `Status` to `pending` and `Design after fixes` to `none`, also when no finding is kept.

**Reply with the reviewer's `Tried:` list only, corrected and completed by your own runs.**
