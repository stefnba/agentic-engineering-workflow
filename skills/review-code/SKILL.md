---
name: review-code
description: Use when code is to be reviewed against its spec or request before it is marked ready or merged, when another skill asks for a code review, or when the user says "review this branch", "review PR 30" or "review my changes".
---

# Review code

Fresh subagents review a change, one per angle. You check what they found and report it.

## Path conventions

- `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`.
- A path written into a subagent's brief is absolute.

## Guardrails

- **Change no code, commit nothing and post nothing.**
- **When you cannot start a fresh subagent, stop and say so.** A review in this session is no review.

## Process

### 1. Gather the input

**Take a pull request, or else the current branch against the branch it was cut from.** For a pull request, read its base and head with `gh pr view` and check out the head in a worktree.

**Fetch, then use `origin/<base>` as the base, unless the caller gave a commit.**

**When there are uncommitted changes, have each reviewer read them too, with `git status` and `git diff HEAD`,** and say so in the report.

**Take the spec from the issue the change's `Refs: #<number>` line names, with its comments, read through the `track-work` skill.** For a ticket, take the spec and comments of its parent too, and the criteria of that slice. With no issue, the spec is the user's request, word for word.

Done when you have the diff, the spec or request, the comments and, when the spec links one, the prototype branch.

### 2. Start the reviewers

**Spawn one fresh subagent per angle, in parallel, never a fork or copy of this conversation**, on the Code review row of `docs/workflow/models.md`.

| Angle | Its brief also holds |
| --- | --- |
| Spec | The prototype branch, when there is one |
| Correctness | |
| Tests | |
| Simplicity and rules | That it runs the `coding-principles` skill |

**Give each this brief and nothing else:** its angle, the absolute path of `references/reviewer.md` to read first, the worktree's absolute path, the base and head commits, whether to read uncommitted changes, the spec or request, and the issue's comments.

Done when each angle has returned findings or "none". Name any angle that did not run.

### 3. Sort the findings

**Open the evidence of each finding yourself.** Drop one whose evidence does not show what it claims, that names no wrong result, broken spec line, broken rule or unapproved choice, or that a comment on the issue already rejected. Merge duplicates.

**Never drop silently a finding on lost money, or on exposed, lost or corrupted data.** When you cannot confirm it, put it under "For you to decide" with what you checked.

Done when each finding is in one group.

### 4. Report

**Report in this shape**, to the calling skill or the user:

```markdown
Angles run: spec, correctness, tests, simplicity and rules

## Clear problems

1. <angle> `path:line`: <input or state> gives <wrong result, or the spec line or rule broken>. Change: <proposal>.

## For you to decide

1. <angle> `path:line`: <the finding, or the choice the code made and what it rests on>, the main alternative, and what each leads to.

Dropped: <count>
```

A **clear problem** has a named input or state with a wrong result, breaks a spec line or a repository rule, or is a criterion that no test or named check would catch when it breaks. Everything else that survived is **for you to decide**. So is every choice nobody approved that changes behaviour, even when a rule covers it. Write "None." under an empty heading.

Done when the caller or the user has the report.
