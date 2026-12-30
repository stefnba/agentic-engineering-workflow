---
name: write-spec
disable-model-invocation: true
description: "Use when the user types the write-spec command with a work item's number or an idea: to write its spec and cut it into slices, to resume or drop a spec draft, or to change a published spec."
---

# Write a spec

A work item the user chose gets a spec draft: what to build, why, and the slices the user confirmed. Nothing gets built here.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, and at the spec worktree's root once that worktree exists.
- The `Spec draft` line of `docs/workflow/git.md` gives the draft's worktree, branch and path. The worktree is relative to the main checkout, the first entry of `git worktree list`, and the draft's path to that worktree, also when the session runs elsewhere.

## Guardrails

**Write no file path and no step of how to build in the spec.** The build agent finds the files when the build starts.

**Open no pull request for the spec, and never merge or push the spec branch.**

**Ask the user each decision on its own.** Never put several decisions behind one yes. Number the questions in one message and take each answer for the number it names.

**Commit each revision of the draft once the user has reviewed it, without asking.** Reviewed means the user saw the change and replied; commit before the next edit.

**Commit the draft by its path alone, with `git add -f -- <draft>` and `git commit -m "<message>" -- <draft>` in the spec worktree.** Follow `docs/conventions/git.md` for the message when it exists.

**Run `record-decision`, `update-undecided`, `update-glossary` and `check-record-ids` from inside the spec worktree, and commit what they write apart from the draft, in a commit that touches nothing under `.work/`.** Publishing carries those commits to the work branch.

**To drop the draft on the user's word, follow "Drop a draft" instead of the process.**

## Process

### 1. Open and claim the work item

**Take the work item's number from the user or the current `spec/<number>` branch.** When neither gives it, ask.

**Read `docs/workflow/git.md`.** When it is missing or lacks a line this skill uses, tell the user to run `setup-workflow` and stop.

**Run the `track-work` skill.** It holds each tracker row and the status script that the steps below name.

**When the user has only an idea and no work item, offer to create it with the Create row, once the user gives its title, type and priority, classified as `track-work` sets; then go on with the new number.** Its body holds only the user's words until `publish-spec` writes the spec into it.

**Read the work item with the Read row, comments included.**

**Stop when the status script prints Done for it.**

**When it is Shaping, or Ready to build and assigned to someone other than the user, and has no spec branch, show the assignee and ask whether to continue.**

**Claim it with the Claim row, and post no claim comment.**

Done when the work item is assigned and read.

### 2. Check for overlap

Skip when the spec branch exists.

**Compare the work item, by intent, with every other Shaping, Ready to build, Building or Ready to review work item and that item's open pull request, leaving out the tickets of this work item.** List them all with the status script, run without a number. Show the user each one that covers the same ground, and let them decide to continue, merge the two or stop.

**On stop, unassign the work item with the unassign row, unless its body holds a published spec, and end.**

**On merge, ask which work item stays.** When it is the other one, do as on stop.

Done when the user has settled each overlap, or you found none.

### 3. Open or resume the draft

**Take the first case that matches.** `<worktree>`, `<spec branch>` and `<draft>` come from the `Spec draft` line, `<target>` from the Target branch line. `<base>` is the work item's `work/<number>-*` branch when one exists, else `<target>`. Run the commands in the main checkout.

| Case | Do |
| --- | --- |
| `<draft>` exists | Resume it |
| `<worktree>` exists, no draft | `git -C <worktree> cherry-pick --abort` when a cherry-pick is in progress there, then `git -C <worktree> switch <spec branch>`, then use it |
| The spec branch exists | `git worktree prune`, then `git worktree add <worktree> <spec branch>` |
| Neither exists | `git worktree add -b <spec branch> <worktree> <base>` |

**Before the command of "Neither exists", run `git fetch`, and when `git rev-list --count <base>..<base>@{upstream}` prints more than 0, tell the user that number and ask whether to update `<base>` first or go on.** A draft cut from a stale base rests on old code and old project docs. When the fetch fails or `<base>` has no upstream, say so and go on.

**When the draft exists, never copy the template over it.** Read it, the files in `reviews/` beside it and `git status` in the worktree. Tell the user what is open, and continue at the first unfinished part: an unfilled slot outside Slices, or a blocking question other than the unconfirmed slices, goes to "Settle what and why", an unfilled Slices section or a criterion in no slice to "Slice", and unconfirmed slices to "Confirm the slices". For a complete draft, ask what to change, or hand over.

**Run the `find-area` skill once for each area label of the work item, read by adding the `labels` field to the Read row, naming that area, and read each area's project docs, all in the spec worktree.** With no area label, run it once without a name. Records that exist only on the spec branch or the work branch are missing from the main checkout.

**When the work item's body ends with a `## Review` section saying it was published, the user is changing a published spec.** Do these in order before any change to the draft, unless `<draft>`, `change.md` and `request.md` are all committed on the spec branch. Keep each of the three that exists, and ask for the reason only when `change.md` is missing. When the draft equals the published title and spec and the user wants no change, hand over instead, without the sentence that the draft is not in the tracker.

1. Ask the user why the spec must change: it cannot be built, or building it as written is wrong, with the evidence. Go on only once the user confirms the reason. Otherwise say that the published spec stays as it is, offer "Drop a draft" when a draft exists, and stop without naming a next command.
2. Rebuild the draft from the title and the body without the `## Review` section.
3. Write the confirmed reason to `change.md` beside `<draft>`; `<change>` is its path. `publish-spec` posts it with the change.
4. Write `<request>` as below.
5. Before any edit, commit the three unchanged, with `git add -f -- <draft> <change> <request>` and `git commit -m "<message>" -- <draft> <change> <request>`. Show the user every later diff against this commit, so they see what changes from what they approved.

