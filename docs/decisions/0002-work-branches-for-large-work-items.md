---
status: Accepted
date: 2026-11-28
---

# D-0002: Work branches for work items with more than one slice

## Context

Agent work needs a branch model that lets the user drop a work item that goes the wrong way. The owner settled the model in the design sessions of 2026-11-25 and 2026-11-26. On 2026-11-28 the owner confirmed it and added a worktree per slice.

On 2026-12-21 the owner dropped the size class of a work item: a work item has one or more slices, and "small" and "large" name nothing. The owner had this record edited in place on that day, so it names the number of slices where it named a size. The branch model is unchanged.

The owner reported on 2026-11-28 having run a worktree per slice often, with agents creating and removing the worktrees correctly. On 2026-11-28 an agent ran a harness test for the owner in a throwaway repository, on Claude Code 2.1.247 and Codex CLI 0.159.2. It showed that a session started in a worktree loads the skills committed to the repository in both harnesses, and that skills left uncommitted are missing there.

## Decision

A work item has one or more slices. When it has more than one, each slice runs on its own branch in its own worktree, and its pull request merges into the work item's work branch. One final pull request lands the work item on the target branch, usually `main` or `dev`. Dropping a work item deletes its work branch, and the target stays untouched.

A work item with one slice has no work branch and no final pull request: one branch and one pull request straight to the target.

This rules out slice pull requests into the target and trunk-based work behind feature flags.

## Alternatives

**Trunk-based work behind feature flags.** Small repositories, the ones these skills serve, rarely have feature flags. Source: the owner, 2026-11-28.

**Slice pull requests straight to the target, with no work branch.** A work item that changes direction midway has already landed several pull requests, and backing them out is hard and chaotic. Source: the owner, 2026-11-28.

## Consequences

Easier:

- Dropping a work item deletes one branch.
- Slices run in parallel, each in its own worktree. Source: the owner's design of 2026-11-26.

Harder:

- Each work item with more than one slice carries more overhead and takes longer to ship. Source: the owner, 2026-11-28.
- `Closes #N` works only on the default branch, so a slice that merges into the work branch is closed by command or by an Action (D-0001).

No cost of changing this later was named.

## Revisit if

- Users find the flow too cumbersome, and it slows shipping more than it helps.
