---
name: publish-spec
disable-model-invocation: true
description: "Use when the user types the publish-spec command with a work item's number, which approves its spec draft and publishes it."
---

# Publish a spec

**The user running this skill is their approval of the spec.** Ask for no approval and post no approval comment.

## Path conventions

- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`.
- The `Spec draft` line of `docs/workflow/git.md` gives the draft's worktree, branch and path. The worktree is relative to the main checkout, the first entry of `git worktree list`, and the draft's path to that worktree. The review files are in `reviews/` beside the draft.

## Guardrails

**Stop at the first step that fails, tell the user, and keep the draft.** It is the only copy. A rerun starts again at "Check the draft".

**Change no line of the spec.** Every fix goes through the user: tell them which command to type, written the way this harness has the user type one, and do not run it yourself.

## Process

### 1. Check the draft

**Take the work item's number from the user or the current `spec/<number>` branch.** When neither gives it, ask.

**Run the `track-work` skill.** It holds each tracker row and the status script that the steps below name.

**Make every check before any write,** reading `docs/workflow/git.md`, the draft, the review files, and the work item with its tickets, closed ones included, by adding the `subIssues` field to the Read row.

| Check | When it fails |
| --- | --- |
| `docs/workflow/git.md` holds every line the steps below use | Tell the user to run `setup-workflow` |
| The work item is not Done, by the status script | Say so |
| The draft exists | Say so. The user types the `write-spec` command for this number |
| No template comment and no unfilled template slot is left in the draft | The same |
| Open questions reads "None." | Name each line. The user types the `write-spec` command |
| When the work item's body already ends with a published `## Review` section, and its title or spec differs from the draft, `change.md` exists beside the draft | Say so. The user types the `write-spec` command for this number |
| No slice whose ticket is closed lists a criterion that the published body does not list under that slice, or under its old name, with the same text | Name each such criterion and its slice. The user types the `write-spec` command |
| `git status --porcelain` prints nothing in the spec worktree | Show the files and ask the user to have them committed |
| `git status --porcelain` prints nothing in the worktree that has the work branch checked out, when one has | The same |

Stop on any failed check.

Done when every check passed.

### 2. Ask about missing reviews

**Ask one question, and only when a line below applies.** List each that does, and ask whether to publish anyway. Stop on a no, and name the `review-spec` command for the user to type.

- There is no `reviews/` folder.
- A review file reads `Status: pending`.
- A review file reads `Status: skipped by the user`.
- A reviewed file's `Spec after fixes` differs from `git hash-object <draft>`: the spec changed after that review.
- A review file's `Status` ends with `fixes unchecked`: no reviewer read the last fixes.

Done when every angle is reviewed and current, or the user said to publish anyway.

### 3. Create the tickets

**Find the work item's existing tickets first, closed ones included, by adding the `subIssues` field to the Read row.**

**When a ticket and a slice both match nothing, ask the user, before creating any ticket, whether the slice is that ticket renamed.** On a yes, write the slice's name into the ticket's title and body with the replace row, so its build notes stay with it. When that ticket is closed, say in the question that on a yes the slice counts as built.

**When the spec has several slices, create the missing tickets, in build order, with the ticket row.** The title is the slice's name, the parent is the work item, and the body is `Slice "<slice name>" of the spec in #<number>`. Copy nothing else, neither the work item's labels nor criterion ids.

**Read each ticket's `blockedBy` field, and set each blocked-by link that Needs names and the ticket lacks, with its row.**

**Name to the user each existing ticket that matches no slice, or every one when the spec has one slice, and leave it as it is.** Name too each blocked-by link that Needs no longer names, for the user to remove.

Done when the spec has one slice, or each slice has one ticket whose `parent` and `blockedBy` fields show its parent and links.

### 4. Write the title and body

**Build the Review section from the review files alone, one line per file, under the date `date +%F` prints.** A reviewed angle gives its number of rounds, then `spec changed since` or `fixes unchecked` when the question above listed that for it; a skipped one `skipped by the user`, a pending one `not reviewed`. With no `reviews/` folder, write the one line `- Not reviewed`. Give no finding and no correction.

