# Git and package-manager tests: what we ran ourselves

For an agent changing the ID lookups, the duplicate check, the Setup cell of the monorepo design or the names of slice branches and worktrees: which git and package-manager behaviour was tested here, and what is still unknown.

Sources and method: tests in throwaway repositories, recorded first in the monorepo working plan, since deleted. The `uv` tests ran in a uv workspace of two apps. The tests of 2026-12-05 and later ran on macOS with git 2.52.0. The plan records no git version, date or machine for the tests without a date. Only the sections on the number lookups and the record ID scripts also ran on Linux, with GNU tools and BusyBox. This file holds what the tests showed, not the commands.

**These results might have changed since the tests and need to be re-verified.**

## Tested

**`uv sync` in a workspace**

- `uv sync` run inside `apps/rca` removed the other app's packages from the shared environment.
- On uv 0.10.0, `--directory apps/rca`, `--project apps/rca` and `--package rca`, each run from the root, removed them the same way.
- Only `uv sync --all-packages` kept both apps' packages.
- `pnpm` was not tested.

**Lookup timing**

- On 2,001 commits, the number lookup on the exact path of a file ran in 0.06 seconds.
- The lookup with the glob pathspec plus the file as it stands ran in 0.11 seconds.

**Glob pathspec for an app's `UNDECIDED.md`**

A subagent ran these in throwaway repositories on 2026-12-05.

- The area part of the pattern is required, as in `\*\*Q-rca-[0-9]+:`. An optional `(rca-)?` also matches the root's bare `Q-4`.
- The pathspec `':(glob)**/UNDECIDED.md'` counts the history from before a moved app folder.
- `git log --follow` gave wrong numbers when the move sat only on the target branch. Git refuses it with more than one path or with the glob.
- The glob would also read the example IDs in shipped templates, such as `skills/update-undecided/templates/UNDECIDED.md`, so the root file keeps its exact path.
- Area names with digits or hyphens kept their own series: `app2`, `rca-web`, and `rca` beside `rca-web`.
- `git log --name-only` on the decisions folder gives the decision numbers from file names. The result keeps its leading zeros.

**Merges**

- Two branches adding a question under different subheadings of one `UNDECIDED.md` merged cleanly. A clash of numbers is therefore not a merge conflict.
- With a counter file, two branches raised the counter from 11 to 12, merged cleanly and left two records numbered 0012.

## Tested 2026-12-05 on macOS, git 2.52.0

Throwaway repositories. None of these ran under GNU tools.

**The decision-number lookup in `skills/record-decision/SKILL.md`**

- It printed the highest number when a record was uncommitted.
- It kept a deleted number taken.
- It printed `STOP` when the target branch was missing.
- It gave the same numbers run from the root and from `apps/rca`.
- It did not see a number deleted before the app folder moved, because it read the folder's current path. The lookups section below covers the fix.

**The duplicate check as it was inline in `skills/setup-workflow/templates/workflow/areas.md`**

No commit is recorded for this run. The check now lives in `skills/check-record-ids/scripts/check-record-ids.sh`, which these runs did not cover.

- It found clashing decision numbers and clashing Q-, A- and UC- IDs.
- It worked from a subfolder.
- It worked in a `--single-branch` clone.
- In a shallow clone it printed "cannot compare" and exited 1.

## The number lookups on four toolsets, 2026-12-05

One script of fixture repositories ran the three lookups as `record-decision`, `update-undecided` and `update-project` wrote them inline, one line each, at commit `26ffbc5`. It ran on macOS with git 2.52.0 and BSD tools, on Debian 13 with git 2.47.3 and GNU sed, grep and sort under both mawk and gawk, and on Alpine with BusyBox. All 26 cases passed on each.

**What the cases covered**

- An empty folder or file, a baseline, and a start from a subfolder.
- An ID added only in a merge's conflict resolution, and one added in one merge's resolution and removed in another's.
- An app's decision, question and use case removed before the app folder moved.
- Another app's decisions beside the app's own, and app IDs beside the root's.
- Dated record files such as `2026-08-20-slug.md` in the folder's history, and a slug that starts with a digit.
- A missing target branch and a shallow clone, which print `STOP`.

**What the cases found and changed**

- `git log -p` shows no diff for a merge, and with a path it follows only the parent a merge matches. An ID that only merge resolutions added and removed came back free. `--cc --full-history` fixed both.
- The decision lookup read file names at the folder's current path only, so an app's record deleted before its folder moved freed its number. It now also reads the `# D-<area>-NNNN:` headings in every `decisions/` folder's history.
- A dated file name gave its year as the record number: on this repository, whose history holds version 1's dated records, the lookup printed `2027`. The name read now skips a slug that starts with a digit, and the heading read still counts such a record.
- On this repository's 633 commits on macOS, the decision lookup with `--cc --full-history` took 0.26 seconds for the root folder, and 0.47 seconds for the history read with an app's glob pathspec.

