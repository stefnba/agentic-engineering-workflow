# Branches and worktrees

Branches and worktrees the workflow skills create. Written by the `setup-workflow` skill; edit by hand or rerun that skill. Branches for work outside the workflow follow `docs/conventions/git.md`.

## Branches

- Target branch: `v2`, for now. Version 2 lands on `main` or `dev` later; change this line then, or rerun `setup-workflow`.
- Work branch: `work/<number>-<slug>`, cut from the target branch
- Slice branch: `slice/<number>-<slug>`, cut from its work branch
- Branch of a work item with one slice: `work/<number>-<slug>`, cut from the target branch
- Spec draft: `.work/<number>/spec.md`, on the branch `spec/<number>`, cut from the target branch, or from the work item's work branch when that exists, in the worktree `.worktrees/spec-<number>`

`<number>` is the number of the work item. `<slug>` is two to four words of its title in lowercase kebab-case.

## Worktrees

- Worktree path: `.worktrees/<number>-<slug>`, relative to the repository root

**Create and remove worktrees with plain `git worktree` commands.** `.gitignore` holds `/.worktrees/`, so the worktrees stay untracked; its leading slash anchors the pattern to the repository root, not the filesystem root.

**After a worktree is made, run the Setup cell of every area whose checks will run, from the worktree root, once per worktree.** That is each area the work touches and every area in their Used by chain. `docs/workflow/areas.md` holds the cells, and the `coding-principles` skill defines the chain. This repository has one area whose Setup cell is `none`, so there is nothing to run. When rows hold the same command, other than `none`, run it once. Do not run a Setup command from an area's folder.
