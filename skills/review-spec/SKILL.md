---
name: review-spec
disable-model-invocation: true
description: Use when the user types the review-spec command to have the spec draft of a work item reviewed by one fresh subagent per angle, for a first review or for a further round on angles the user picks.
---

# Review a spec

The spec draft holds every clear fix and every fix the user accepted, and each angle's file records what its reviewer found, how the user ruled, or that the user skipped it.

## Path conventions

- `references/` and `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/workflow/` and `docs/conventions/` paths start at the repository root, `git rev-parse --show-toplevel`.
- `docs/workflow/git.md` gives the draft's path in its `Spec draft` line, and its worktree in the `Worktree path` line, relative to the main checkout, the first entry of `git worktree list`. Find the work branch by the work item's number, and the worktree as the one that has it checked out. The review files are `reviews/<angle>.md` in the draft's folder, where `reviews/design.md` belongs to `review-design` and counts as no angle, and a round's reports `reports/<angle>.md` in a folder next to `reviews/` until the user has ruled. Run their git commands in that worktree with `git -C`.

## Guardrails

**Stop before anything else when you cannot spawn subagents:** this session has seen the author's reasons. Tell the user they may publish without a review.

**Spawn every subagent fresh, never as a fork or copy of this conversation.**

**Never drop, soften or re-level a finding yourself.** You may have written the spec, so a fresh validator sorts and marks the clear fixes, and the user rules on the rest.

**Only the user skips an angle.** Suggest no skip and infer none.

**A round that keeps no finding is a full result.** Never lower the bar to have something to show.

**Never run `write-spec`, `publish-spec` or `interview-me`, and never read their skill files to act on them.** Name the command for the user to type.

**Commit by path, with `git add -f -- <files>` then `git commit -m "<message>" -- <files>`,** as `.work/` may be ignored. Follow `docs/conventions/git.md` for the message when it exists, else the style of the last commits.

**When `docs/workflow/git.md` has no `Spec draft`, `Work branch` or `Worktree path` line, or `docs/workflow/models.md` is missing, tell the user to run `setup-workflow` and stop.**

## Process

### 1. Open the draft

**Take the work item's number from the user or the current work branch.** When neither gives it and there are several drafts, ask. When there is no draft, tell the user to type the `write-spec` command and stop.

**Read the draft, `request.md` beside it and every review file.** When `reports/` is committed and its last commit is newer than the last commit that touched `reviews/`, the sort was interrupted and the round is in no commit: restore the review files to their last commit, then redo "Sort and write" from the committed reports before anything else. Its start hash is `git hash-object` of the draft, which does not change before the rulings. Otherwise, a round under `Status: pending` was interrupted. All files with one belong to it: commit them when they are uncommitted, then finish it from the first step left open, the rulings, the check of the fixes or the record, before anything else. Its start hash is their `Spec reviewed`. A `pending` file without a round has not been reviewed yet.

**Stop when Open questions holds a blocking line**, such as "Slices not confirmed by the user.", and tell the user to type the `write-spec` command.

**When the draft has uncommitted changes and no round is open, show the diff, and commit it once the user has reviewed it.**

Done when the draft is committed and no round is left unfinished.

### 2. Bring the review files up to date

**Create a file from `templates/review.md` for each angle in `references/angles/` that has none**, with `Status: pending` and both hashes `none`. Name it to the user as new when others existed.

Done when every angle has a file.

### 3. Choose the angles

**Ask the user which angles to review, on every run, and wait for the answer.** List each angle with its question, and offer all of them as the default. On a later review, add each angle's status and whether the draft changed since. It changed when `Spec after fixes` differs from `git hash-object` of the draft; `git diff` of the two hashes shows how.

**Take a plain "yes" or "all" as every angle.** When the user already named angles with the command, such as `review-spec 12, only risks and fit` or `review-spec 12, skip risks`, that is the answer: say in one line which angles run, and ask nothing.

**On a first review (no round or skip yet), an angle the user leaves out is a skip.** On a later one it keeps its status, unless the user says to skip it.

