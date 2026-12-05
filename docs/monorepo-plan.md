# Monorepo support: design, status and work list

The workflow supports three repository layouts with one install at the root. One file, `docs/workflow/areas.md`, records the layout and names the docs folder of each area. Every skill reads that row and never asks which kind of monorepo it runs in.

Sources: the owner's answers in the Q-16 interview of 2026-11-30 to 2026-12-05, report `docs/research/0015-monorepo-handling.md`, a subagent review of the root-level workflow files, and a probe run in Claude Code and Codex.

This file is a working paper, and it describes a design the skills do not follow yet. It changes as the work shows what holds. When the work is done, `docs/how-it-works.md` is written from what the skills then do, and this file is deleted.

## Layouts

`setup-workflow` reads the repository, proposes one of these layouts, and the user picks. It proposes "one product" when the areas import each other, and "independent apps" when none does.

| Layout | Example | Knowledge docs |
| --- | --- | --- |
| Single area | One app at the root | Root `docs/` |
| One product, several areas | `apps/client`, `apps/server`, `apps/shared` | Root `docs/`, one set for every area; the user can change a row |
| Independent apps | `apps/rca`, `apps/invoicing`, which share only the repository | One full set per app, plus a small root set |

The two monorepo layouts differ in one point: whether the areas share a product. A client and its server share users, terms and one architecture, so they share one set of docs. Independent apps share none of these, so each app keeps its own.

A repository can mix both: two products, each with a client and a server. Each row names its own docs folder, so the rows can describe it. No test covers this case yet; the tests on `opus` at the end of the work list include it.

## What sits where

`docs/workflow/` and `docs/conventions/` exist once, at the root, in every layout. The tracker, the branches and the conventions belong to the repository, not to an app. A subagent walked invented repositories of independent apps through these files. It found facts that can differ per app, and judged that each fits a column or a rule in a root file. Nothing ran in a real repository of several apps.

In the independent layout, the other docs split like this:

| Doc | Root | Per app |
| --- | --- | --- |
| `docs/workflow/`, `docs/conventions/` | Yes | No |
| `docs/decisions/`, `docs/research/`, `UNDECIDED.md` | Yes, for what binds every app | Yes |
| `PROJECT.md`, `GLOSSARY.md`, `ARCHITECTURE.md` | No | Yes |

The root has no `PROJECT.md` in this layout. The root README already gives each app one line, and a second description would drift from it.

An agent writes to the app's folder by default. It writes to the root only when the user says the point binds every app. It takes the area closest to the files it works on, and asks when that is unclear.

## How a skill finds the folder

`areas.md` holds a Layout line and one row per area. The example below is the independent layout, and the rest of this file reuses it.

```markdown
Layout: independent apps. The root `docs/` folder holds only what binds every app.

| Area      | Path             | Label            | Checks          | Run from         | Setup          | Used by | Docs                   |
| --------- | ---------------- | ---------------- | --------------- | ---------------- | -------------- | ------- | ---------------------- |
| rca       | `apps/rca`       | `area:rca`       | `uv run pytest` | `apps/rca`       | `uv sync`      | none    | `apps/rca/docs/`       |
| invoicing | `apps/invoicing` | `area:invoicing` | `pnpm test`     | `apps/invoicing` | `pnpm install` | none    | `apps/invoicing/docs/` |
```

The Checks and Run from columns are the template's today and stay. The commands in the example are invented, not taken from a real repository.

A skill says "the docs folder of your area's row" in place of a fixed path. In the one-product layout every row names `docs/`, so the same sentence sends every area to the root. A single-area repository has one row, and nothing else changes.

These rules hold for the file:

- Every path in it starts at the repository root.
- A file belongs to its innermost row, so an area can sit inside another.
- The Used by cell names the areas that import this one. A change runs their checks too. In the one-product layout under "Layouts", `apps/shared` is used by `client` and `server`, so a change to it runs all three sets of checks.
- The Setup cell holds the area's install command. A fresh worktree has no dependencies, so the command runs after a worktree is made; without it the checks fail.
- The workflow block in the root `AGENTS.md` points to the row. No other `AGENTS.md` gets a block; an `AGENTS.md` inside an area is the user's own.

## Area names

