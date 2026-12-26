# Why review-spec is built this way

For maintainers. `skills/review-spec/SKILL.md` wins where the two differ.

**State: designed with the owner on 2026-12-25 and 2026-12-26, and tried on sample specs only.** The owner has confirmed these points; the ones under Not settled still wait for their word:

- Only the user starts the skill.
- Every spec starts with all angles, and only the user skips one.
- Each angle has one file beside the draft.
- One fresh subagent reviews per angle.
- The cut into slices is one angle.
- The skill stops when the harness has no subagents.
- The angles are purpose, simplicity, clarity, fit, risks, security and slices, and each asks one question.
- Clarity's summary of the spec is shown above the findings.
- One fresh validator sorts the findings of a round, not the main agent.
- A kept finding is a blocker or a concern, and nits are left out.
- A finding that would change a line of the spec belongs here; any other, such as which helper to reuse, belongs to `review-code`.

`publish-spec` reads the review files, so a change to their names, `Status` line or hashes changes that skill too.

## Reasons

- **Front matter: only the user starts it.** The owner wants the user to decide when a spec is reviewed, so no other skill runs it. Rejected: `shape` running the review itself. The owner named an agent starting it as a possible later change. Source: owner, 2026-12-25.
- **Only the user skips an angle: every spec starts with all of them.** No work item has a size class, so nothing marks a spec as small, and a review of intent catches a wrong build before code exists. This reverses the owner's decision of 2026-12-21 that every spec gets the same review, none lighter. Source: owner, 2026-12-21 and 2026-12-25.
- **Run the reviewers: one fresh subagent per angle.** Rejected: one subagent that covers everything. Source: owner, 2026-12-21.
- **Guardrails: stop without subagents.** Reviewers must never have seen the author's reasoning (UC-7). Source: owner, design notes before 2026-12-07.
- **Run the reviewers: a failed reviewer has not reviewed, and hashes mark what was read.** The most reported failure of review steps is reviewing the wrong thing or reading unreadable input as clean. Source: `docs/research/0006-review-angles.md`, Reported weaknesses in issues and evaluations.
- **Run the reviewers: no earlier findings.** A later reviewer that sees them checks the fixes instead of reading the spec; the validator drops what was rejected. Source: Assumed.
- **Sort and write: finding and sorting are apart.** A plan review produced findings the owner judged mostly noise, although `AGENTS.md` already told the agent to leave out a suggestion that fixes no failure. So a finding without a named state and wrong result is dropped by its form, and the reviewer gets the goal so it can leave out what falls outside it. Source: owner, by 2026-12-16, for the user ruling on what is kept; the notes of `review-spec`, no state recorded, for the rest.
- **Sort and write: two levels, no nits.** The owner wants to see what matters first and no long list. Two levels need one question, whether the result is wrong; a third level for nits would fill the list again. This reverses the agent's earlier choice of no severity scale. Source: owner, 2026-12-25.
- **Sort and write: a fresh validator sorts, not the main agent.** The main agent may have written the spec in the same session and would judge objections to its own work. A reviewer also states a guess in the same tone as a fact (`docs/agent-failure-modes.md`), so someone has to open the evidence. Claude Code's code-review plugin confirms each bug finding with a fresh subagent of its own; one validator for the whole round is used here because only an agent that sees all findings can spot duplicates, 17 of 27 in one trial. This reverses the owner's earlier decision that the main agent sorts. Source: owner, 2026-12-25; the labels `checked` and `predicted` are Assumed.
- **Run the reviewers: reports go to files.** The main agent would otherwise retype every finding into the validator's prompt.
- **Sort and write: dropped findings stay in the file with a reason, and harm to money or data is not dropped as unconfirmed.** Compound Engineering's stricter filter made reviewers drop real security and money defects (`docs/research/0024-spec-review-angles.md`). In the trial, the first draft of this skill dropped a customer name that runs as a spreadsheet formula, and no file recorded it.
- **Sort and write: a finding may depend on another.** In the trial, the missing address for a monthly email mattered only if the user kept the email. A second run answered that finding with "we keep the email", and the findings it needed sat in the files as duplicates. So duplicates come back too when they still hold. A validator brings them back: when the main agent did it, nine findings returned for that one answer, and a validator merged them into four. Source: trial, 2026-12-25.
- **Sort and write: the round is committed before the rulings.** Every trial run named the uncommitted findings as a gap: a lost worktree would have lost the round. Source: trial, 2026-12-25.
- **Security angle: apart from risks.** Risks asks what goes wrong in honest use, security what someone could reach or trigger that they should not. The owner first merged the two, then split them again because the merged angle held more than twice the checks of any other. It runs on every spec, because only the user skips an angle. Source: owner, 2026-12-26.
- **Angles: one question each.** The owner found too many checks packed into one angle: "is there a simpler way" and "is this the right problem" are different questions, and what already exists is neither. So a check sits in the angle whose question it answers. Reviewers run in parallel, so one more adds tokens and duplicates more than waiting, and the validator removes the duplicates. Rejected: an angle for duplication alone, because before code it is one check on what the repository already does, which fit reads anyway. Repeated helpers show only in code. Source: owner, 2026-12-25.
- **Run the reviewers: reports stay until the rulings are in.** In a trial they were deleted after sorting, and a finding brought back later had only its title left. Source: trial, 2026-12-25.
- **Clarity angle: the user sees how a fresh reader understood the spec.** A reviewer that misreads the spec with confidence reports no finding, and only the user can see the difference from what they meant. The Elephant Goldfish Model asks the reviewer to paraphrase first (`docs/research/0024-spec-review-angles.md`). The main agent copies the text from the report, because it may have written the spec and would restate its own intent. Rejected: showing it only beside findings, because a misread spec can have none. Source: owner, 2026-12-26.
- **Fit angle: every statement about today's system is checked.** A spec that had passed its own review held three wrong claims and seven partly wrong ones about the code (`docs/research/0024-spec-review-angles.md`). In the trial, this check found two planted false claims, one of which exposed other tenants' invoices.
- **Choose the angles: a first review asks nothing.** The owner wants a round as quick as possible, and the question would wait for an answer that is nearly always "none".
- **Run the reviewers: a report opens with a `Read:` line.** "No findings." from a reviewer that never opened the draft would read like a clean one.
- **Simplicity angle: a choice that rests only on precedent.** A code review elsewhere passed a change whose default the owner would have questioned: the brief argued from the platform and the references, and the reviewers took it as settled. By the main agent's account. The fix writes the wanted behaviour into the spec, where code review checks it.
- **Slices angle: the cut is reviewed.** The spec is approved with its cut, so the cut gets an angle of its own. Source: owner, 2026-12-21.
- **Take the rulings and fix: a criterion fix updates the Slices section at once.** Placing the id later changed the hash, and publishing called every review outdated. Source: dry run, 2026-12-25.
- **Record and commit: one commit, hashes set with `git hash-object -w`.** With the blocking line in a second commit, a session ending between the two passed every publish check with unconfirmed slices. Source: dry run, 2026-12-25.
- **Take the rulings and fix: records are written from inside the spec worktree.** From the main checkout they would land on the target branch, and publishing would not carry them. Source: dry run, 2026-12-25.
- **Guardrails: commit by path with `git add -f`.** A repository that ignores `.work/` refused the review files. Source: dry run, 2026-12-25.
- **One file per angle, rounds as sections.** Rejected: a file per round. Source: owner, 2026-12-25, for one file per angle. The agent proposed the rounds as sections, and only the owner's general yes of that day covers them.
- **Reversed: `shape` ran the review and `interview-me`.** The review is now a command of its own, and `interview-me` is only recommended. Source: owner, 2026-12-25.