**Write each skip** as `Status: skipped by the user`, keeping its rounds and hashes. A skip is undone only when the user names that angle or picks all: set `pending`, or `reviewed, <n> rounds` when it has rounds.

**Commit the review files.**

Done when the angles to run are named and the files committed.

### 4. Run the reviewers

**Note `git hash-object` of the draft as this round's start hash, and leave the draft unchanged until every reviewer has reported.**

**Delete a `reports/` folder left behind when it is uncommitted.** Reviewers cut off before all had reported left it; step 1 resumes from a committed one.

**When this session's model differs from the Spec review row of `docs/workflow/models.md`, name the row's model to the user, offer them to name another for this round's subagents, and wait.**

**Spawn one fresh subagent per chosen angle, all in one message so they run in parallel, on the Spec review row of `docs/workflow/models.md`.** Tell each to follow the first two files, and give it only this, with absolute paths:

- `references/reviewer.md` and its angle file, to read
- the draft
- the worktree root, unless its angle file says the draft only
- `reports/<angle>.md`, to write its report to
- for the fit angle, `design.md` beside the draft, when it exists
- for the slices angle, the `SKILL.md` of the `slice-rule` skill
- for the purpose angle, `request.md` beside the draft, when it exists

Pass no earlier findings, no rulings and no reasons of yours.

**When a reviewer's write is refused, save the report it returns to that file word for word.**

**A reviewer has not reviewed when it fails, or when its report file is missing, lacks the `Read:` line or does not name the draft there, as an absolute or a relative path, or when the slices reviewer says it could not run the slice rule.** Check this with `grep`, and leave the findings to the validator. Retry it once; then delete its report, leave its review file as it is and tell the user.

**Commit `reports/` once every reviewer has reported or failed twice, before the validator runs,** so a validator that fails or is cut off leaves the reports to resume from.

Done when each reviewer has reported or failed twice, and `reports/` is committed.

### 5. Sort and write

**Spawn one fresh subagent as the validator, on the Spec review row of `docs/workflow/models.md`.** Tell it to follow the first file, and give it only this, with absolute paths:

- `references/validator.md` and `templates/review.md`, to read
- the draft and the worktree root
- the `reports/` and `reviews/` folders
- the start hash

**Run it also when every report reads `No findings.`**, as it writes the round. When it fails, retry it once with the review files restored to their last commit; when it fails again, tell the user and stop.

**Check that each report's findings are all in the review files, as kept or dropped, by comparing the counts.** Send a gap back through one new validator. Then commit the review files, so an interrupted round survives.

Done when each reviewed angle's file holds the committed round.

### 6. Take the rulings and fix

**Open your message with the `Understood:` line of `reports/clarity.md`, word for word, as "A fresh reader understood: …", also when no finding was kept.** A reviewer can misread the spec without noticing, and only the user can tell. Leave it out when clarity did not run, and wait for no answer about it. When the user says it is wrong, ask what they meant if they did not say, add a blocker with the next free number to the clarity review file, naming the line that was misread or what the spec leaves out, in place of `No findings.` when that stands there. Fix it like an accepted finding.

**First fix each finding whose Ruling is `clear`, without asking,** as the paragraph on accepted findings below says, and set its Ruling to `fixed without asking`. Show these fixes first in your message, one line each: what was wrong and what the draft says now. When the user wants one undone, restore the old text and set `rejected, <the user's reason>`.

**Then show the findings whose Ruling is `pending`, in the shape of the file, blockers first, with the ruling you recommend and why in place of the Ruling line.** For a finding with options, recommend one, say so when it is not the one the file recommends, and ask for any fact the choice needs that only the user knows. Show them all in one message, and name each ruling that would add, remove, split or join slices, and each that would bring dropped findings back. When the validator dropped any, say how many and that the review files list them. Take each answer for the finding it names, by number or subject; a bare "yes" to several accepts nothing, and "fix all" accepts every one with the option you recommend.

**Make no other change to the draft before the user has ruled on it.**

**When the user questions a finding, open its evidence again.** Withdraw it only for a fact you can name, as `withdrawn, <the fact>`; the user's doubt alone is not one.

