# Git and package-manager tests: what we ran ourselves

For an agent changing the ID lookups, the duplicate check or the Setup cell of the monorepo design: which git and package-manager behaviour was tested here, and what is still unknown.

Sources and method: tests in throwaway repositories, recorded first in `docs/monorepo-plan.md`. The `uv` tests ran in a uv workspace of two apps. The tests of 2026-12-05 ran on macOS with git 2.52.0. The plan records no git version, date or machine for the other tests. None of them ran under GNU tools. This file holds what the tests showed, not the commands.

**These results might have changed since the tests and need to be re-verified.** None of them ran on Linux, so the number lookup under GNU tools is untested.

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
- It does not see a number deleted before the app folder moved, because it reads the folder's current path.

**The duplicate check in `skills/setup-workflow/templates/workflow/areas.md`**

- It found clashing decision numbers and clashing Q-, A- and UC- IDs.
- It worked from a subfolder.
- It worked in a `--single-branch` clone.
- In a shallow clone it printed "cannot compare" and exited 1.
