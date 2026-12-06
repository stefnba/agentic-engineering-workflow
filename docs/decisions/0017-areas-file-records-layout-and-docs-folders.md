---
status: Proposed
date: 2026-12-05
---

# D-0017: The areas file records the layout and each area's docs folder

## Context

UC-11 has a user run the workflow in a monorepo. The skills named fixed paths such as `docs/PROJECT.md`, which send an app's records to the root in a repository of independent apps. A research report of 2026-11-28, `docs/research/0015-monorepo-handling.md` at commit `fa57665`, found that most of seven reference repositories keep one root set of files in a monorepo, that users of spec-kit, OpenSpec and BMAD report every artifact landing at one root and ask for a folder per package, and that root-level files are the only ones both Claude Code and Codex load from any launch folder. The owner settled the design in an interview from 2026-11-30 to 2026-12-05.

## Decision

`docs/workflow/areas.md` holds a Layout line, one of `single area`, `one product`, `independent apps` or `mixed`, and one row per area with the cells Area, Path, Label, Checks, Run from, Setup, Used by and Docs. Every repository with more than one row has a `.` row named `root`. A skill takes the innermost row whose path holds the files it works on and reads that row's Docs cell; no skill names a fixed docs path or branches on the Layout line. It asks the user which area only when the work touches no row's files, or rows with different docs folders.

`setup-workflow` proposes the layout from whether the areas import each other, and the user picks. A rerun of `setup-workflow` works out the rows again and shows each drift for the user to confirm. `docs/workflow/`, `docs/conventions/` and the workflow block in the root `AGENTS.md` exist once, at the root, in every layout. A session may start in any folder of the repository.

This binds `skills/setup-workflow/templates/workflow/areas.md`, `skills/setup-workflow/templates/agents-block.md`, `skills/setup-workflow/SKILL.md` and the Path conventions of every skill that reads or writes a knowledge doc.

## Alternatives

**`setup-workflow` run once per app, as spec-kit does per member project.** The tracker and the branches exist once per repository. Source: the owner, 2026-12-05.

**A stated layout that each skill branches on.** A rule change would mean editing every skill. Source: the owner, 2026-12-05.

**A `docs/workflow/` folder per app.** A subagent review for the owner during the design listed every fact in the root-level workflow files and found that each fact that can differ per app fits a column or a rule in a root file. Source: that review.

**A layout that setup detects with no question to the user.** Two independent apps that share one library look like one product. Source: the owner, 2026-12-05.

**A separate skill for drift checks.** It would read exactly what a `setup-workflow` rerun already reads. Source: the owner, 2026-12-05.

**Only the repository root as the start folder.** The owner chose any start folder on 2026-12-05 after a probe that day, in which both harnesses wrote decision records to the folder the row names when started at the root, in an app's folder and in a folder below it.

## Consequences

Easier:

- One sentence in a skill, "the docs folder in your area's row", serves every layout, and a single-area repository has one row and never asks.
- A new app or a changed layout is one rerun of `setup-workflow`.

Harder:

- The area name feeds labels, commit scopes and IDs, so renaming an area later changes the labels on its old work items and every ID of its records.
- Every skill depends on `areas.md` being current; a manifest folder added without a rerun falls to the `root` row, so skills stop and suggest a rerun when a changed file's nearest manifest sits in no row's folder.
