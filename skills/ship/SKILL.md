---
name: ship
disable-model-invocation: true
description: "Use when the user types the ship command with a pull request, work item or ticket number, which approves the merge of that pull request."
---

# Ship

**The user running this skill approves the merge of one pull request.** Ask for no second approval, and merge no other one.

## Path conventions

- `docs/` paths start at `git rev-parse --show-toplevel`.
- Worktree paths in `docs/workflow/git.md` are relative to the main checkout, the first entry of `git worktree list`.

## Guardrails

- **Change no code and solve no conflict.** When the merge needs either, stop: it goes back through `implement`, then to the user.
- **Remove no worktree that holds uncommitted files, and use no `--force` on one.** Keep it and say so.
- **Stop when a command fails, and say what is done and what is left.**

## Process

### 1. Find the pull request

**Run the `track-work` skill.** For a work item or ticket number, take the pull request from the status script. When it names several, or a work item's tickets have their own, ask which.

**When the status is Merged, not closed, or the pull request is already merged, go to "Close the issue" and do only what is left.**

**Read it with `gh pr view <number> --json number,title,body,isDraft,state,baseRefName,headRefName,headRefOid`.** When it is a draft, stop.

**Find the worktree of its head branch in `git worktree list`, and add one when there is none.** Run `git fetch origin`. Stop when `git status --porcelain` prints anything there, or `git rev-list --count origin/<head>..<head>` is not 0. Then run `git merge --ff-only origin/<head>`.

Done when the ready pull request's head is checked out clean.

### 2. Bring it up to date

**Count what the base has that the branch lacks:** `git rev-list --count <head>..origin/<base>`. At 0, go on.

**Otherwise run `git merge -m "<message>" origin/<base>`**, with a message by `docs/conventions/git.md`, when it exists, that ends with the pull request's `Refs:` line. On a conflict, run `git merge --abort` and stop.

**Run the checks of the Used by chain as the `coding-principles` skill says**, after the worktree's Setup cells. When one fails, run `git reset --keep ORIG_HEAD` and stop. When all pass, `git push origin <head>`.

Done when the branch lacks nothing of the base and is pushed.

### 3. Check before the merge

**Run `check-record-ids`**, with the work branch as argument only when the pull request goes into the work branch. When it renumbers a record, commit, run the checks and push.

**Wait for CI with `gh pr checks <number> --watch`.** "no checks reported" counts as passed only when no CI workflow runs on pull requests into this base; otherwise wait and run it again. When a check fails, stop.

Done when IDs are free, CI passed or there is none, and you noted the tested commit, `git rev-parse HEAD`.

### 4. Merge

**Take the method for this pull request from `docs/workflow/git.md`:** `--squash` for a squash merge, `--merge` for a merge commit.

```bash
gh pr merge <number> <method> --match-head-commit <tested commit> --subject "<subject> (#<number>)" --body "<body>"
```

**Write the message by `docs/conventions/git.md`, when it exists,** ending the body with `Refs: #<issue number>`. Leave out `--delete-branch`, because a worktree holds the branch.

Done when `gh pr view <number> --json state` shows `MERGED`.

### 5. Close the issue

**Close the slice's ticket after a slice, or the work item after its own or final pull request, with `track-work`.**

Done when the status script prints Done for it.

### 6. Clean up

Take `<merged head>` from the pull request's `headRefOid`. Run these from the main checkout, each only while its target exists:

```bash
git worktree remove <worktree of the head branch>
git rev-parse <head>    # must print <merged head>
git branch -D <head>
git push --force-with-lease=<head>:<merged head> origin :<head>
```

`-D` is needed because git does not see a squash merge, so the printed commit is the check. When the branch prints another commit, or the push is rejected, it holds work that was not merged: keep it and say so.

**After a slice, update the work branch:** `git fetch origin`, then `git merge --ff-only origin/<work branch>` in its worktree.

Done when both are gone here and on `origin`, or the user knows what was kept and why.

### 7. Finish the work item

**After a slice of several, look for the final pull request, from the work branch into the target branch.** When there is none, open it with `gh pr create --draft --base <target branch> --head <work branch> --title "<title>" --body "<body>"`: its title by `docs/conventions/git.md`, its body listing the merged slice pull requests and ending with `Refs: #<work item number>`. When it exists, add this slice's pull request to that list.

**When every ticket is closed, run `check-record-ids` in the work branch's worktree, then `gh pr ready <final number>`.**

**After a slice of several, then run the status sync of `track-work` on the work item.**

**After the work item's own or final merge, delete the prototype its spec links:** its worktree, local branch and branch on `origin`. It was never merged, so this needs no merge check.

Done when the final pull request matches its tickets, or no prototype of the work item is left.

### 8. Report

**Say what merged, closed, was removed and was kept.** Name the next command: `implement <work item number>` while a slice is left, or `ship <final number>` once that is ready.

Done when the user has it.
