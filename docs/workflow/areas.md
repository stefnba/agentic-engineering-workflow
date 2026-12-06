# Areas

Each directory that is built or tested on its own, with its checks. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Layout: single area. The root `docs/` folder holds all project docs, because the repository has one area.

**Take the area from the files the work touches: the innermost row whose path holds them.** Ask the user which area only when the work touches no row's files, or rows with different docs folders.

**Write every path in this file from the repository root.**

**Run every check of the work item's area, and of every area that uses it, before opening a pull request.** Run each from the directory in its Run from cell. A failing check blocks the pull request. The areas that use it are the chain of the Used by cells: when `shared` is used by `client` and `server`, a change to `shared` runs all three sets of checks, and an area that uses `client` runs too.

**When a change adds or removes an import between areas, update the Used by cell in the same pull request, and the Setup cell of the importing area when the import needs the other area installed.** A stale Used by cell skips the checks of an area that now depends on the change, and a stale Setup cell leaves a fresh worktree unable to build the importing area.

**Stop and suggest rerunning `setup-workflow` when a work item changes a file whose nearest manifest sits in a folder that is no row's path and not on the Not areas line below the table.** A manifest folder added without a rerun would fall to the `root` row and run none of its users' checks.

**Read the Docs cell of the row for the folder that holds the area's knowledge docs.** Every row names a folder; the Docs cell is never `none`.

**Run the Setup cell after a worktree is made.** `docs/workflow/git.md` holds the step.

## Record IDs

**Run the `check-record-ids` skill before opening a pull request, and again when the user approves the merge.** Two branches can take the same decision, use case, question or assumption number, and git merges both without a conflict.

## Area rows

| Area | Path | Label | Checks | Run from | Setup | Used by | Docs |
| --- | --- | --- | --- | --- | --- | --- | --- |
| workflow | `.` | `area:workflow` | `uvx rumdl check .` | `.` | none | none | `docs/` |

Not areas: none
