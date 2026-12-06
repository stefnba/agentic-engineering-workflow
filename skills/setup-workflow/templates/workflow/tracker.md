<!-- Fill every slot; delete these comments as you fill. -->

# Tracker

How the workflow skills create, find, claim and close work items. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Work items are GitHub issues in `{{OWNER}}/{{REPO}}`.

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
| Close a large or small work item | `Closes #<number>` in the body of the pull request to the target branch |

<!-- When the target branch in docs/workflow/git.md is not the default branch, replace the last
row's command with `gh issue close <number>`, after its pull request merges into the target branch.
GitHub acts on `Closes #<number>` only in a pull request that merges into the default branch. -->

## Classification

Each label below has the meaning after its dash; that meaning is also its description on GitHub.

- Type: `Feature` — A large work item, split into slices. `Task` — One slice, or one small work item. `Bug` — Behavior that is wrong.

<!-- When the account has no issue types, replace the Type line with these
type labels:
- `type:feature` — A large work item, split into slices
- `type:task` — One slice, or one small work item
- `type:bug` — Behavior that is wrong
  In both create commands, delete the `--type` flag and its value, and put
  the type label first inside the existing `--label`: `--label "<type label>,<labels>"`
  for a large or small work item, `--label "type:task,<labels>"` for a slice. -->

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
**The labels other than the type are not created on GitHub yet.** Create a work item or a slice with its type
alone: the issue type and no `--label`, or only the type label when types are labels, until a rerun of `setup-workflow` creates them. -->

**Give every work item one type, one priority and the area label of every area it touches.** Add a flag label only while the flag holds.

## Status

Status is read from the tracker and never written anywhere else. **Take the first row that matches.**

| State | How to tell |
| --- | --- |
| Done | Closed |
| In review | Open, has an open pull request |
| Claimed | Open, has an assignee |
| Backlog | Open, no assignee |