Each area has a short name, the Area cell. `setup-workflow` proposes the folder's name and the user confirms or changes it. The name is hard to change later, because it feeds these:

| Use | Example for `rca` |
| --- | --- |
| Label | `area:rca` |
| Commit scope | `fix(rca): …` |
| Decision IDs | `D-rca-0003` |
| Question and assumption IDs | `Q-rca-3` |

A name is unique in the repository. Two apps that both hold a `web` folder get names such as `rca-web`.

## IDs

Each docs folder numbers its own records. The root series keeps bare IDs such as `D-0012`. A record in an app's own folder carries the area name: `apps/rca/docs/decisions/0003-slug.md` is `D-rca-0003`. Questions and assumptions follow the same rule. A record that moves between an app and the root gets a new ID.

A skill takes the next number after the highest in the folder, on the branch or on the local copy of the target branch, with no fetch. When areas inside an app share the app's docs folder, such as `rca-client` and `rca-server` sharing `apps/rca/docs/`, the ID carries the name of the row whose path holds that folder, here `rca`. An app with areas inside it therefore gets a row of its own. This rule does not cover the root `docs/`, which every row of a one-product repository shares; bare IDs there are assumed below. A research report has no ID; a reader cites it by its path.

The owner chose this over one series for the whole repository. Independent apps are worked in parallel, and one series makes two such branches take the same number.

Two branches in one folder can still clash. A duplicate check before the pull request catches it, and the later branch renumbers before it merges. A counter file does not help: in a test, two branches raised the counter from 11 to 12, merged cleanly, and left two records numbered 0012.

Two more options lost. A date and topic in place of a number drops the short ID that records and skills cite. The work item's number breaks when one work item settles two decisions.

## Walkthrough

This section becomes the monorepo part of `docs/how-it-works.md` at the end. It follows the example repository with the apps `rca` and `invoicing`.

1. **Open the repository at its root and run `setup-workflow`.** It proposes a layout, here "independent apps", with one row per app, and the area names `rca` and `invoicing`.
2. **Confirm the layout and the names.** This is the moment to shorten a name, because the name goes into labels, commit scopes and IDs.
3. **`setup-workflow` writes the root files.** These are `docs/workflow/`, `docs/conventions/`, the workflow block in the root `AGENTS.md`, and the labels `area:rca` and `area:invoicing`. It writes nothing inside an app.
4. **Describe each app.** `describe-project` writes `PROJECT.md`, `GLOSSARY.md` and `ARCHITECTURE.md` into `apps/rca/docs/`. That it asks which app, and runs once per app, is assumed.
5. **Record a decision.** "The rca app caches trace queries on disk" lands in `apps/rca/docs/decisions/` as `D-rca-0003`. "All apps use strict typing, and this binds every app" lands in the root `docs/decisions/` as `D-0002`. With no app named, the agent asks.
6. **Track work.** A work item for rca carries `area:rca`, and `gh issue list --label area:rca` shows only that app's work. A work item that touches both apps carries both labels.
7. **Add an app later.** Run `setup-workflow` again. It adds the row and the label and asks for the new name; the other rows stay.

The one-product layout differs in steps 4 and 5 only. `describe-project` runs once and writes to the root `docs/`. Every decision lands in the root `docs/decisions/` with a bare ID, whichever area it concerns.

A session can start at the repository root or inside an app's folder, such as `apps/rca`. Both load the root block, and the probe wrote to the right folders from both.

## Tracker

One tracker serves the repository. A work item carries the label of every area it touches. A label only one app uses is a line in the root `tracker.md`, marked "only with `area:rca`".

## Status of each point

**Decided by the owner**

