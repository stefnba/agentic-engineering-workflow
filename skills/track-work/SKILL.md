---
name: track-work
description: Use before creating, listing, reading, claiming, unassigning, changing, commenting on or closing a work item or a ticket, and before linking one ticket as blocked by another, in a repository with `docs/workflow/tracker.md`. Also use when choosing the type, priority or labels of a work item, when the user asks "where does this work item stand", "what is the status of all work items", "what is in the backlog", "who is working on this" or "sync the status to GitHub", and when another skill asks for a tracker command or a work item's status.
---

# Track work

Work items and tickets are GitHub issues. Reach them only with the commands and the scripts below.

## Path conventions

- `scripts/` and `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/workflow/` paths start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Repository facts

**Read `docs/workflow/tracker.md` before the first command.** It names the repository, and the types, priorities and labels with their meanings. When the file is missing or lacks one of these, tell the user to run `setup-workflow` and stop.

**Add `--repo <owner>/<repo>` to every `gh issue` command, with the repository that file names.** A `gh api` command names it in its path.

## Commands

| Action | Command |
| --- | --- |
| Create a work item | Read `references/create.md` and follow it; it holds the check for an existing one and the command |
| Set or change the priority of a work item | `sh <absolute path of scripts/set-priority.sh> <number> <priority>` |
| Create the ticket of a slice | `gh issue create --title "<title>" --body "<body>" --type Task --parent <work item number>` |
| Find the design of a work item, the artifact whose name starts with `Design -` | `gh issue artifact list <number> --json number,name,url` |
| Create the design of a work item, when the row above finds none | `gh issue artifact create <number> --name "Design - <title>" --body-file <file>` |
| Read a design | `gh issue artifact view <number> <artifact number> --json body --jq .body`, or with the artifact's URL in place of both numbers |
| Replace the text of a design, which keeps the earlier versions | `gh issue artifact edit <number> <artifact number> --name "Design - <title>" --body-file <file>` |
| List open work items | `gh issue list --state open --limit 1000` |
| List open work items with priorities, labels and bodies | The command below this table |
| List the open work items of one area | `gh issue list --state open --label area:<name> --limit 1000` |
| Read a work item | `gh issue view <number> --json title,body,state,assignees,comments` |
| Claim a work item | `gh issue edit <number> --add-assignee @me` |
| Unassign a work item | `gh issue edit <number> --remove-assignee @me` |
| Replace the title and body of a work item or a ticket | `gh issue edit <number> --title "<title>" --body-file <file>` |
| Add or remove labels, such as a flag | `gh issue edit <number> --add-label "<labels>" --remove-label "<labels>"`, with only the option that applies |
| Comment on a work item | `gh issue comment <number> --body-file <file>` |
| Mark a ticket as blocked by another | `gh issue edit <number> --add-blocked-by <number of the other ticket>` |
| Close a ticket after its slice's pull request merges into the work branch | `gh issue close <number>` |
| Close a work item | `gh issue close <number>`, after its pull request merges into the target branch |
| Close a work item the user no longer wants | `gh issue close <number> --reason "not planned"` |
| Close a work item that another issue covers | `gh issue close <number> --duplicate-of <number of the other issue>` |

```bash
gh api --paginate "repos/<owner>/<repo>/issues?state=open&per_page=100" --jq '.[] | select(.pull_request | not)
  | {number, title, labels: [.labels[].name], body,
     priority: ([.issue_field_values[]? | select(.issue_field_name == "Priority") | .single_select_option.name][0])}'
```

**In the name of a design, keep only the title's letters, digits, spaces and the characters `.`, `-` and `_`, and end it with a letter or digit.** GitHub refuses any other name, such as one with a colon.

**When `docs/workflow/tracker.md` lists the types as `type:` labels, pass the type as a label.** For a work item, drop `--type` and put the type label first in `--label`. For a ticket, replace `--type Task` with `--label "type:task"`.

**Create a work item only where a skill's step says to, and only one the user asked for or said yes to by itself.** Outside such a step, suggest none. When the user wants to keep an idea for later, name the `add-backlog` command for them to type.

## Classification

**Give every work item one type and the area label of every area it touches.** Add a flag label, such as `blocked`, only while the flag holds.

**When `docs/workflow/tracker.md` says the labels are not created on GitHub yet, leave out `--label`.**

**Set a priority only when the user gave one or asked you to choose, after creating the work item.** Otherwise leave it unset.

## Drop a work item

**Drop a work item only when the user names it.** Show what would be lost first: its open pull requests, branches, worktrees and uncommitted changes, and the same for the prototype its spec names. Go on only after the user's yes.

1. Close its open pull requests with `gh pr close <number>`.
2. Remove its slice and work worktrees and branches, by the names in `docs/workflow/git.md`, and the prototype its spec names, local and on the remote. The user's yes covers `git worktree remove --force` and `git branch -D`, for what you showed them and nothing else.
3. Close its open tickets and then the work item with the row that fits. Use no label for it and delete no issue.

Done when the status script prints Done for the work item and each ticket.

## Status

**Take every status from `scripts/status.sh`, run with `sh` by its absolute path, from any folder of the repository.** It works the status out from the issue, its branches and its pull requests.

- **Every open work item and ticket:** `sh <absolute path of scripts/status.sh>`
- **One of them, open or closed:** `sh <absolute path of scripts/status.sh> <number>`

It prints one line each, with the status, the assignees, the open pull request on its work branch or slice branch, the parent, the open issues that block it and the title. A line with a parent is a ticket. When it prints a `STOP:` line, tell the user its reason and give no status.

The states, from first to last: Backlog, Shaping, Ready to build, Building, Ready to review, Merged, not closed, Done.

**When a line says `Merged, not closed`, tell the user that only the close and the cleanup are left, and build nothing for it.**

**When the user asks where all the work stands, show every open work item in one table, the state nearest to Done first, with each ticket under its parent.**

**For a work item with several slices, add how many are merged, such as "2 of 3 slices merged".** Read its tickets, closed ones included, with `gh issue view <number> --json subIssues`: a closed ticket is a merged slice.

### GitHub's own status

The user filters and groups issues on github.com by the status GitHub shows there. `scripts/sync-status.sh` sets it from the status above and holds the mapping between the two.

**Run `sh <absolute path of scripts/sync-status.sh> <number>` after each step that changes a status:** a claim, an unassign, a published spec, a ticket created after that, and a pull request that is opened, marked ready or put back to draft. Closing an issue needs no run, because GitHub then sets the status itself.

**Run it without a number, for every open issue, when the user asks to sync, and before you answer where all the work stands.** That corrects what the user changed by hand.

**When it prints a `STOP:` or `FAILED:` line, tell the user and go on with the work.** No skill reads GitHub's own status.
