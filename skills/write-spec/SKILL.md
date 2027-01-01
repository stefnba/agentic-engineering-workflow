---
name: write-spec
disable-model-invocation: true
description: "Use when the user types the write-spec command with a work item's number or an idea: to write its spec and cut it into slices, or to resume or drop a spec draft."
---

# Write a spec

A work item the user chose gets a spec draft: what to build, why, and the slices the user confirmed. Nothing gets built here.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, and at the spec worktree's root once that worktree exists.
- `docs/workflow/git.md` gives the draft's path in its `Spec draft` line, its branch in the `Work branch` line and its worktree in the `Worktree path` line. The worktree is relative to the main checkout, the first entry of `git worktree list`, and the draft's path to that worktree, also when the session runs elsewhere. Find a branch or worktree that exists by the work item's number, because its slug may come from an older title.

## Guardrails

**Write no file path and no step of how to build in the spec.** The build agent finds the files when the build starts. A structure choice the user settled is the exception: it goes into `design.md`, or into Constraints when the work has no design, and never into both.

**Open no pull request for the spec, and never merge or push the work branch.**

**Ask the user each decision on its own.** Never put several decisions behind one yes. Number the questions in one message and take each answer for the number it names.

**Commit each revision of the draft once the user has reviewed it, without asking.** Reviewed means the user saw the change and replied; commit before the next edit.

**Commit the draft by its path alone, with `git add -f -- <draft>` and `git commit -m "<message>" -- <draft>` in the spec worktree.** Follow `docs/conventions/git.md` for the message when it exists.

**Run `record-decision`, `update-undecided`, `update-glossary` and `check-record-ids` from inside the spec worktree, and commit what they write apart from the draft, in a commit that touches nothing under `.work/`.** Publishing folds the draft's commits away and keeps what these skills wrote.

**To drop the draft on the user's word, follow "Drop a draft" instead of the process.**

## Process

### 1. Open and claim the work item

**When this conversation holds an interview that is not saved yet, first show its summary and ask the user to confirm it for this work item.**

**Take the work item's number from the user.** When they gave neither a number nor an idea, take it from the current work branch, or ask.

**Read `docs/workflow/git.md`.** When it is missing or lacks a line this skill uses, tell the user to run `setup-workflow` and stop.

**Run the `track-work` skill.** It holds each tracker row and the status script that the steps below name.

**When the user gave an idea and no work item, follow the Create row, tell the user the new number, title and type, and go on with that number.** When an open work item is the same as the idea, create nothing yet: show it and ask whether to go on with that one. Create a new one only when the user says theirs is different.

**Give the new work item this body, which stays until `publish-spec` writes the spec into it.** Leave out a line you have nothing for.

```markdown
<the idea in the user's own words, word for word>

**Why:** <the reason the user gave>

**Context, added by the agent:** <what the words above need to make sense outside this conversation: what "this" stands for, or the question they answer>
```

**Read the work item with the Read row, comments included.**

**Stop when the status script prints Done for it.**

**Stop when its body ends with a `## Review` section saying it was published.** Tell the user to ask for the change in chat: `implement` changes a published spec in the issue. When its draft still exists, name the `publish-spec` command instead, which finishes the publishing.

**When it is Shaping and assigned to someone other than the user, and has no work branch, show the assignee and ask whether to continue.**

**Claim it with the Claim row, run the status sync of `track-work` on it, and post no claim comment.**

Done when the work item is assigned and read.

### 2. Check for overlap

Skip when the work branch exists.

**Compare the work item, by intent, with every other Shaping, Ready to build, Building or Ready to review work item and that item's open pull request, leaving out the tickets of this work item.** List them all with the status script, run without a number. Show the user each one that covers the same ground, and let them decide to continue, merge the two or stop.

**On stop, unassign the work item with the unassign row, run the status sync on it, and end.**

**On merge, ask which work item stays, and offer to close the other one as its duplicate.** On a yes, follow "Drop a work item" of `track-work` for the one that goes. When this work item is the one that goes, end as on stop, whatever the answer.

Done when the user has settled each overlap, or you found none.

### 3. Open or resume the draft

**Take the first case that matches.** `<worktree>`, `<work branch>` and `<draft>` come from the lines named in "Path conventions", `<target>` from the Target branch line, and `<request>` is the file `request.md` beside `<draft>`. Run the commands in the main checkout.

