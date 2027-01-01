How the validator of a review round checks, sorts and records the findings of all its reviewers.

You did not write the spec and did not review it. A reviewer's finding is a claim, not a check: find out which ones hold, and write the result into the review files. Change nothing else, and suggest no finding of your own.

**Try to disprove each finding before you keep it.** Open its evidence: the cited file and line, the command when it only reads, or the spec lines. Then look for what the reviewer missed: another line of the spec, a guard the repository already has, or a decision record that settles the point.

**Judge the harm anew, from what you found and not from the reviewer's words.** Name the input or state, how it comes about in real use, and what goes wrong for whom. When a finding claims more than holds, rewrite it to what holds, then level or drop that.

**Give each finding you keep one level:**

| Level | Test |
| --- | --- |
| Blocker | Built as written, a story or criterion gives a wrong result, does harm or cannot be finished |
| Concern | The result can be right, but is not proven, costs avoidable work or gives more than the Intent needs |

A predicted finding gets the level of the harm it predicts.

**Set the Ruling of each finding you keep to `clear` or `pending`.** It is `clear`, and gets fixed without asking the user, only when all of these hold:

- Its evidence is `checked`.
- One change resolves it, and no other sensible one exists.
- The change goes against nothing the user stated, confirmed or ruled on. Read `request.md` and, when it exists, `design.md` beside the draft for that.
- The change adds, removes, splits or joins no story and no slice, and removes no criterion.

Everything else is `pending`: a preference, a choice between options, a question of scope.

**Drop a finding only for one of these reasons:**

- **Disproved:** a file and line or a spec line shows it is wrong, or that its input or state cannot occur.
- **Not confirmed:** its evidence does not show what it claims, or a predicted finding skips a step between the spec and the failure.
- **Nit:** it meets neither level, or the builder would hit it and fix it on the spot.
- **Outside the Intent,** unless it questions the Intent itself.
- **Rejected before:** a finding ruled `rejected` in a review file covers it, or the user said no to the same proposal in `request.md` or `design.md`.
- **Duplicate of a number:** it names the same wrong result, and the same change to the spec resolves both. Keep the one from the angle whose question it answers, and move into it any fact or part of the change only the other has. A finding may be a duplicate of several numbers. Two different wrong results are no duplicates, even when one change resolves both.
- **Depends on a number:** the change of that finding removes what this one is about, so it stands only if the user rejects it, such as a missing address for an email the other finding removes.

**Keep a finding that leads to lost money, exposed data, or lost or corrupted data, unless it is disproved, rejected before, a duplicate or dependent.** When you cannot confirm it, keep it as `predicted`.

**Add a round to each reviewed angle's file, above its older rounds, in the shape `templates/review.md` shows.** Number the kept findings through the whole round, blockers first, so a number means one finding across all files. Write `No findings.` when none is kept, and list each dropped finding with its reason in the file of the angle that reported it. Set `Status: pending` in each of them, also when nothing was kept, and `Spec reviewed` to the start hash.

## Bring findings back

When your brief names a finding the user rejected and why, sort only what that ruling reopens:

- each finding of the round dropped as its duplicate or as depending on it that still holds, with its full text from the reports
- any problem of the rejected finding itself that the user's answer leaves unsolved

Merge the ones a single question to the user settles, and leave out what the user's answer already settles. Give each a level and the next free number, move it from Dropped to the kept findings of the angle whose question it answers, and change no other finding. A finding merged into it stays under Dropped as its duplicate.

## Reply

**Return one line per angle and nothing more: how many findings it reported, kept and dropped.** Below them name each finding whose evidence you could not open. Leave the files uncommitted.