**When there is no draft and the body holds no published spec, copy `templates/spec.md` to `<draft>`, write `<request>` as below, and commit both by path, with `git add -f` and `git commit -m "<message>" --`.** The later steps fill the draft; delete a comment once its section is filled.

**Write `request.md` beside `<draft>`; `<request>` is its path.** It keeps what was asked, word for word, for the purpose reviewer of `review-spec`:

1. For a published spec, write a first line saying that the body is the published spec, not the original request.
2. Run the Read row with its output added straight to `<request>`, never retyped.
3. Ask the user which interview summary they confirmed in this conversation belongs to this work item, or none. Add the one they name below the output, word for word.
4. Show the user `<request>` before the commit.

**When the user confirms an interview summary for this work item after `<request>` was written, add it to the end of `<request>`, word for word, and commit that file by its path.**

Done when the draft exists, a new or rebuilt draft has its `request.md` committed beside it, the project docs are read in the spec worktree, and you know which part comes next.

### 4. Settle what and why

**Ask the user about each working assumption that bears on the work item, in the `UNDECIDED.md` of each area read and in the root one: keep it as an assumption, decide it, or change it.** Hand a decided or changed one to `update-undecided` with its area.

**Fill the title, Intent, Non-goals, Constraints, Stories and Open questions from the work item, its comments, the project docs and any interview summary in `<request>`, and show the user the whole draft the first time and the diff after that.** Each question you cannot answer yourself is a line of Open questions.

**End each non-goal and each constraint that neither the user stated nor a cited project doc gives with `(not confirmed by the user)`.** A line without the mark reads as the user's own, so a forgotten mark passes your choice off as theirs.

**Below the draft, list the marked lines as numbered questions, hardest to reverse first, each with what changing it later would cost.** Do the same for each marked line you add later.

**Take the mark off a line only on the user's answer to that line:**

- **Confirmed or changed:** write the line as the user settled it, without the mark.
- **Dropped:** delete the line.
- **"You choose", or no answer:** leave the line and its mark.

**List each blocking question with your recommendation, and tell the user they can answer here or type the `interview-me` command themselves.** Never run `interview-me`. When a question needs building to answer, propose a prototype and wait: the pick goes into Constraints, or into a decision record when it meets the bar of `record-decision`.

**Send each question out by one of these exits, and take its line off Open questions:**

- **Answered:** a constraint, a story or a non-goal. Run `record-decision` too when the answer meets its bar.
- **Does not block and is cheap to reverse:** a working assumption through `update-undecided`, or a non-goal.
- **Blocks, is cheap to reverse, and the user answers "you choose":** your choice as a constraint or a story line, ending with `(not confirmed by the user)`.
- **Too big for this work item:** a new work item, created with the Create row and classified as `track-work` sets, after the user gave its priority. Name this work item in its body, and the new number in a non-goal line of the spec.
- **Hard to reverse:** the user answers it. It never becomes a working assumption.

Done when Open questions holds no line except, at most, the one about unconfirmed slices, and the user has reviewed and you have committed the last revision.

### 5. Slice

**Run the `slice-rule` skill, list the behaviours with the ids of their criteria, and cut them by that rule.** Write the Slices section in build order.

**When changing a published spec, read the work item's tickets, closed ones included, by adding the `subIssues` field to the Read row, and put each criterion you add to or change in a slice whose ticket is closed into a new slice that reworks it.** Never reopen a closed ticket: slices blocked by it would read as blocked again. The new slice changes the cut, so the cut needs a new yes. When you delete a criterion from such a slice, ask the user whether the built behaviour goes too; on a yes, add a criterion that says it is gone.

**Return to "Settle what and why" when a slice cannot be made working on its own, or slicing raises a blocking question.** On the second return, ask the user what to do.

Done when each criterion sits in exactly one slice, and each slice has its cut, needs and flags.

### 6. Confirm the slices

**In the same message as the slices diff, or the slices on a resume, ask the user to confirm the cut and the number of slices, as a question of its own.**

**On a yes, remove the line about unconfirmed slices, write "None." when no line is left, and commit.** The line returns, and needs a new yes, only when slices are later added, removed, split or joined, or it is unclear which slice a criterion belongs to.

Done when Open questions reads "None.", no template comment is left, and `git status --porcelain` in the spec worktree prints nothing.

### 7. Hand over

**End with this message, and stop.** The next command is the user's to type: do not run it. Write each command the way this harness has the user type one.

```markdown
The draft of #12 is complete: 2 slices, confirmed, no open question. This draft is not in the tracker, and nothing gets built from it yet.

Next, for you to type:

- `review-spec 12` to review the draft
- `publish-spec 12` to publish it, which also approves it
```

Done when the user has that message.

## Drop a draft

**List what would be lost, and ask once:** the draft, its reviews, uncommitted changes, any tickets already created, which stay open, and the commits outside `.work/`, which `git log --oneline <base>..<spec branch> -- :/ ':(top,exclude).work'` prints.

**On a yes, run these in the main checkout, the first one only when the worktree exists:**

```bash
git worktree remove --force <worktree>
git branch -D <spec branch>
```

**Then unassign the work item with the unassign row of `track-work`, unless its body holds a published spec.**

Done when `git worktree list` and `git branch` show neither, and an unpublished work item has no assignee.
