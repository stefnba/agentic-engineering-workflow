---
name: review-spec
disable-model-invocation: true
description: Use when the user types the review-spec command to have the spec draft of a work item reviewed by one fresh subagent per angle, for a first review or for a further round on angles the user picks.
---

# Review a spec

## Path conventions

- `references/` and `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/workflow/` paths start at the repository root, `git rev-parse --show-toplevel`.
- The `Spec draft` line of `docs/workflow/git.md` gives the draft's path and its worktree, which is relative to the main checkout, the first entry of `git worktree list`. The review files are `reviews/<angle>.md` in the draft's folder. Run their git commands in that worktree with `git -C`.

## Guardrails

**Stop before anything else when you cannot spawn subagents:** this session has seen the author's reasons. Tell the user they may publish without a review.

**Only the user skips an angle.** Suggest no skip and infer none.

**Never run `write-spec`, `publish-spec` or `interview-me`, and never read their skill files to act on them.** Name the command for the user to type.

**Commit by path, with `git add -f -- <files>` then `git commit -m "<message>" -- <files>`,** as `.work/` may be ignored.

**When `docs/workflow/git.md` has no `Spec draft` line, or `docs/workflow/models.md` is missing, tell the user to run `setup-workflow` and stop.**

## Process

### 1. Open the draft

**Take the work item's number from the user or the current `spec/<number>` branch.** When neither gives it and there are several drafts, ask. When there is no draft, tell the user to type the `write-spec` command and stop.

**Read the draft and every review file.** A `Ruling: pending` line, or a round under `Status: pending`, means a round was interrupted: finish it from the rulings step first. Its start hash is that file's `Spec reviewed`.

**Stop when Open questions holds a blocking line**, such as "Slices not confirmed by the user.", and tell the user to type the `write-spec` command.

**When the draft has uncommitted changes, show the diff, and commit it once the user has reviewed it.**

### 2. Bring the review files up to date

**Create a file from `templates/review.md` for each angle in `references/angles/` that has none**, with `Status: pending` and both hashes `none`. Name it to the user as new when others existed.

### 3. Choose the angles

**List every angle with the question from its file, its status, and, when reviewed, whether the draft changed since.** It changed when `Spec after fixes` differs from `git hash-object` of the draft; `git diff` of the two hashes shows how.

- **First review** (no round or skip yet): ask which the user wants to skip. Every other angle runs.
- **Later:** ask which angles to run now. Any subset is fine.

**Write each skip the user names** as `Status: skipped by the user`, keeping its rounds and hashes. A skip is undone only when the user names that angle: set `pending`, or `reviewed, <n> rounds` when it has rounds.

**Commit the review files.**

### 4. Run the reviewers

**Note `git hash-object` of the draft as this round's start hash, and leave the draft unchanged until every reviewer has reported.**

**Spawn one fresh subagent per chosen angle, in parallel, on the Spec review row of `docs/workflow/models.md`.** Give each only this, with absolute paths:

- `references/reviewer.md` and its angle file, to read
- the draft
- the worktree root, unless its angle file says the draft only

Pass no earlier findings, no rulings and no reasons of yours.

**A reviewer that fails or returns no report has not reviewed.** Retry it once; then leave its file as it is and tell the user.

### 5. Sort and write

**Keep a finding only when it names a concrete state and a wrong result that would happen in real use.** Drop one the builder would hit and fix on the spot, one outside the Intent, and one a `Ruling: rejected` line covers. When two angles report one failure, keep it in the file of the angle whose checks cover it.

**Add a round to each reviewed angle's file, above its older rounds.** Each kept finding is one line ending `Ruling: pending`. A report with no findings reads `No findings.`; a report whose findings were all dropped reads `No findings kept.` Set `Status: pending` while a ruling is open, and `Spec reviewed` to the start hash.

### 6. Take the rulings and fix

**Show the kept findings numbered, grouped by angle, each with your recommended ruling, and say how many you dropped** so the user can ask for them. Take each answer for the number it names; a bare "yes" to several accepts nothing.

**For each accepted finding, change the draft, then write `Ruling: fixed`.** State the wanted behaviour as a criterion or constraint, so the code review can check it. When a fix adds, changes or removes a criterion, update the Slices section in the same change, so each criterion sits in one slice. For each rejected one, write `Ruling: rejected, <the user's reason>`. When a fix settles a choice that meets the bar of `record-decision`, `update-undecided` or `update-glossary`, run that skill from inside the spec worktree and commit its files apart, touching nothing under `.work/`.

### 7. Record and commit

For each angle of this round, and each other reviewed file whose `Spec after fixes` equals the start hash:

1. Set `Spec after fixes` to `git hash-object -w` of the fixed draft, which stores that version for `git diff`.
2. For an angle of this round, set `Status: reviewed, <n> rounds`, counting its rounds (`1 round` for one).

Leave any other file's value: its reviewer never read an earlier change.

**When a fix added, removed, split or joined slices, or left it unclear which slice a criterion belongs to, then put `- Slices not confirmed by the user. Blocks: yes.` in Open questions, in place of `None.`** Leave the hashes, so confirming an unchanged cut keeps the review current.

**Commit the draft and review files in one commit, and show the user the draft's diff from the start hash.** Follow `docs/conventions/git.md` for the message when it exists.

### 8. Report and hand back

Give each angle's status, what was fixed and which reviewer failed. Then tell the user what they can type:

- **Cut reopened:** the `write-spec` command, which resumes at the slices.
- **Otherwise:** the `publish-spec` command, or `review-spec` again for a further round.

The user types `/name` in Claude Code, `$name` in Codex.