**When the user keeps what a finding would remove, set it to `rejected, <the user's reason>`, and have a new validator bring back what the removal would have solved.** Brief it as in step 5, and add the finding's number and the user's words. Show what it brings back, and take those rulings before you change the draft.

**For each accepted finding, change the draft, then set its Ruling to `fixed`, or `fixed, <the option the user chose>`.** State the wanted behaviour as a criterion or constraint, so the code review can check it. Make a fix about structure in `design.md` when there is one, its "How it fits together" included. When a fix adds, changes or removes a criterion, update the Slices section in the same change, so each criterion sits in one slice. For each rejected one, set `rejected, <the user's reason>`. When a fix settles a choice that meets the bar of `record-decision`, `update-undecided` or `update-glossary`, run that skill from inside the spec worktree and, once the user has seen its files, commit them apart, touching nothing under `.work/`. When that skill stops without writing, put the choice in Open questions as a blocking line and tell the user.

Done when no Ruling reads `clear` or `pending`.

### 7. Check the fixes

**Skip this step when no finding was fixed.** Otherwise check the fixes, and only them: you wrote them, and no fresh reader has seen them.

**Store the fixed draft, and `design.md` when a fix changed it, with `git hash-object -w`, and spawn one fresh subagent on the Spec review row of `docs/workflow/models.md`.** Tell it to follow the first file, and give it only this, with absolute paths:

- `references/fix-check.md` and `templates/review.md`, to read
- the draft, the worktree root and the `reviews/` folder
- the command `git -C <worktree> diff <start hash> <hash of the fixed draft>`
- when a fix changed `design.md`, its path and the command `git -C <worktree> diff HEAD -- <design.md>`

**When it reports nothing, tell the user that the fixes hold, and go on.**

**Add each finding it reports, word for word, to the round in the file of the angle whose question it answers,** with the next free number and "(fix check 1)" at the end of its heading. Then take the rulings and fix as in step 6.

**When that changed the draft or `design.md`, check once more, with the diff from the last checked version, and mark its findings "(fix check 2)".** Take the rulings and fix as in step 6, name those last fixes to the user as unchecked, and run no third check.

**When a check fails, retry it once, then tell the user that the fixes are unchecked and go on.**

Done when a check reported nothing, a check's findings led to no fix, or the second check's findings are ruled on.

### 8. Record and commit

For each angle of this round, and each other reviewed file whose `Spec after fixes` equals the start hash:

1. Set `Spec after fixes` to `git hash-object -w` of the fixed draft, which stores that version for `git diff`.
2. For an angle of this round, set `Status: reviewed, <n> rounds`, counting its rounds (`1 round` for one). Add `, fixes unchecked` when you told the user in this round that fixes are unchecked.

When a fix changed `design.md` and `Design after fixes` in `reviews/design.md` was the hash before that fix, set it to the new one.

Leave any other file's value: its reviewer never read an earlier change.

**When a fix added, removed, split or joined slices, or left it unclear which slice a criterion belongs to, then put `- Slices not confirmed by the user. Blocks: yes.` in Open questions, in place of `None.` or below the lines there.** Leave the hashes, so confirming an unchanged cut keeps the review current.

**Delete `reports/`, commit that with the draft, `design.md` and the review files in one commit, and show the user the diff of the draft and the design since the start of the round.**

Done when no angle of this round reads `Status: pending`, and `git status --porcelain` in the worktree prints nothing.

### 9. Report and hand back

Give each angle's status, what was fixed, how the check of the fixes ended and which reviewer failed. When nothing was kept, say the spec is fine as it is by these angles, and suggest no further round. When purpose or simplicity ran and kept nothing, add that models catch little on whether this is the right problem and the right scope, so the user's judgement decides there. Then name the command the user can type next, in a new session, written the way this harness has them type it. When both of the first two cases hold, name both, the slices first:

- **Cut reopened:** the `write-spec` command, which resumes at the slices.
- **Another blocking line added:** the `write-spec` command, which resumes at that question.
- **Otherwise:** the `publish-spec` command, or, when a finding was fixed, `review-spec` again for a further round.

Done when the user has that message.