- The three layouts, and one install at the root
- The layout recorded in `areas.md`, with skills reading the row
- In the one-product layout, `setup-workflow` proposes the root `docs/` for every row
- The split in "What sits where" for independent apps
- The app's folder by default, the root only on the user's word
- One ID series per docs folder, with the area name in an app's IDs
- The duplicate check before the pull request
- A short area name per app, unique in the repository, set in `setup-workflow`
- One tracker, and several area labels on one work item
- The workflow block in the root `AGENTS.md` only
- Paths in `areas.md` written from the repository root
- The Used by cell, the innermost-row rule, scopes read from the rows, a list command per area
- D-0003 edited in place, with the owner's permission of 2026-12-05
- `setup-workflow` proposes the layout and the user picks
- When areas inside an app share the app's docs folder, the ID carries the name of the row whose path holds that folder
- A research report has no ID and is cited by its path
- A skill takes the next number from the branch and the local copy of the target branch
- `docs/how-it-works.md`, a general guide, gets the monorepo section at the end, written from how the built skills work
- The duplicate check is one command in `areas.md`, above the table, run before every pull request. It compares each docs folder on the branch with the target branch. It can move into CI once `setup-workflow` writes files under `.github/`, which Q-9 decides for issue forms, a pull request template and `labels.yml`.
- `setup-workflow` proposes the Used by cell from the manifests, and the user confirms it. Where no manifest declares the link, it asks.
- Each row gets a Setup cell with the area's install command, such as `pnpm install`. `setup-workflow` proposes it from the lockfile, the user confirms it, and it runs after a worktree is made.
- Any start folder inside the repository works, not only the root. The owner chose it after both harnesses followed the rule in the probe.

**Assumed**

- The ID carries the area name and the file name does not.
- Single-area and one-product repositories keep bare IDs such as `D-0012`, because their records sit in the root `docs/`.
- An area name is lowercase and made of letters, digits and hyphens. Which characters and what length a GitHub label allows was not checked.
- `setup-workflow` says at its confirm step that a rename later changes labels on old work items and every ID of that app.
- `describe-project` asks which app it describes when none is named.
- `setup-workflow` can read from the manifests whether the areas import each other, for the layout it proposes and for the Used by cell. Workspace dependencies in `package.json` are the one known case; other manifest formats were not checked.
- The duplicate check covers decision records only. Two branches that add the same question ID to one `UNDECIDED.md` edit the same lines of it, so git reports a conflict. This is reasoning, not a test.

**Open**

- Copy or plugin install, which stays Q-2 in `docs/UNDECIDED.md`.
- Whether the Codex sandbox lets a session started in an app folder write to the root `docs/`. The probe did not test it.
- Whether "any start folder" rules out a Claude Code project plugin in Q-2. An earlier test loaded such a plugin only from the root.

**Rejected**

- `setup-workflow` run once per app, as spec-kit does per member project. The tracker and the branches exist once per repository.
- A stated layout that each skill branches on. A rule change would mean editing every skill.
- One ID series for the whole repository, and a counter file. "IDs" gives the reasons.
- A layout that setup detects with no question to the user. Two independent apps that share one library look like one product.

**Left out**

- A target branch per app, which waits on Q-5
- An owner per app, a naming style per language, a commit style per app
- A `docs/workflow/` folder per app

## Evidence

**The probe.** Both harnesses put a decision record in the folder its area's row names, with the right number and ID, in every run: from the root, from an app's folder and from a folder below it. `docs/experiments/harness-tests.md` holds the cases, the rule text and the limits, under "A docs folder named per area".

**The review.** A subagent listed every fact in the root-level workflow files and looked for one that differs per app. Its holes became the Used by cell, the Setup cell, the innermost-row rule, unique names, scopes read from the rows and the list command per area. It judged a per-app `docs/workflow/` folder as not needed.

## Decision records to write

These are written at the end, through `record-decision`, from what the built skills do. A committed record never changes, so a record written before the design has settled would need a superseding record for each correction.

**The areas file records the layout and each area's docs folder.**

- Decides: `docs/workflow/areas.md` holds the Layout line and the rows. Skills read the row and never a fixed path or a layout. `setup-workflow` proposes the layout and the user picks. The workflow files and the workflow block exist once, at the root. Any start folder works.
- Lost: setup once per app, a layout that skills branch on, a `docs/workflow/` folder per app, the root as the only start folder.
- Rests on: report `docs/research/0015-monorepo-handling.md`, the probe of 2026-12-05 and the subagent review.

**Where knowledge docs live in each layout.**

- Decides: the root `docs/` for a single area and, as setup's proposal, for one product. For independent apps, a full set per app and a root set of `decisions/`, `research/` and `UNDECIDED.md`. The app's folder by default, the root on the user's word. A research report has no ID.
- Lost: root docs in every layout, docs per area inside one product, a root `PROJECT.md` for independent apps, an ID for research reports.

