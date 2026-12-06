<!-- Fill every slot; delete these comments as you fill. -->

# Areas

Each directory that is built or tested on its own, with its checks. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

<!-- Layout: the user's pick, as one of `single area`, `one product`, `independent apps` or `mixed`,
then one sentence on what the root `docs/` holds. Example:
Layout: independent apps. The root `docs/` folder holds only what binds more than one app or belongs to no app. -->

Layout: {{LAYOUT}}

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

<!-- One row per area. A repository with one app has one row with path `.`; every repository with more
than one row also has a row with path `.`, named `root` with label `area:root`, which owns every
file outside the other rows, such as `.github/` or a root lockfile. An area inside another gets its own
row; a file belongs to its innermost row. Columns:
- Area: a short name the user confirmed; lowercase letters, digits and hyphens, unique in the repository.
- Checks: the commands the user confirmed in setup's confirm step, or `none`.
- Run from: the directory the checks run from, `.` for the root, or `none` without checks.
- Setup: the install command a fresh worktree needs, written to work from the worktree root, such as
  `uv sync --all-packages` for a uv workspace; `none` when the area has nothing to install.
- Used by: the areas that import this one directly, or `none`.
- Docs: the area's docs folder, never `none`, ending in a slash. In one product every row names `docs/`.
  An area that is not an app names the folder that every area in its Used by cell shares, otherwise `docs/`.
Example rows:
| rca | `apps/rca` | `area:rca` | `uv run pytest` | `apps/rca` | `uv sync --all-packages` | none | `apps/rca/docs/` |
| root | `.` | `area:root` | `none` | `none` | `none` | none | `docs/` | -->

| Area | Path | Label | Checks | Run from | Setup | Used by | Docs |
| --- | --- | --- | --- | --- | --- | --- | --- |
| {{AREA}} | `{{PATH}}` | `area:{{AREA}}` | {{CHECKS}} | `{{RUN_FROM}}` | {{SETUP}} | {{USED_BY}} | `{{DOCS}}` |

<!-- Not areas: the folders with a manifest that the user declined as areas, such as `tests/fixtures/`,
separated by commas; `none` when there are none. -->

Not areas: {{NOT_AREAS}}
