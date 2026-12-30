---
status: Accepted
date: 2026-11-28
---

# D-0001: GitHub issues for work tracking

## Context

The workflow needs one place for the backlog and the work items, read and changed by agents and by people. The first draft of 2026-11-25 kept work state in local files under `work/`. The GitHub draft of the same day kept it in GitHub issues. The owner chose between them in the design session of 2026-11-26, before any trial of either.

This record first kept the commands in `docs/workflow/tracker.md`. The owner moved them to a reference skill on 2026-12-30, because they are procedure under D-0004, and allowed this edit to a committed record.

## Decision

GitHub issues hold the backlog and the work items. Skills reach them only through one reference skill, which holds the commands and reads the repository's name, types and labels from `docs/workflow/tracker.md`. The repository has no `work/` folder, `BACKLOG.md` or `INBOX.md`.

## Alternatives

**Local files in `work/`.** Agents read them with no network, login or API. A spec in a file is versioned with the code and shows in the same pull request. A folder suits a spec plus its slices, and there is less to learn. It lost on these points, all from the comparison of both drafts written for the design session of 2026-11-26:

- The version 1 backlog was one Markdown file that grew fast and could not be labelled.
- Nothing closes by itself, so deleting finished work must be enforced.
- Nothing assigns or notifies.
- Shared files such as a backlog or an inbox conflict on merge.
- A bundle on one developer's branch is invisible to everyone else. Making it visible needs a claim commit on `main` and a draft pull request.
- A subagent survey of 2026-11-25 found multi-developer visibility the weakest area in every reference repository that keeps work in files.

The first draft itself planned to move to GitHub past about four developers, or once people who do not code follow the work.

## Consequences

Easier:

- Labels, filtering, closing and assignment are built in.
- Discussion and notifications come with the issue.
- Nothing is synced between branches, and nothing goes stale in the repository. GitHub moves each issue's native status on assignment, a linked pull request, or close, per GitHub's documentation as researched on 2026-11-27.

Harder:

- The skills need a working `gh` login. A sandboxed run without network or login cannot claim, list or close work items.
- The work state sits outside the repository, so it is not versioned with the code.
- A long spec in an issue body gets messy, and its edits cannot be diffed with the code. Where the spec lives was still open on 2026-11-28.
- `Closes #N` works only on the default branch, so a slice that merges into its work branch is closed by command or by an Action. Source: GitHub's documentation.
- Side findings need a GitHub home instead of `INBOX.md`. Open questions and working assumptions stay in the repository, in the list the `update-undecided` skill writes, instead of `OPEN_QUESTIONS.md`. Source: the owner, 2026-11-28.

Changing this later: only the reference skill names the tracker, so the other skills stay as they are. Local-file support would add the `work/` folder, the `capture`, `triage` and `status` skills, the claim commit, and ID checks in CI. The first draft of 2026-11-25 holds that design. Existing issues would have to be moved into files.

## Revisit if

- Agents must claim, list or close work items in runs that have no network or `gh` login.
- Specs outgrow issue bodies, and where the spec lives settles on a file on the work branch.
- Work items must be versioned with the code they describe.

The design to start from when this reopens is `docs/local-files-option.md` at commit `613502f`: `git show 613502f:docs/local-files-option.md`.
