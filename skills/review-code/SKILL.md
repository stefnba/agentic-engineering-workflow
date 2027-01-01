---
name: review-code
description: Use when code is to be reviewed against its spec or request before it is marked ready or merged, when another skill asks for a code review, or when the user says "review this branch", "review PR 30" or "review my changes".
---

# Review code

Fresh subagents review a change, one per angle. A fresh validator then tries to disprove what they found, and you report what holds.

## Path conventions

- `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`.
- A path written into a subagent's brief is absolute.

## Guardrails

- **Change no code, commit nothing and post nothing.**
- **When you cannot start a fresh subagent, stop and say so.** A review in this session is no review.
- **Never drop, soften or re-level a finding yourself.** You may have written the code, so the validator sorts the findings.

## Process

**When the caller asks for a check of fixes, follow only "Check the fixes" below.** Otherwise review in full.

### 1. Gather the input

**Take a pull request, or else the current branch against the branch it was cut from.** For a pull request, read its base and head with `gh pr view` and check out the head in a worktree.

**Fetch, then use `origin/<base>` as the base, unless the caller gave a commit.**

**When there are uncommitted changes, have each reviewer read them too, with `git status` and `git diff HEAD`,** and say so in the report.

**Take the spec from the issue the change's `Refs: #<number>` line names, with its comments, read through the `track-work` skill.** For a ticket, take the spec and comments of its parent too, and the criteria of that slice. With no issue, the spec is the user's request, word for word.

**When the issue has a `## Design` section, read the design it links too, through `track-work`. Its text counts as part of the spec in every brief below.**

Done when you have the diff, the spec or request, the comments and, when the spec links them, the design and the prototype branch.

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

### 3. Validate the findings

**Skip this step when every angle returned "none".**

**Spawn one fresh subagent as the validator, on the Code review row of `docs/workflow/models.md`.** Give it this brief and nothing else: the absolute path of `references/validator.md` to follow, the worktree's absolute path, the base and head commits, whether to read uncommitted changes, the spec or request, the issue's comments, and each reviewer's findings word for word under its angle.

**When it fails, retry it once. When it fails again, stop and say that the findings are not validated.** Such a review is not clean.

**Check that each finding is in its reply, kept, merged or dropped.** Send a gap back through one new validator.

Done when each finding is accounted for.

### 4. Report

**Report to the calling skill or the user:** the line `Angles run: spec, correctness, tests, simplicity and rules`, naming only those that ran, then the validator's reply word for word. When every angle returned "none", write "None." under each of its headings, `Clear problems`, `For you to decide` and `Dropped`.

Done when the caller or the user has the report.

## Check the fixes

**Take from the caller the last reviewed commit and the clear problems that were fixed since, word for word.** Fetch the spec or request and the comments as in "Gather the input".

**Spawn one fresh subagent on the Code review row of `docs/workflow/models.md`.** Give it this brief and nothing else: the absolute paths of `references/fix-check.md` to follow and `references/validator.md`, the worktree's absolute path, the last reviewed commit and the head, the fixed findings, the spec or request, and the issue's comments.

**When it fails, retry it once. When it fails again, stop and say that the fixes are unchecked.** Such a review is not clean.

Done when the caller or the user has its reply word for word.