**Record IDs are numbered per docs folder.**

- Decides: one series per docs folder. Bare IDs at the root, the area name in an app's IDs, the name of the row whose path holds the folder. The next number from the branch and the local target branch. A duplicate check before the pull request.
- Lost: one series for the repository, a counter file, a date and topic, the work item's number.

**D-0003, edited in place.** Its Decision names fixed root paths such as `docs/PROJECT.md`. The edit keeps the set of docs and replaces the paths with the docs folder of the area's row. The owner gave permission on 2026-12-05 to edit the record without a superseding one.

Not a record: the Used by cell, the Setup cell, unique area names, scopes read from the rows and the list command per area. Each shapes one file or template and is cheap to change, so it fails the bar of `record-decision`.

## Work list

Records and docs of this repository, each through the skill that writes it:

- [ ] `docs/UNDECIDED.md`: remove Q-16, add the open points above
- [ ] `docs/decisions/`: the records under "Decision records to write", once the skills are built
- [ ] `docs/decisions/0003-knowledge-docs-of-a-consuming-repository.md`: replace the fixed root paths
- [ ] `docs/GLOSSARY.md`: the Area entry gains the short name, the docs folder and the Used by cell; add "layout" if the skills use the word
- [x] `docs/experiments/harness-tests.md`: the probe and the Codex run

The `setup-workflow` skill and its templates:

- [ ] `skills/setup-workflow/SKILL.md`: propose the layout from whether the areas import each other and let the user pick, give an app with areas inside it a row of its own, confirm each area name and say it is hard to change, propose the docs folder, Used by and Setup cells, add a row on a rerun
- [ ] The duplicate check command, above the table in `templates/workflow/areas.md`
- [ ] `templates/workflow/areas.md`: the Layout line, the Used by and Setup columns beside the existing ones, the rules under "How a skill finds the folder", the checks of the Used by areas
- [ ] `templates/workflow/git.md`, Worktrees: run the Setup cell after a worktree is made
- [ ] `templates/workflow/tracker.md`: several area labels, a list command per area, labels marked for one area
- [ ] `templates/conventions/git.md`: scopes read from the rows of `areas.md`
- [ ] `templates/agents-block.md`: the path rule and the pointer to the row, in place of fixed paths
- [ ] `AGENTS.md`: the block copied from the changed template

The stash "path conventions in skills, paused on Q-16", which is earlier work that waited for this design:

- [ ] Apply the stash and rewrite its path rule. It says `docs/` paths start at the repository root, which is wrong for an app's own docs folder; the rule in "How a skill finds the folder" replaces it.
- [ ] Keep its "Path wording in a skill" group in `docs/experiments/harness-tests.md`; the group "A docs folder named per area" sits further down so both apply.

The skills that read or write a knowledge doc, with their templates and references:

- [ ] `record-decision`: the folder from the row, the root-or-app default, the ID with the area name, the number from the branch and the target branch
- [ ] `research`: the folder from the row and the root-or-app default; a report is cited by its path
- [ ] `update-undecided`: the same for questions and assumptions
- [ ] `update-project`, `update-glossary`, `write-architecture`: read and write in the area's docs folder
- [ ] `describe-project`, `interview-me`: read the area's docs, and ask which app when none is named

Last:

- [ ] Rerun the probe cases against the real skills in both harnesses
- [ ] Test on `opus` how the changed skills behave and how much they ask of the agent, with the cases no run covers yet: nested areas, a mixed repository, the checks of the Used by areas, two apps wanting one name, an app added later, a session after compaction, a folder change mid-session, the Codex sandbox, the layout setup proposes from manifests other than `package.json`, and two branches adding a question to one `UNDECIDED.md`
- [ ] `docs/ARCHITECTURE.md`: rewrite the rows the changes touch
- [ ] `docs/workflow/` and `docs/conventions/git.md` of this repository: bring them in line with the new templates
- [ ] `docs/how-it-works.md`: write it from how the built skills work, with the layouts, the tables and the walkthrough of this file, and link it from `README.md`
- [ ] Delete this file
