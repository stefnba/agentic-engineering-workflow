# Tracker

How the workflow skills create, find, claim and close work items. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Work items are GitHub issues in `stefnba/agentic-engineering-workflow`.

## Commands

| Action | Command |
| --- | --- |
| Create a large or small work item | `gh issue create --title "<title>" --body "<body>" --type "<type>" --label "<labels>"` |
| Create a slice of a large work item | `gh issue create --title "<title>" --body "<body>" --type Task --label "<labels>" --parent <work item number>` |
| List open work items | `gh issue list --state open` |
| List the open work items of one area | `gh issue list --state open --label area:<name>` |
| Read a work item | `gh issue view <number> --comments` |
| Claim a work item | `gh issue edit <number> --add-assignee @me` |
| Find the open pull request of a work item | `gh pr list --state open --json number,headRefName`, then the one whose branch has the work item's number, as named in `docs/workflow/git.md` |
| Close a slice after its pull request merges into the work branch | `gh issue close <number>` |
| Close a large or small work item | `gh issue close <number>`, after its pull request merges into the target branch |

## Classification

Each label below has the meaning after its dash; that meaning is also its description on GitHub.

**The labels other than the type are not created on GitHub yet.** Create a work item or a slice with its type only, leaving out `--label`, until a rerun of `setup-workflow` creates them.

- Type: `Feature` — A large work item, split into slices. `Task` — One slice, or one small work item. `Bug` — Behavior that is wrong.
- `P0` — Drop other work and do this first
- `P1` — Next up after P0
- `P2` — Planned, after P1
- `P3` — When time allows
- `area:workflow` — Work anywhere in the repository
- `needs-decision` — Waits on a decision
- `blocked` — Waits on other work or an outside party

**Give every work item one type, one priority and the area label of every area it touches.** This repository has one area, so that is `area:workflow`. Add a flag label only while the flag holds.

## Status

Status is read from the tracker and never written anywhere else. **Take the first row that matches.**

| State | How to tell |
| --- | --- |
| Done | Closed |
| In review | Open, has an open pull request |
| Claimed | Open, has an assignee |
| Backlog | Open, no assignee |
