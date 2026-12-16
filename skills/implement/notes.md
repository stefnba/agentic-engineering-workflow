# Notes for implement

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

The branch model for a large work item, as the GitHub draft drew it. Where the spec lives is in `skills/shape/notes.md`, the approval flow and the Assumed sub-issue point that was A-2:

```text
main (or dev)
  ▲
  │  final pull request · merge commit · closes the feature issue
  │
feature/123-slug
  ▲
  ├── task/124-slug   pull request · squash   (bottom of a stack, if stacks are used)
  │     ▲
  │     └── task/125-slug                    (stacked on 124)
  │
  └── task/126-slug   pull request · squash   (parallel, merges in any order)
```

- **Assumed.** The work branch has its own worktree too.
- **Assumed.** A worktree is made and removed by two `git worktree` commands written in the skill. The branch naming rule sits in `docs/workflow/git.md`.
- **Assumed.** A slice branch never nests under its work branch, as `feature/123/124` would. Git cannot hold both refs.
- **Open.** Whether dependent slices use stacked pull requests (`gh stack`), with the bottom of the stack on the work branch. Its availability is not verified.
- **Assumed.** The work branch takes in the target before each new slice starts. A work item older than about two weeks is split.
- **Open.** Whether one orchestrator session per work item holds the context and hands each slice to a fresh subagent, as the GitHub draft proposed. The orchestrator would hold spec, plan and dependencies, integrate the work and record progress on GitHub. A subagent would return a pull request or a review.
- **Open.** What `implement` reads. The first draft gave it `docs/` and its bundle. The GitHub draft gave it only its slice, its spec section and its branch.
- **Assumed.** `implement` and `review-code` read the row for the area of their work item.
- **Assumed.** Code is not precedent. An agent follows a pattern only if a decision record or the reviewed walking skeleton backs it.
- **Assumed.** Every agent hand-back lists the choices it made that the spec did not cover, sorted by how hard they are to reverse. The owner marks each one accepted, assumed or rejected.
- **Assumed.** Code built on an assumption is not extended or copied without asking.
- **Open.** Verification: which fast checks every agent runs, and where non-functional requirements live.