## Not settled

**Assumed** means the agent chose it and the owner has not confirmed it. A point the owner leans towards says so.

- **Assumed.** An angle runs or is skipped, with no setting for how thoroughly, because a light review would look like a full one in the record. The owner raised thoroughness on 2026-12-25 and has not decided it.
- **Assumed.** The wording of the checks in `references/angles/`. Two go beyond the first draft: risks reports a hard-to-reverse choice the spec forces and leaves open, and purpose reports an outcome of the Intent that no criterion delivers. The evidence for separate reviewers is mixed, as splitting finds more and raises more false alarms (`docs/research/0024-spec-review-angles.md`).
- **Assumed.** A repository with little code gives the fit angle little to check against. It still runs, because only the user skips an angle.
- **Assumed.** Fixes the user ruled on make no angle stale: the user saw them, and another round is one command away.
- **Assumed.** The slices reopen only when slices are added, removed, split or joined, or it is unclear which slice a criterion belongs to. The user ruled on the fix and saw the diff, so a new criterion in an existing slice needs no new yes.
- **Assumed.** When a fix reopens the slices, `Spec after fixes` holds the hash from before the blocking line is added, so confirming an unchanged cut leaves the review current. A changed cut shows as a changed spec. That version is stored but in no commit until the user confirms, so git may prune it after its grace period, and then the diff of the two hashes fails.
- **Assumed.** The skill stops on a blocking open question, unconfirmed slices included, because a reviewer would report the known gap.
- **Assumed.** Dropped findings are written to the review file, and those about lost money or exposed or lost data are kept unless disproved, rejected before, a duplicate or dependent.
- **Assumed.** `Status` stays `pending` while a ruling is open, so publishing warns about an interrupted round, and `Ruling: pending` lines let a fresh session resume it.
- **Assumed.** One round, and only the user starts another. In one controlled test a second round found more and lowered precision and recall taken together (F1; `docs/research/0024-spec-review-angles.md`).
- **Assumed.** The first review starts without a question about skips; the user names a skip with the command.
- **Assumed.** The main agent applies a fix only after the user's ruling on that finding, and withdraws a finding only for a fact it can name.
- **Open.** Whether the test below has a use, proposed untested in the design notes for skipping the whole review or for a later shortcut for trivial changes. Every line must hold: it fits one slice and one pull request; it changes no public interface, data schema or stored format; it touches no authentication, payment, secret or destructive operation, and a revert undoes it; it adds no concurrency; it rests on no unverified assumption about an external system; its intended behaviour and its check fit in two sentences, which the code reviewer treats as the spec. Settles it: use of the workflow in a real repository.
- **Open.** A budget for how much review the user reads. Settles it: the owner's choice after use.
- **Open.** Which angles the code review covers. It belongs to `review-code`, a separate skill by the owner's decision; its candidates are in `docs/research/0006-review-angles.md`. Settles it: the owner's choice when that skill is written.
- **Open.** What the review of 2026-12-25 found in this skill and left for its design session. A change to `Status` or the hashes changes the step "Ask about missing reviews" of `publish-spec` too. Settles it: the owner's choice in that session.
  - **One `git diff` for both hashes:** compare the draft with the last commit that touched `reviews/`. It costs staleness per angle: after an edit, a rerun of one angle makes the others look current. Confirming a reopened cut also counts as a change, so publishing asks once more.
  - **Plain `Status` values and one commit per round:** `pending`, `reviewed` and `skipped by the user`, with the rounds counted from their headings. Skips then stay uncommitted until the round ends.