These runs did not cover `skills/check-record-ids/scripts/next-id.sh`, which replaced the inline lookups in `4d8b753`, or the later changes to `check-record-ids.sh`. The next section covers both scripts.

## The record ID scripts on five toolsets, 2026-12-06

One fixture script ran `next-id.sh` and `check-record-ids.sh` as they stand after the review fixes of PR 20 (the commit after `cfbf14f`). Each case used a bare `origin` and a clone, with the target branch `main` and the rows `root` and `rca` (`apps/rca/docs/`). The runs:

- macOS `/bin/sh` and `dash`, with BSD awk, sed and sort.
- Alpine with BusyBox `ash` and applets.
- Debian stable-slim with `dash`, once under mawk 1.3.4 and once under GNU Awk 5.2.1.

All cases passed on each, with output identical across the five, and a second run on macOS gave the same output. On this repository, `check-record-ids.sh` printed nothing and `next-id.sh` gave `D-0020`, `UC-12`, `Q-20` and `A-3`; the check took 0.27 seconds.

**What the cases covered**

- Next ID per kind in a fresh repository, after deletes on the branch, for a record only on the target, from a subfolder, on a branch name with slashes, in a detached HEAD, in a single-branch clone, for an ID held only by a merge resolution, and after the target renamed the app folder.
- STOP or "cannot compare" with the right reason for a shallow clone, no `origin`, an unreachable `origin`, an unpushed work branch, a folder outside a git repository, and a missing target branch line.
- Clashes of D-, UC-, Q- and A- IDs, a decision file whose number and heading differ, and the bold use case form `- **UC-1: a**`.
- `next-id.sh` given `./docs`, an absolute path inside and outside the repository, `nothere/docs` and `.`.
- A docs folder whose path holds a space.

**What the fixes changed, each case failing before them**

- Dated file names such as `2026-08-20-a.md` were read as decision 2026 and clashed with each other.
- An ID the target added and then deleted was missed; the check now reads the target's history since the merge base.
- A clash was missed after the target moved the app folder; the check now matches folders by row name across both `areas.md` files.
- `next-id.sh` gave `D-root-0001` for `./docs` or an absolute path; it now normalises the path, and stops on a folder that is no Docs cell.
- An unpushed work branch was reported as a failed fetch, which the skill mapped to a shallow clone.

**Not covered**

- An app folder that moved twice, or was added and deleted, between the merge base and the target's tip.
- Two rows that share a docs folder, as in the mixed layout: the check keys the folder by the first such row in `areas.md`, so a decision clash prints with that row's name, and a reorder of the rows on the target can hide a clash.

## Where a slice's worktree sits, 2026-12-30

Of the three places tested, only beside the work item's worktree does a slice's worktree survive every command run on the work item's worktree. Two subagents ran the cases in throwaway repositories on macOS with git 2.52.0, the second one with new, changed and staged files. Every branch commits a `.gitignore` with `/.worktrees/`, and the work item's worktree is `.worktrees/123-invoice-export`.

**Branch names**

- `slice/123-invoice-export/124-export-one` exists beside `work/123-invoice-export`.
- Git refuses `work/123-invoice-export/124-export-one` with "cannot lock ref", because `work/123-invoice-export` is already a branch.

**The three places for the slice's worktree**

"Lost" means that the command deleted the slice's worktree with an uncommitted file in it. Each command ran on or in the work item's worktree:

| Case | Beside: `.worktrees/123-124-export-one` | Nested: `.worktrees/` inside the work item's worktree | Inside: directly in the work item's worktree |
| --- | --- | --- | --- |
| `git worktree remove` | Kept | Lost, exit 0, no message | Refused, exit 128 |
| `git clean -fdx` | Kept | Kept | Kept |
| `git clean -ffdx` | Kept | Lost | Lost |
| `git status --porcelain` | Empty | Empty | `?? 124-export-one/` |

- `git worktree lock` on the slice did not save the file in the nested place, from either command that loses it.
- Without the `/.worktrees/` line, Git refuses `git worktree remove` in the nested place too, and `git status` shows `?? .worktrees/`.
- After a loss the slice's branch and commits remain. `git worktree list` shows its worktree as `prunable`, or as `locked` when it was locked.
- **`git clean -ffdx` in the main checkout deletes every worktree under `.worktrees/`**, wherever the slice sits and even when it is locked. `git clean -fdx` skips them.
- With the slice directly inside, `git add -A` in the work item's worktree stages it as an embedded repository.

**Removing the slice branch after a squash merge into the work branch**

| The slice branch was pushed | `git branch -d` |
| --- | --- |
| Not at all, or without `-u` | Refused, "not fully merged"; `-D` works |
| With `-u`, and the remote branch still exists | Deletes it, with a warning |

With an upstream, `-d` compares the branch with that upstream. Once the remote branch is deleted, `-d` refuses again. A successful `-d` therefore does not show that the slice reached the work branch.

**Not covered:** `git worktree remove --force` and a squash merge on GitHub.
