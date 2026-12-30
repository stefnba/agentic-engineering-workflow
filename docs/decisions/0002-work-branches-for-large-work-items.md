---
status: Accepted
date: 2026-11-28
---

# D-0002: A work branch for every work item

## Context

Agent work needs a branch model that lets the user drop a work item that goes the wrong way. The owner settled the model in the design sessions of 2026-11-25 and 2026-11-26. On 2026-11-28 the owner confirmed it and added a worktree per slice.

On 2026-12-21 the owner dropped the size class of a work item: a work item has one or more slices, and "small" and "large" name nothing. The owner had this record edited in place on that day, so it names the number of slices where it named a size.

On 2026-12-30 the owner changed two points and had this record edited in place again. Until then only a work item with more than one slice had a work branch, and the record did not say where that branch comes from. Now the branch the spec is drafted on becomes the work branch, for a work item with one slice too.

The owner reported on 2026-11-28 having run a worktree per slice often, with agents creating and removing the worktrees correctly. On 2026-11-28 an agent ran a harness test for the owner in a throwaway repository, on Claude Code 2.1.247 and Codex CLI 0.159.2. It showed that a session started in a worktree loads the skills committed to the repository in both harnesses, and that skills left uncommitted are missing there.

## Decision

Every work item has a work branch: the branch its spec was drafted on during shaping, cut from the target branch, usually `main` or `dev`. Publishing the spec keeps that branch and its worktree.

A work item has one or more slices, and their number decides how the work reaches the target branch:

- **One slice:** it is built directly on the work branch, and one pull request goes from there to the target branch.
- **Several slices:** each slice runs on its own branch in its own worktree, and its pull request merges into the work branch. One final pull request lands the work branch on the target branch.

Dropping a work item deletes its work branch, and the target branch stays untouched.

This rules out slice pull requests into the target branch when a work item has several slices, and trunk-based work behind feature flags.

## Alternatives

**A work branch only for a work item with more than one slice.** This was the rule of this record until 2026-12-30. Under it the spec's branch and worktree were removed at publishing, so a glossary change or a decision that came up during shaping had to be moved to another branch first. Keeping that branch as the work branch leaves them where they were written. Source: the owner, 2026-12-30.

**Trunk-based work behind feature flags.** Small repositories, the ones these skills serve, rarely have feature flags. Source: the owner, 2026-11-28.

**Slice pull requests straight to the target branch, with no work branch.** A work item that changes direction midway has already landed several pull requests, and backing them out is hard and chaotic. Source: the owner, 2026-11-28.

## Consequences

Easier:

- Dropping a work item deletes its work branch, with nothing to back out of the target branch.
- Slices run in parallel, each in its own worktree. Source: the owner's design of 2026-11-26.

Harder:

- Each work item with more than one slice carries more overhead and takes longer to ship. Source: the owner, 2026-11-28.
- `Closes #N` works only on the default branch, so a slice that merges into the work branch is closed by command or by an Action (D-0001).

No cost of the change of 2026-12-30, or of changing this later, was named.

## Revisit if

- Users find the flow too cumbersome, and it slows shipping more than it helps.
