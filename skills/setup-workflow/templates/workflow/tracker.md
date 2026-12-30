<!-- Fill every slot; delete these comments as you fill. -->

# Tracker

How the workflow skills create, find, claim and close work items. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Work items are GitHub issues in `{{OWNER}}/{{REPO}}`.

## Commands

| Action | Command |
| --- | --- |
| Create a work item | `gh issue create --title "<title>" --body "<body>" --type "<type>" --label "<labels>"` |
| Create the ticket of a slice | `gh issue create --title "<title>" --body "<body>" --type Task --parent <work item number>` |
| List open work items | `gh issue list --state open --limit 1000` |
| List the open work items of one area | `gh issue list --state open --label area:<name> --limit 1000` |
| Read a work item | `gh issue view <number> --json title,body,state,assignees,comments` |
| Claim a work item | `gh issue edit <number> --add-assignee @me` |
| Unassign a work item | `gh issue edit <number> --remove-assignee @me` |
| Replace the title and body of a work item or a ticket | `gh issue edit <number> --title "<title>" --body-file <file>` |
| Comment on a work item | `gh issue comment <number> --body-file <file>` |
| Mark a ticket as blocked by another | `gh issue edit <number> --add-blocked-by <number of the other ticket>` |
| Find the open pull request of a work item | `gh pr list --state open --limit 1000 --json number,headRefName,isDraft`, then the one whose branch has the work item's number, as named in `docs/workflow/git.md` |
| Close a ticket after its slice's pull request merges into the work branch | `gh issue close <number>` |
| Close a work item | `Closes #<number>` in the body of the pull request to the target branch |

<!-- When the target branch in docs/workflow/git.md is not the default branch, replace the last
row's command with `gh issue close <number>`, after its pull request merges into the target branch.
GitHub acts on `Closes #<number>` only in a pull request that merges into the default branch. -->

## Classification

Each label below has the meaning after its dash; that meaning is also its description on GitHub.

- Type: `Feature` — Adds or changes what the product does. `Bug` — The product does something wrong. `Task` — Any other work, such as a refactor, docs or an upgrade, and the ticket of a slice.

<!-- When the account has no issue types, replace the Type line with these
type labels:
- `type:feature` — Adds or changes what the product does
- `type:task` — Any other work, such as a refactor, docs or an upgrade, and the ticket of a slice
- `type:bug` — The product does something wrong
  In the command for a work item, delete the `--type` flag and its value, and put
  the type label first inside the existing `--label`: `--label "<type label>,<labels>"`.
  In the command for a ticket, replace `--type Task` with `--label "type:task"`. -->

- `P0` — Drop other work and do this first
- `P1` — Next up after P0
- `P2` — Planned, after P1
- `P3` — When time allows
- `area:{{AREA}}` — Work in {{PATH}}

<!-- One line per row of docs/workflow/areas.md. For an area at path `.`, write
"Work anywhere in the repository" in place of "Work in .". Example:
- `area:web` — Work in apps/web
A label that only one area uses, such as a `needs-design` label for a client, gets one more line
under the label lines, with the area's label in the rule's place. Example:
- `needs-design` — Waits on a design; only with `area:web` -->

- `needs-decision` — Waits on a decision
- `blocked` — Waits on other work or an outside party

<!-- Remove a label the user declined. When the user wants the labels created later, keep them,
and put this line under the Classification intro:
**The labels other than the type are not created on GitHub yet.** Create a work item with its type
alone: the issue type and no `--label`, or only the type label when types are labels, until a rerun of `setup-workflow` creates them. -->

**Give every work item one type, one priority and the area label of every area it touches.** Add a flag label only while the flag holds.

## Status

Status is read from the tracker and never written anywhere else. **Take the first row that matches.**

| State | How to tell |
| --- | --- |
| Done | Closed |
| Ready to review | Open, has an open pull request marked ready for review |
| Building | Open, has an open draft pull request |
| Ready to build | Open, the body's `## Review` section says it was published ("Published on … run by the user as approval") |
| Shaping | Open, has an assignee |
| Backlog | Open, no assignee |
