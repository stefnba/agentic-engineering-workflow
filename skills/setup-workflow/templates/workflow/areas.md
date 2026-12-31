<!-- Fill every slot; delete these comments as you fill. -->

# Areas

Each directory that is built or tested on its own, with its checks. Every path starts at the repository root. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

<!-- Layout: the user's pick, as one of `single area`, `one product`, `independent apps` or `mixed`,
then one sentence on what the root `docs/` holds. Example:
Layout: independent apps. The root `docs/` folder holds only what binds more than one app or belongs to no app. -->

Layout: {{LAYOUT}}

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
  An area that is not an app names the folder that every area in its Used by cell shares. When no area uses it,
  it names the folder of the one app it serves. Otherwise it names `docs/`.
Example rows:
| rca | `apps/rca` | `area:rca` | `uv run pytest` | `apps/rca` | `uv sync --all-packages` | none | `apps/rca/docs/` |
| root | `.` | `area:root` | `none` | `none` | `none` | none | `docs/` | -->

| Area | Path | Label | Checks | Run from | Setup | Used by | Docs |
| --- | --- | --- | --- | --- | --- | --- | --- |
| {{AREA}} | `{{PATH}}` | `area:{{AREA}}` | {{CHECKS}} | `{{RUN_FROM}}` | {{SETUP}} | {{USED_BY}} | `{{DOCS}}` |

<!-- Not areas: the folders with a manifest that the user declined as areas, such as `tests/fixtures/`,
separated by commas; `none` when there are none. An entry covers every folder below it. -->

Not areas: {{NOT_AREAS}}