| Case | Do |
| --- | --- |
| `<draft>` or `<request>` exists | Resume it |
| `<worktree>` exists, neither file | `git -C <worktree> switch <work branch>`, then use it |
| The work branch exists | `git worktree prune`, then `git worktree add <worktree> <work branch>` |
| Neither exists | `git worktree add -b <work branch> <worktree> <target>` |

**Before the command of "Neither exists", run `git fetch`, and when `git rev-list --count <target>..<target>@{upstream}` prints more than 0, tell the user that number and ask whether to update `<target>` first or go on.** A draft cut from a stale target rests on old code and old project docs. When the fetch fails or `<target>` has no upstream, say so and go on.

**When `<draft>` or `<request>` exists, never copy a template over it.** Read those that exist, `design.md` and the files in `reviews/` beside them, and `git status` in the worktree. Tell the user what is open, and continue at the first of these that holds something unfinished:

- **"Settle what and why":** no draft yet, an unfilled slot outside Slices, a story without criteria, a blocking question other than the unconfirmed slices, or a design the user asks for. With a `design.md`, also one that is not settled, one that is not reviewed unless `request.md` records the user's answer to go on without a review, and an unfilled Slices section, because the criteria are still to be checked against the design.
- **"Slice":** an unfilled Slices section or a criterion in no slice.
- **"Confirm the slices":** unconfirmed slices.

For a complete draft, ask what to change, or hand over.

**When neither file exists, copy `templates/request.md` to `<request>`.** "Settle what and why" creates the draft.

**Fill `<request>` so completely that a new session with only the files can draft the spec, and its reviewers can tell the user's words from yours.** Add the Read row's output with the command itself, never retyped. Show the user the file, then commit it by its path, with `git add -f` and `git commit -m "<message>" --`.

**Add what the user confirms or says later, such as an interview summary with the answers, refused options and facts behind each point, or a no to a proposal, to its section of `<request>`, and commit it by its path.** Leave out an answer that the draft shows, unless it changes something in `<request>`: the reviewers take the user's words from there.

**When you have added an interview summary to `<request>` and there is no draft yet, recommend that the user types the `write-spec` command with the number in a new session, and wait.** On "go on", draft here.

**Run the `find-area` skill once for each area label of the work item, read by adding the `labels` field to the Read row, naming that area, and read each area's project docs, all in the spec worktree.** With no area label, run it once without a name. Records that exist only on the work branch are missing from the main checkout.

Done when a new `<request>` is filled and committed, the project docs are read in the spec worktree, and you know which part comes next.

### 4. Settle what and why

**When the idea is big or vague and `<request>` holds no interview summary, offer that the user types the `interview-me` command, and wait.** When they skip it, ask them to write down everything they have in mind, in any order, and wait. Add the answer to `<request>`, word for word. When it is not enough to write the Intent and say what is in and out, ask for what is missing before you draft, and add those answers too.

**Ask the user about each working assumption that bears on the work item, in the `UNDECIDED.md` of each area read and in the root one: keep it as an assumption, decide it, or change it.** Hand a decided or changed one to `update-undecided` with its area.

**When there is no draft, copy `templates/spec.md` to `<draft>`.** Delete a comment once its section is filled.

**Fill the title, Intent, Non-goals, Constraints, Open questions and each story's sentence, without its criteria, from `<request>`, the work item, its comments and the project docs.** Each question you cannot answer yourself is a line of Open questions.

**Then look at the choices the stories need about how the code is structured and named, the shape of an API, or a screen pattern that several screens share. Offer a design when some of them depend on each other and later code will copy or call the result.** Count the choices the user has settled already, and leave out what the code, a convention or a decision record answers. With the offer, show only the Intent and the stories, name the choices, and wait. Make no offer when `design.md` exists or `<request>` holds a no to one. A user who asks for a design has said yes, also after an earlier no.

**On a yes, or when `design.md` exists, go on only once the design is settled and reviewed as it stands now.** Run the `write-design` skill until `design.md` holds no `Status: open` and no unfilled slot, then the `review-design` skill until `reviews/design.md` reads `Status: reviewed` and its `Design after fixes` equals `git hash-object <design.md>`. Going on without a review, or without a new one after a change, is the user's choice: ask, and write the answer into `<request>`.

**After the review of a design, recommend that the user types the `write-spec` command with the number in a new session, and wait.** On "go on", continue here.

