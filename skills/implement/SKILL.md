---
name: implement
description: 'Use when the user asks to implement, build or continue a work item or a ticket, asks to change a published spec or design, or asks for changes to a pull request of a work item, such as "build #12" or "change this in PR 30".'
---

# Implement

Build in this session until one pull request is ready for review.

## Path conventions

- `docs/` paths start at `git rev-parse --show-toplevel`.
- Worktree paths in `docs/workflow/git.md` are relative to the main checkout, the first entry of `git worktree list`.

## Guardrails

- **Merge no pull request.** The user does that with `ship`.
- **Take branch and worktree names from `docs/workflow/git.md`.** When a file or line you need in `docs/workflow/` is missing, tell the user to run `setup-workflow` and stop.

## Process

### 1. Open the work

**For change requests on a pull request, go to "Change requests".** Otherwise run `track-work` and its status script on the number.

| The number is | Build |
| --- | --- |
| A ticket | Its slice. When an open issue blocks it, say so and stop |
| A work item whose published spec has one slice | That slice |
| A work item whose published spec has several slices | The next ticket, in the spec's order, that is Ready to build or Building and not blocked. With none, report where each ticket stands and stop |
| A work item with no published spec | Nothing. Name the `write-spec` command for the user to type and stop, also when they ask to build without a spec |

A published spec ends the issue body with a `## Review` section. When the user only asks to change it or its design, follow "When the spec is wrong or a slice does not fit", then stop. When the status is Done or Merged, not closed, say what is left and stop.

**When there is no issue for the work, stop the same way.** Every work item has a spec before it is built.

**Claim the issue you build** with `track-work`, a ticket as well as a work item, and run its status sync on it. When someone else is assigned, ask the user first.

Done when you know the slice, its issue and its base branch: the work branch for a ticket, otherwise the target branch.

### 2. Set up the branch

**Reuse this slice's branch, worktree and open pull request when they exist**, uncommitted files included.

**Otherwise run `git fetch origin` and add what is missing.** The work branch exists since its spec was published: `git worktree add <worktree> <work branch>`. Cut a slice branch from it, after `git merge --ff-only origin/<work branch>` in the work branch's worktree: `git worktree add --no-track -b <slice branch> <worktree> <work branch>`.

**When no build has run in this worktree yet, run the Setup cells that `docs/workflow/git.md` asks for.** The worktree of the spec draft had none run.

Done when the slice's branch is checked out in its worktree. Work there from now on.

### 3. Read

**Read the issue and its comments, for a ticket the work item's too.** Build the slice's criteria only.

**When the issue has a `## Design` section, read the design it links, through `track-work`, and build as it says,** as far as this slice uses it. On a conflict, the spec wins on behaviour and the design on structure. Try each claim it calls Untested that this slice uses, and name in the pull request each one you could not try.

**Run `find-area`, and read the area's project docs that `AGENTS.md` names.**

**When the spec links a prototype, read it on its branch and write the code anew.** Copy and merge nothing from it.

Done when you can name each required result.

### 4. Build

**Run the `coding-principles` skill and follow it.**

**Work one behaviour at a time:** write a test, see it fail for the missing behaviour, write the code that passes it.

**Commit by `docs/conventions/git.md`, when it exists.**

**With the first commit, push the branch with `git push -u origin <branch>` and run `gh pr create --draft --base <base branch> --title "<title>" --body "<body>"`,** with the title by the same file and `Refs: #<number>` as the body's last line. The number is the ticket's for a slice, otherwise the work item's. Then run the status sync of `track-work` on that number.

Done when every criterion has its behaviour and its test, or the other check the spec names, the checks pass, and all is pushed.

### 5. Review

**Run `review-code` on the pull request for a full review, the first round.** Note the head commit it reviewed.

**While a round reports clear problems, fix them, run the checks, commit and push. Then start the next round: run `review-code` for a check of the fixes,** with the commit the last round reviewed and the clear problems you fixed. Keep the points for the user to decide from every round for the pull request body.

**When the third round still reports a clear problem, stop.** Show what is left, keep the draft and ask the user.

**Once a round reports no clear problem, run `write-architecture` in this branch when the pull request changes how the code fits together.** Run the checks, commit and push. Leave it out when the file already says so, such as after a change request that kept the structure.

**Run `check-record-ids` before marking ready**, with the work branch as argument only when the pull request goes into the work branch.

Done when a round reports no clear problem, `ARCHITECTURE.md` matches the code and the record IDs are free.

### 6. Hand over

**Write the pull request body with `gh pr edit --body-file`.** Leave empty headings out, and write no `Closes` or `Fixes`. In the final pull request of several slices, keep the list of slice pull requests.

```markdown
<what changed>

<each check and its result>

## For you to decide

<findings that are not clear problems>

## Noticed, not fixed

<as coding-principles says>

Refs: #<number>
```

**For a slice of several, comment on its ticket what the next slice needs to know,** when there is something.

**Run `gh pr ready <pull request number>`, then the status sync of `track-work` on the issue.**

Done when the user has the pull request, its open points and the next command to type: `ship <pull request number>`.

## Change requests

**Collect the requests from the chat and the pull request's comments, line comments included.**

**Run `gh pr ready --undo <pull request number>` and the status sync of `track-work` on the issue**, then set up its branch and read as in the steps above.

**When a request changes the spec or the design, change that first**, as the section below says.

**When `ship` sent the pull request back, fetch and merge `origin/<base branch>` into its branch first.**

Then go on from "Build", with a full review as the first round again. The final pull request of several slices is changed on the work branch, and `review-code` gets the commit before your first change as its base.

## When the spec is wrong or a slice does not fit

**Stop building when a criterion cannot be met or would be wrong as written, the design does not work as written, or the slice is too big for one pull request.** Show the evidence and a proposed change. For a new cut, take it from the `slice-rule` skill.

**After the user's yes to the new wording:**

1. Put it into the published text with `track-work`: for the spec, the body of the work item's issue, keeping its `## Design` and `## Review` sections; for the design, its artifact on that issue, where a changed choice also updates "How it fits together".
2. Post a short comment on the work item's issue: what changed and why.
3. When the cut changed, create or rewrite tickets so each slice has one, with the body `Slice "<slice name>" of the spec in #<number>`, the work item's `## Design` section when it has one, and the blocked-by links its Needs names. When the work branch already holds code of the old cut, ask the user how to divide it first. Run the status sync of `track-work` on each new ticket.

**Never reopen a closed ticket.** Put a criterion you add to or change in its slice into a new slice with its own ticket. Name to the user each open ticket that no slice matches any more.

Done when the changed text reads back with the new wording. Then go on.
