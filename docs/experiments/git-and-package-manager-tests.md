# Git and package-manager tests: what we ran ourselves

For an agent changing the ID lookups, the duplicate check or the Setup cell of the monorepo design: which git and package-manager behaviour was tested here, and what is still unknown.

Sources and method: tests in throwaway repositories, recorded first in the monorepo working plan, since deleted. The `uv` tests ran in a uv workspace of two apps. The tests of 2026-12-05 ran on macOS with git 2.52.0. The plan records no git version, date or machine for the other tests. Only the last section's tests also ran under GNU tools. This file holds what the tests showed, not the commands.

**These results might have changed since the tests and need to be re-verified.** Only the number lookups of the last section also ran on Linux.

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

**The duplicate check, then inline in `skills/setup-workflow/templates/workflow/areas.md`, now `skills/check-record-ids/scripts/check-record-ids.sh`**

- It found clashing decision numbers and clashing Q-, A- and UC- IDs.
- It worked from a subfolder.
- It worked in a `--single-branch` clone.
- In a shallow clone it printed "cannot compare" and exited 1.

## The number lookups on four toolsets, 2026-12-05

One script of fixture repositories ran the three lookups as `record-decision`, `update-undecided` and `update-project` write them, at commit `26ffbc5`. It ran on macOS with git 2.52.0 and BSD tools, on Debian 13 with git 2.47.3 and GNU sed, grep and sort under both mawk and gawk, and on Alpine with BusyBox. All 26 cases passed on each.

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
