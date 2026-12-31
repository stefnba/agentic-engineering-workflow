---
status: Accepted
date: 2026-12-05
---

# D-0017: The areas file records the layout and each area's docs folder

## Context

UC-11 has a user run the workflow in a monorepo. The skills named fixed paths such as `docs/PROJECT.md`, which send an app's records to the root in a repository of independent apps. A research report of 2026-11-28, `docs/research/0015-monorepo-handling.md` at commit `fa57665`, found that most of seven reference repositories keep one root set of files in a monorepo, that users of spec-kit, OpenSpec and BMAD report every artifact landing at one root and ask for a folder per package, and that root-level files are the only ones both Claude Code and Codex load from any launch folder. A client and its server share users, terms and one architecture; independent apps share none of these. The owner settled the design in an interview from 2026-11-30 to 2026-12-05.

On 2026-12-30 the owner changed one point, after a debate between two subagents, and had this record edited in place on that day. Until then a shared package had no project docs of its own. Now it may hold its own `ARCHITECTURE.md`, and its other docs stay where this record already put them.

On 2026-12-31 the owner fixed where that file sits and when it is written, and had this record edited in place again.

On 2026-12-30 the record also stopped placing the area lookup in step 1 of each skill, because `write-spec` and `implement` run it later.

## Decision

`docs/workflow/areas.md` holds a Layout line, one of `single area`, `one product`, `independent apps` or `mixed`, and one row per area with the cells Area, Path, Label, Checks, Run from, Setup, Used by and Docs. Every repository with more than one row has a `.` row named `root`. A skill takes the innermost row whose path holds the files it works on and reads that row's Docs cell; apart from a package's own `ARCHITECTURE.md`, no skill names a fixed docs path, and none branches on the Layout line. It asks the user which area only when the work touches no row's files, or rows with different docs folders.

`setup-workflow` proposes the layout from whether the areas import each other, and the user picks. It proposes each row's Docs cell from the layout, and the user confirms it:

- **Single area and one product:** every row names the root `docs/`, and records keep bare IDs.
- **Independent apps:** each app's row names a folder of its own, such as `apps/rca/docs/`, holding the full set of knowledge docs. The root `docs/` keeps only what binds more than one app or belongs to no app, and no `PROJECT.md`.
- **Mixed:** each row inside a product names that product's docs folder, and each product folder gets a row of its own.
- **An area that is not an app,** such as a shared package or `infra/`, names the folder its Used by areas share or, when no area uses it, the folder of the one app it serves, otherwise the root `docs/`. No row's Docs cell is `none`.

A shared package may hold its own `ARCHITECTURE.md` at `<Path>/docs/ARCHITECTURE.md`, where `<Path>` is its row's Path, and no other project doc there. It is written when the user asks for that package's architecture; from then on its existence is the sign that it is used. Its decisions, terms and open questions go to the folder its row names. A choice about a package's API, or a term it introduces, binds every app that uses it, so it belongs where the agents of those apps read. How the package is built inside binds no other area, so its description belongs next to the code. This covers shared packages only, not other areas that are not apps, such as `infra/`.

Apart from a package's own `ARCHITECTURE.md`, a skill writes to its row's folder, and to the root only when the user says the point binds more than one app, naming those apps. Every skill reads the root `decisions/`, `research/`, `UNDECIDED.md` and `GLOSSARY.md` beside its row's folder.

A rerun of `setup-workflow` works out the rows again and shows each drift for the user to confirm. `docs/workflow/`, `docs/conventions/` and the workflow block in the root `AGENTS.md` exist once, at the root, in every layout. A session may start in any folder of the repository.

This binds `skills/setup-workflow/templates/workflow/areas.md`, `skills/setup-workflow/templates/agents-block.md`, `skills/setup-workflow/SKILL.md`, `skills/find-area/SKILL.md` and the area lookup in every skill that reads or writes a knowledge doc.

## Alternatives

**`setup-workflow` run once per app, as spec-kit does per member project.** The tracker and the branches exist once per repository. Source: the owner, 2026-12-05.

**A stated layout that each skill branches on.** A rule change would mean editing every skill. Source: the owner, 2026-12-05.

**A `docs/workflow/` folder per app.** A subagent review for the owner during the design listed every fact in the root-level workflow files and found that each fact that can differ per app fits a column or a rule in a root file. Source: that review.

**A layout that setup detects with no question to the user.** Two independent apps that share one library look like one product. Source: the owner, 2026-12-05.

**A separate skill for drift checks.** It would read exactly what a `setup-workflow` rerun already reads. Source: the owner, 2026-12-05.

**Only the repository root as the start folder.** The owner chose any start folder on 2026-12-05 after a probe that day, in which both harnesses wrote decision records to the folder the row names when started at the root, in an app's folder and in a folder below it.

**Root docs in every layout.** Users of spec-kit, OpenSpec and BMAD ask for a folder per package, as the research report of 2026-11-28 found.

**Docs per area inside one product.** A client and its server share users, terms and one architecture, so separate sets would repeat each other. Source: the owner, 2026-12-05.

**A root `PROJECT.md` for independent apps.** The root README already gives each app one line, and a second description would drift from it. Source: the owner, 2026-12-05.

**A full docs folder of its own for a shared package.** A choice about it binds every app that uses it, so it goes to the folder those apps share, otherwise the root. Source: the owner, 2026-12-05. Every skill would also have to read the docs of each package its area imports, and no failure in real use was found that calls for it. Source: the debate of 2026-12-30, after which the owner rejected it again.

**No `ARCHITECTURE.md` of its own for a shared package.** This was the rule of this record until 2026-12-30. Under it a large package's internals would sit in the root `ARCHITECTURE.md`. Source: the debate of 2026-12-30, after which the owner rejected it.

**Docs `none` in a row.** A decision about such an area would have no folder to land in. Source: the owner, 2026-12-05.

## Consequences

Easier:

- One sentence in a skill, "the docs folder in your area's row", serves every layout, apart from a package's own `ARCHITECTURE.md`, and a single-area repository has one row and never asks.
- An agent in an app reads that app's docs and the small root set, not every app's records.
- Single-area and one-product repositories work as before, with one root `docs/`, apart from a package's own `ARCHITECTURE.md`.
- A new app or a changed layout is one rerun of `setup-workflow`.

Harder:

- The area name feeds labels, commit scopes and IDs, so renaming an area later changes the labels on its old work items and every ID of its records.
- Every skill depends on `areas.md` being current; a manifest folder added without a rerun falls to the `root` row, so skills stop and suggest a rerun when a changed file's nearest manifest sits in no row's folder.
- Every skill reads two folders, its row's and the root's, to avoid contradicting a root record.
- The rule for a missing `PROJECT.md` reads the Docs cells, not the Layout line, and loses its check in one case: a mixed repository where one product keeps the root `docs/` and another has a folder of its own.
- A decision that later turns out to bind several apps moves to the root as a new record with a new ID.
