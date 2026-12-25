# Why review-spec is built this way

For maintainers. `skills/review-spec/SKILL.md` wins where the two differ.

**State: first draft, not confirmed.** The owner designs this skill and its angles in a session of its own, planned on 2026-12-25. Until then, build on only these points, which the owner settled:

- Only the user starts the skill.
- Every spec starts with all angles, and only the user skips one.
- Each angle has one file beside the draft.
- One fresh subagent reviews per angle.
- The cut into slices is one angle.
- The skill stops when the harness has no subagents.

Everything else in the skill, its other angles included, is open to change. `publish-spec` reads the review files, so a change to their names, `Status` line or hashes changes that skill too.

## Reasons

- **Front matter: only the user starts it.** The owner wants the user to decide when a spec is reviewed, so no other skill runs it. Rejected: `shape` running the review itself. The owner named an agent starting it as a possible later change. Source: owner, 2026-12-25.
- **Only the user skips an angle: every spec starts with all of them.** No work item has a size class, so nothing marks a spec as small, and a review of intent catches a wrong build before code exists. This reverses the owner's decision of 2026-12-21 that every spec gets the same review, none lighter. Source: owner, 2026-12-21 and 2026-12-25.
- **Run the reviewers: one fresh subagent per angle.** Rejected: one subagent that covers everything. Source: owner, 2026-12-21.
- **Guardrails: stop without subagents.** Reviewers must never have seen the author's reasoning (UC-7). Source: owner, design notes before 2026-12-07.
- **Run the reviewers: a failed reviewer has not reviewed, and hashes mark what was read.** The most reported failure of review steps is reviewing the wrong thing or reading unreadable input as clean. Source: `docs/research/0006-review-angles.md`, Reported weaknesses in issues and evaluations.
- **Run the reviewers: no earlier findings.** A later reviewer that sees them checks the fixes instead of reading the spec; the main agent drops what was rejected. Source: Assumed.
- **Sort and write: the reviewer finds and the main agent sorts.** A plan review produced findings the owner judged mostly noise, although `AGENTS.md` already told the agent to leave out a suggestion that fixes no failure. So a finding without a named state and wrong result is dropped by its form, and the reviewer gets the goal so it can leave out what falls outside it. Source: owner, by 2026-12-16, for the main agent sorting and the user ruling on what it keeps; the notes of `review-spec`, no state recorded, for the rest.
- **Sort and write: the dropped findings are counted.** The user can ask for them. The list of kept findings carries no count, so no number can disagree with it. Source: the notes of `review-spec`, no state recorded.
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
- **Assumed.** The angles are clarity, simplicity, fit, risks, security and slices, with the checks in `references/angles/`. They are drawn from `docs/research/0006-review-angles.md`, the design notes' candidate (restate and guess; scope, risks, fit and test coverage) and the failures above. The slices angle is the owner's (2026-12-21); the others are not decided.
- **Assumed.** Fixes the user ruled on make no angle stale: the user saw them, and another round is one command away.
- **Assumed.** The slices reopen only when slices are added, removed, split or joined, or it is unclear which slice a criterion belongs to. The user ruled on the fix and saw the diff, so a new criterion in an existing slice needs no new yes.
- **Assumed.** When a fix reopens the slices, `Spec after fixes` holds the hash from before the blocking line is added, so confirming an unchanged cut leaves the review current. A changed cut shows as a changed spec. That version is stored but in no commit until the user confirms, so git may prune it after its grace period, and then the diff of the two hashes fails.
- **Assumed.** The skill stops on a blocking open question, unconfirmed slices included, because a reviewer would report the known gap.
- **Assumed.** Dropped findings are not written to the review file, so a later session cannot show them.
- **Assumed.** `Status` stays `pending` while a ruling is open, so publishing warns about an interrupted round, and `Ruling: pending` lines let a fresh session resume it.
- **Assumed.** No severity scale: a finding is kept or dropped. The number of rounds is the user's choice.
- **Open.** Whether the test below has a use, proposed untested in the design notes for skipping the whole review or for a later shortcut for trivial changes. Every line must hold: it fits one slice and one pull request; it changes no public interface, data schema or stored format; it touches no authentication, payment, secret or destructive operation, and a revert undoes it; it adds no concurrency; it rests on no unverified assumption about an external system; its intended behaviour and its check fit in two sentences, which the code reviewer treats as the spec. Settles it: use of the workflow in a real repository.
- **Open.** A budget for how much review the user reads. Settles it: the owner's choice after use.
- **Open.** Which angles the code review covers. It belongs to `review-code`, a separate skill by the owner's decision; its candidates are in `docs/research/0006-review-angles.md`. Settles it: the owner's choice when that skill is written.
- **Open.** What the review of 2026-12-25 found in this skill and left for its design session. A change to `Status` or the hashes changes the step "Ask about missing reviews" of `publish-spec` too. Settles it: the owner's choice in that session.
  - **One `git diff` for both hashes:** compare the draft with the last commit that touched `reviews/`. It costs staleness per angle: after an edit, a rerun of one angle makes the others look current. Confirming a reopened cut also counts as a change, so publishing asks once more.
  - **Plain `Status` values and one commit per round:** `pending`, `reviewed` and `skipped by the user`, with the rounds counted from their headings. Skips then stay uncommitted until the round ends.
  - **A flaw:** when a later round is interrupted and resumed, an angle without findings is called outdated, because only files with an open ruling count as part of that round. Fix: count in every file with the same `Spec reviewed` whose `Spec after fixes` differs from it or whose round count is short.
  - **Writing:** no step has a completion criterion, the skill opens with no outcome sentence, Path conventions leaves out `docs/conventions/`, and "Report and hand back" writes `/name` and `$name`, which `skills/writing/references/skill-mechanics.md` rules out.
