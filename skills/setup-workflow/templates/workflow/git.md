<!-- Fill every slot; delete these comments as you fill. -->

# Branches and worktrees

Branches and worktrees the workflow skills create. Written by the `setup-workflow` skill; edit by hand or rerun that skill. Branches for work outside the workflow follow `docs/conventions/git.md`.

## Branches

- Target branch: `{{TARGET_BRANCH}}`

<!-- The branch finished work lands on. Example: main -->

- Merge method: squash merge, for the pull request of a slice and of a work item with one slice; merge commit, for the pull request of a work item with several slices, which keeps one commit per slice

<!-- When the repository does not allow merge commits, write instead:
- Merge method: squash merge, for every pull request -->

- Work branch: `work/<number>-<slug>`, one for every work item, cut from the target branch. A work item with one slice is built on it.
- Slice branch: `slice/<number>-<slug>`, cut from its work branch
- Spec draft: `.work/spec.md`, with `request.md` and `reviews/` beside it, committed on the work branch in its worktree until the spec is published

`<number>` is the number of the work item. `<slug>` is two to four words of its title in lowercase kebab-case.

## Worktrees

- Worktree path: `.worktrees/<number>-<slug>`, relative to the repository root

**Create and remove worktrees with plain `git worktree` commands.** `.gitignore` holds `/.worktrees/`, so the worktrees stay untracked; its leading slash anchors the pattern to the repository root, not the filesystem root.

**After a worktree is made, run the Setup cell of every area whose checks will run, from the worktree root, once per worktree.** That is each area the work touches and every area in their Used by chain, because separate lockfiles leave the others uninstalled. A fresh worktree has no dependencies. `docs/workflow/areas.md` holds the cells, and the `coding-principles` skill defines the chain. When rows hold the same command, other than `none`, run it once. Do not run a Setup command from an area's folder: in a uv workspace, `uv sync` run inside one app removed the other app's packages.