```markdown
## Review

Published on 2026-12-25 with `publish-spec`, run by the user as approval.

- Simplicity: 2 rounds
- Slices: 1 round, spec changed since
- Fit: 1 round, fixes unchecked
- Security: skipped by the user
- Risks: not reviewed
```

**When the body on the work item holds a published spec, and its title or spec differs from the draft, post one comment on the work item with the comment row before you write the body,** built in a temporary file outside the repository. It says what changed, from the old title and body against the new; why, from `change.md`; and which review angles were not run on the change, from the Review section. Skip it when a comment on the work item already gives this change.

**Write the title from the draft's title line, and the body from everything below that line plus the Review section, with the replace row.** Build the body in a temporary file outside the repository.

**Read the work item back with the Read row.** Its title and body must equal what you wrote. Correct a mismatch once and read again.

Done when the readback matches, and a republish has its comment.

### 5. Carry the other commits to the work branch

**When the work branch exists, fetch it, and fast-forward the local one when it is behind,** so the carry lands on what was pushed. `<remote>` is what `git config --get branch.<target branch>.remote` prints:

```bash
git fetch <remote> <work branch>
git rev-list --count <work branch>..<remote>/<work branch>
```

When that count is more than 0, run `git merge --ff-only <remote>/<work branch>` in the worktree that has the work branch checked out, or `git branch -f <work branch> <remote>/<work branch>` when none has and `git merge-base --is-ancestor <work branch> <remote>/<work branch>` exits 0. When the branches have diverged, report it and keep the draft's worktree and branch. When there is no remote or the fetch fails, say so and go on.

**List the spec branch's commits that touch anything outside `.work/` and are not carried yet.** `<base>` is the work item's `work/<number>-*` branch when one exists, else the target branch. Leave out any commit the user says they carried by hand:

```bash
git log --cherry-pick --right-only --no-merges --reverse --format=%H <base>...<spec branch> -- :/ ':(top,exclude).work'
```

**When no commit is left, go on at the push when there is a work branch, and skip the rest of this step when there is none.**

**When there is no work branch, make it where the spec branch began**, named by the Work branch line of `git.md`, so that a newer change on the target cannot stop the carry:

```bash
git branch <work branch> "$(git merge-base <target branch> <spec branch>)"
```

**Cherry-pick the commits**, in the worktree that has the work branch checked out, or in the spec worktree after `git switch <work branch>`:

```bash
git cherry-pick <commits, in the listed order>
```

**On a conflict, run `git cherry-pick --abort`, report it, and keep the draft's worktree and branch.**

**If you switched the spec worktree, run `git switch <spec branch>` in it afterwards, after an abort too.** `write-spec` and a rerun look for the draft there.

**Push the work branch**, so the records the published issue cites can be read from the remote. `<remote>` is what `git config --get branch.<target branch>.remote` prints:

```bash
git push -u <remote> <work branch>
```

**When that prints no remote or the push fails, go on, and say in the report that the work branch is local only.** This is the one failure that does not stop the skill: the spec is published by now.

Done when no commit is left to carry, and the work branch is pushed or noted as local only.

### 6. Remove the draft

**Run these in the main checkout.** `-D` is needed because the spec branch is never merged.

```bash
git worktree remove <worktree>
git branch -D <spec branch>
```

Done when neither is listed.

### 7. Report

**Report in this shape.** The next command is the user's to type: do not run it.

```markdown
- #12 "Export a month's invoices as CSV" holds the published spec
- Tickets: #13 Export a month as CSV; #14 Limit the export to one customer, blocked by #13
- Carried to `work/12-invoice-export`: 1 commit, pushed
- Draft removed

Next, in a new session, for you to type: `implement 13`
```

End the Carried line with "local only, not pushed" when the push did not happen. When nothing was carried, leave the line out, unless the work branch is local only. Name `implement` only when that skill is installed; otherwise say no next command exists yet.

Done when the user has the report.
