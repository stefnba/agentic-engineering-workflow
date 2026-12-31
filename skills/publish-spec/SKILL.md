---
name: publish-spec
disable-model-invocation: true
description: "Use when the user types the publish-spec command with a work item's number, which approves its spec draft and publishes it."
---

# Publish a spec

**The user running this skill is their approval of the spec.** Ask for no approval and post no approval comment.

## Path conventions

- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`.
- `docs/workflow/git.md` gives the draft's path in its `Spec draft` line, its branch in the `Work branch` line and its worktree in the `Worktree path` line. Find the branch by the work item's number, and the worktree as the one that has it checked out. The worktree is relative to the main checkout, the first entry of `git worktree list`, and the draft's path to that worktree. The review files are in `reviews/` beside the draft.

## Guardrails

**Stop at the first step that fails, tell the user, and keep the draft.** It is the only copy. A rerun starts again at "Check the draft".

**Change no line of the spec.** Every fix goes through the user: tell them which command to type, written the way this harness has the user type one, and do not run it yourself.

## Process

### 1. Check the draft

**Take the work item's number from the user or the current work branch.** When neither gives it, ask.

**Run the `track-work` skill.** It holds each tracker row and the status script that the steps below name.

**When the work item's body already ends with a published `## Review` section, do this instead of the checks:**

- **No draft is left:** say that the spec is published already, and stop.
- **The title and the spec equal the draft's:** an earlier run was cut off. Go on at "Fold and push".
- **They differ:** show the user the difference and say that only `implement` changes a published spec. Once they agree to lose the draft, go on at "Fold and push", which removes it.

**Make every check before any write,** reading `docs/workflow/git.md`, the draft, the review files, and the work item with its tickets, closed ones included, by adding the `subIssues` field to the Read row.

| Check | When it fails |
| --- | --- |
| `docs/workflow/git.md` holds every line the steps below use | Tell the user to run `setup-workflow` |
| The work item is not Done, by the status script | Say so |
| The draft exists | Say so. The user types the `write-spec` command for this number |
| No template comment and no unfilled template slot is left in the draft | The same |
| Open questions reads "None." | Name each line. The user types the `write-spec` command |
| `git status --porcelain` prints nothing in the worktree | Show the files and ask the user to have them committed |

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

### 4. Post the rejected findings

**When a review file holds a `rejected` ruling and no comment on the work item starts with `## Rejected review findings`, post one comment with the comment row,** built in a temporary file outside the repository. Code reviewers read it and do not raise these findings again:

```markdown
## Rejected review findings

- <what goes wrong>: rejected, <the user's reason>
```

Done when the work item has that comment, or nothing was rejected.

### 5. Write the title and body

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

**Write the title from the draft's title line, and the body from everything below that line plus the Review section, with the replace row.** Build the body in a temporary file outside the repository.

**Read the work item back with the Read row.** Its title and body must equal what you wrote. Correct a mismatch once and read again.

Done when the readback matches.

### 6. Fold and push

**Fold the draft commits into at most one commit of project docs, push the work branch, then remove `.work/`.** `<target>` is the Target branch line of `git.md`, `<remote>` what `git config --get branch.<target>.remote` prints, or `origin`. `<message>` follows `docs/conventions/git.md` when it exists. Leave `<target>` out of the `merge-base` command when no local branch has that name. Run this as one command, so a failure stops the rest:

```bash
cd <worktree> &&
git fetch <remote> <target> &&
base=$(git merge-base HEAD <target> <remote>/<target>) &&
{ [ -z "$(git log --format=%H "$base"..HEAD -- .work)" ] || git reset --soft "$base"; } &&
git rm -r -q --cached --ignore-unmatch .work &&
{ git diff --cached --quiet || git commit -q -m "<message>"; } &&
git push -u <remote> <work branch> &&
rm -rf .work
```

Run it unchanged after a failure: it picks up where it stopped. Keep the worktree and the branch: the build happens there.

**Then run the status sync of `track-work` on the work item and on each of its open tickets.**

Done when `.work/` is gone, `git status --porcelain` prints nothing, and the remote has the work branch.

### 7. Report

**Report in this shape.** The next command is the user's to type: do not run it.

```markdown
- #12 "Export a month's invoices as CSV" holds the published spec
- Tickets: #13 Export a month as CSV; #14 Limit the export to one customer, blocked by #13
- Work branch `work/12-invoice-export` pushed, with 1 commit of project docs
- Draft removed; the worktree `.worktrees/12-invoice-export` stays for the build

Next, in a new session, for you to type: `implement 13`
```

Leave out "with 1 commit of project docs" when there was none. Name `implement` only when that skill is installed; otherwise say no next command exists yet.

Done when the user has the report.
