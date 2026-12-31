---
name: find-area
description: Use when another skill asks for the area, for the area's docs folder or for the rows whose checks to run, in a repository with `docs/workflow/areas.md`. Also use before reading or writing a project doc or running an area's checks when no skill is running, and when the user asks "which area is this", "which app does this belong to" or "where do the docs for this go".
---

# Find area

Name the area the work belongs to and that area's docs folder, from the rows of `docs/workflow/areas.md`.

## Path conventions

- `docs/workflow/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Write no file, `docs/workflow/areas.md` included.** A missing or stale row is for `setup-workflow` to fix.

**Name only an area that is a row of `docs/workflow/areas.md`, and only a docs folder that is a row's Docs cell.** A folder that looks like an app or holds a `docs/` folder is not an area until it has a row.

## Process

### 1. Read the rows

**Open `docs/workflow/areas.md` with a file read in this run, also when an earlier turn of the session read it.** A compacted session keeps the file's name, not its rows.

**When the read of that exact path fails, stop and tell the user to run `setup-workflow`.** A failed search for the file is not a failed read.

Done when you have the rows and the "Not areas" line, or the user has the `setup-workflow` suggestion.

### 2. Pick the area

**First, stop and suggest rerunning `setup-workflow` when a file the work touches has its nearest manifest, such as a `package.json` or a `pyproject.toml`, in a folder that is no row's path and that neither is on the "Not areas" line nor lies below a folder on it.** A manifest folder added since setup falls to the `.` row, and the checks of the areas that use it would not run. Name no area, also when the caller named one.

**A file belongs to its innermost row: the row with the longest path that holds the file.** With the rows `apps/rca` and `.`, a file under `apps/rca/` belongs to `rca`, and a root lockfile belongs to the `.` row.

**When the caller asks for the rows whose checks to run, give the innermost row of every file the change touches, and ask the user nothing.** A change to two apps gets both rows.

**For any other caller, take the first of these that holds:**

1. **The caller named an area.** Take its row; the docs folder is its Docs cell.
2. **Every row names the same docs folder.** That folder is the docs folder, and you ask the user nothing. The area is the innermost row of the files the work touches, when it touches files.
3. **The innermost rows of all the files the work touches name the same docs folder.** The area is the innermost row of those files, and the docs folder is its Docs cell.
4. **None of these holds**, because the work touches no file yet, or files whose rows name different docs folders. Ask the user which area, and list each row's name beside its docs folder.

**Give the caller, or the user when no skill called, the area's name and its docs folder as a path from the repository root**, such as `rca` and `apps/rca/docs/`. A caller that asked for the rows whose checks to run gets the name of each row.

**Also give every caller each row's own architecture file, such as `packages/ui/docs/ARCHITECTURE.md`.** Look for `<Path>/docs/ARCHITECTURE.md` of the area's row and of the innermost row of each file the work touches. It is that row's own when it exists and `<Path>/docs/` is no row's Docs cell, and it describes the inside of that row. The docs folder stays the one above.

Done when the caller has a docs folder that is one row's Docs cell or the rows whose checks to run, or the user has the `setup-workflow` suggestion.

## Checklist

- [ ] `docs/workflow/areas.md` was read in this run.
- [ ] No file the work touches has its nearest manifest in a folder without a row, or the work stopped there.
- [ ] The area and docs folder given are one row's Area and Docs cells, or the rows given are the innermost rows of every changed file.
- [ ] No file was written.
