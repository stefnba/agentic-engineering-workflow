---
status: Accepted
date: 2026-11-28
---

# D-0002: Feature branches for large work

## Context

Agent work needs a branch model that lets the owner drop a feature that goes the wrong way. The owner settled the model in the design sessions of 2026-11-25 and 2026-11-26. On 2026-11-28 the owner confirmed it and added a worktree per ticket.

The owner reported on 2026-11-28 having run a worktree per ticket often, with agents creating and removing the worktrees correctly. On 2026-11-28 an agent ran a harness test for the owner in a throwaway repository, on Claude Code 2.1.247 and Codex CLI 0.159.2. It showed that a session started in a worktree loads the skills committed to the repository in both harnesses, and that skills left uncommitted are missing there.

## Decision

Large work is a feature split into tickets. Each ticket runs on its own branch in its own worktree, and its pull request merges into the feature branch. One final pull request lands the feature on the target branch, `main` or `dev`. Dropping a feature deletes the feature branch, and the target stays untouched.

Small work takes a shortcut: one work item, one branch and one pull request straight to the target, with no spec and no feature branch.

This rules out ticket pull requests into the target and trunk-based work behind feature flags.

## Alternatives

**Trunk-based work behind feature flags.** Small repositories, the ones these skills serve, rarely have feature flags. Source: the owner, 2026-11-28.

**Ticket pull requests straight to the target, with no feature branch.** A feature that changes direction midway has already landed several pull requests, and backing them out is hard and chaotic. Source: the owner, 2026-11-28.

## Consequences

Easier:

- Dropping a feature deletes one branch.
- Tickets run in parallel, each in its own worktree. Source: the owner's design of 2026-11-26.

Harder:

- Each feature carries more overhead and takes longer to ship. Source: the owner, 2026-11-28.
- `Closes #N` works only on the default branch, so a ticket that merges into the feature branch is closed by command or by an Action (D-0001).

No cost of changing this later was named.

## Revisit if

- Users find the flow too cumbersome, and it slows shipping more than it helps.
