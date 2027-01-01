# Branches and worktrees

Branches and worktrees the workflow skills create. Written by the `setup-workflow` skill; edit by hand or rerun that skill. Branches for work outside the workflow follow `docs/conventions/git.md`.

## Branches

- Target branch: `v2`, for now. Version 2 lands on `main` or `dev` later; change this line then, or rerun `setup-workflow`.
- Merge method: squash merge, for the pull request of a slice and of a work item with one slice; merge commit, for the pull request of a work item with several slices, which keeps one commit per slice
- Work branch: `work/<number>-<slug>`, one for every work item, cut from the target branch. A work item with one slice is built on it.
- Slice branch: `slice/<number>-<slug>/<ticket>-<slice slug>`, cut from its work branch, such as `slice/123-invoice-export/124-export-one-invoice`
- Spec draft: `.work/spec.md`, with `request.md`, `reviews/` and, when the work has a design, `design.md` beside it, committed on the work branch in its worktree until the spec is published
- Prototype branch: `prototype/<slug>`, cut from the target branch and never merged

`<number>` is the number of the work item, and `<slug>` is two to four words of its title in lowercase kebab-case, the same in every branch and path of the work item. For a prototype, `<slug>` names its question in the same form. `<ticket>` is the number of the slice's ticket, and `<slice slug>` is two to four words of the ticket's title in the same form.

## Worktrees

- Worktree path: `.worktrees/<number>-<slug>`, relative to the root of the main checkout
- Slice worktree path: `.worktrees/<number>-<ticket>-<slice slug>`, relative to the root of the main checkout. It sits beside the work item's worktree, never inside it: from a `.worktrees/` folder in there, removing the work item's worktree deletes the slice's uncommitted files without a warning
- Prototype worktree path: `.worktrees/prototype-<slug>`, relative to the root of the main checkout

**Create and remove worktrees with plain `git worktree` commands.** `.gitignore` holds `/.worktrees/`, so the worktrees stay untracked; its leading slash anchors the pattern to the repository root, not the filesystem root.

**After a worktree is made, run the Setup cell of every area whose checks will run, from the worktree root, once per worktree.** That is each area the work touches and every area in their Used by chain. `docs/workflow/areas.md` holds the cells, and the `coding-principles` skill defines the chain. This repository has one area whose Setup cell is `none`, so there is nothing to run. When rows hold the same command, other than `none`, run it once. Do not run a Setup command from an area's folder.