**Without a design, tell the user what happens to each open structure choice.** Name the pattern the draft follows where the code, a convention or a decision record answers it, and make each other one a line of Open questions. When the user said no to a design, write the no into `<request>` and ask about none of them: the build settles them.

**When a story needs a criterion that the design cannot deliver, show the user the conflict and let them choose** between another criterion and opening that choice of the design again.

**Now write the criteria, cut the slices as "Slice" says, and show the user the whole draft, Slices included, the first time and the diff after that.**

**End each non-goal and each constraint that neither the user stated nor a cited project doc gives with `(not confirmed by the user)`.** A line without the mark reads as the user's own, so a forgotten mark passes your choice off as theirs.

**Below the draft, list the marked lines as numbered questions, hardest to reverse first, each with what changing it later would cost.** Do the same for each marked line you add later.

**Take the mark off a line only on the user's answer to that line:**

- **Confirmed or changed:** write the line as the user settled it, without the mark.
- **Dropped:** delete the line.
- **"You choose", or no answer:** leave the line and its mark.

**List each blocking question with your recommendation, and tell the user they can answer here or type the `interview-me` command themselves.** Never run `interview-me`. When a question needs building to answer, propose the `prototype` skill and wait.

**Send each question out by one of these exits, and take its line off Open questions:**

- **Answered:** a constraint, a story or a non-goal. Run `record-decision` too when the answer meets its bar, and `update-glossary` when it settles a term.
- **Does not block and is cheap to reverse:** a working assumption through `update-undecided`, or a non-goal.
- **Blocks, is cheap to reverse, and the user answers "you choose":** your choice as a constraint or a story line, ending with `(not confirmed by the user)`.
- **Too big for this work item:** after the user's yes, a new work item through the Create row, compared with every open work item but this one. When one is the same, use its number instead. Write the question and this work item's number in the new one's body, and the new or existing number in a non-goal line of the spec.
- **Hard to reverse:** the user answers it. It never becomes a working assumption.

**When `<request>` holds choices the user settled, or parts of the design, that only later work needs, ask below the draft whether to put them all in the backlog as one work item.** On a yes, follow "Too big for this work item", with their entries from `<request>`, labels included, in place of the question. When that work item exists already, add them as a comment.

Done when Open questions holds no line except, at most, the one about unconfirmed slices, and the user has reviewed and you have committed the last revision.

### 5. Slice

**Run the `slice-rule` skill, list the behaviours with the ids of their criteria, and cut them by that rule.** Write the Slices section in build order.

**Return to "Settle what and why" when a slice cannot be made working on its own, or slicing raises a blocking question.** On the second return, ask the user what to do.

Done when each criterion sits in exactly one slice, and each slice has its cut, needs and flags.

### 6. Confirm the slices

**In the same message as the slices diff, or the slices when there is no diff, ask the user to confirm the cut and the number of slices, as a question of its own.**

**On a yes, remove the line about unconfirmed slices, write "None." when no line is left, and commit.** The line returns, and needs a new yes, only when slices are later added, removed, split or joined, or it is unclear which slice a criterion belongs to.

Done when Open questions reads "None.", no template comment is left, and `git status --porcelain` in the spec worktree prints nothing.

### 7. Hand over

**End with this message, and stop.** The next command is the user's to type: do not run it. Write each command the way this harness has the user type one.

```markdown
The draft of #12 is complete: 2 slices, confirmed, no open question. This draft is not in the tracker, and nothing gets built from it yet.

Next, in a new session, for you to type:

- `review-spec 12` to review the draft
- `publish-spec 12` to publish it, which also approves it
```

Done when the user has that message.

## Drop a draft

**Drop only a draft that is not published.** When the work item's body holds a published spec, its work branch may hold built slices: stop, and use "Drop a work item" of `track-work` when the user no longer wants the work.

**List what would be lost, and ask once:** the draft, `request.md` with the interview, the design, the reviews, uncommitted changes, any tickets already created, which stay open, and the commits outside `.work/`, which `git log --oneline <target>..<work branch> -- :/ ':(top,exclude).work'` prints.

**On a yes, run these in the main checkout, the first one only when the worktree exists:**

```bash
git worktree remove --force <worktree>
git branch -D <work branch>
```

**Then unassign the work item with the unassign row of `track-work`, and run its status sync on it.**

Done when `git worktree list` and `git branch` show neither, and the work item has no assignee.
