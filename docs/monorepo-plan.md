# Monorepo support: design, status and work list

The workflow supports these repository layouts with one install at the root. One file, `docs/workflow/areas.md`, records the layout and names the docs folder of each area. Every skill reads that row and never asks which kind of monorepo it runs in.

Sources: the owner's answers in the Q-16 interview of 2026-11-30 to 2026-12-05, report `docs/research/0015-monorepo-handling.md`, a subagent review of the root-level workflow files, a probe run in Claude Code and Codex, and a hole review by three subagents with the owner's interview on its findings on 2026-12-05.

This file is a working paper, and it describes a design the skills do not follow yet. It changes as the work shows what holds. When the work is done, `docs/how-it-works.md` is written from what the skills then do, and this file is deleted.

## Layouts

`setup-workflow` reads the repository, proposes one of these layouts, and the user picks. It proposes "one product" when the areas import each other, and "independent apps" when none does. When the proposal is wrong, such as for a client and a server that talk only over HTTP, the user's pick corrects it.

| Layout | Example | Knowledge docs |
| --- | --- | --- |
| Single area | One app at the root | Root `docs/` |
| One product, several areas | `apps/client`, `apps/server`, `apps/shared` | Root `docs/`, one set for every area; the user can change a row |
| Independent apps | `apps/rca`, `apps/invoicing`, which share only the repository | One full set per app, plus a small root set |
| Mixed | Two products, each with a client and a server | Each product's rows name that product's docs folder |

The two main monorepo layouts differ in one point: whether the areas share a product. A client and its server share users, terms and one architecture, so they share one set of docs. Independent apps share none of these, so each app keeps its own.

No test covers the mixed layout yet; the tests on `opus` at the end of the work list include it.

## What sits where

`docs/workflow/` and `docs/conventions/` exist once, at the root, in every layout. The tracker, the branches and the conventions belong to the repository, not to an app. A subagent walked invented repositories of independent apps through these files. It found facts that can differ per app, and judged that each fits a column or a rule in a root file. Nothing ran in a real repository of several apps.

When a row names a docs folder other than the root `docs/`, as in the independent and mixed layouts, the other docs split like this. In the mixed layout, a product's folder takes the place of an app's.

| Doc | Root | Per app |
| --- | --- | --- |
| `docs/workflow/`, `docs/conventions/` | Yes | No |
| `docs/decisions/`, `docs/research/`, `UNDECIDED.md` | Yes, for what binds more than one app or belongs to no app | Yes |
| `GLOSSARY.md` | Only once two apps share a term | Yes |
| `PROJECT.md` | No | Yes |
| `ARCHITECTURE.md` | Only for the areas that are not apps | Yes |

The root has no `PROJECT.md` in this layout. The root README already gives each app one line, and a second description would drift from it. The workflow block's rule for a missing `PROJECT.md` therefore checks the docs folder of the area's row, and skips it when that folder is the root `docs/` and another row names a folder of its own. Single-area and one-product repositories keep the check on every row, and independent apps skip it on the rows that name the root. The rule reads the table, not the Layout line. It loses the check in one case: a mixed repository where one product keeps the root `docs/` and another has a folder of its own.

An agent writes to the docs folder of its row by default. For a row that names an app's folder, it writes to the root only when the user says the point binds more than one app, and the record names those apps. A row that names the root, such as `infra/`, writes to the root. A record in one folder may supersede a record in another.

A skill reads the docs folder of its row and also the root `decisions/`, `research/`, `UNDECIDED.md` and, when it exists, the root `GLOSSARY.md`. Without the root set, an app record could contradict a root record nobody read.

A skill takes the innermost row that holds the files it works on. It asks which area only when the work touches no row's files, or rows with different docs folders. The same rule holds in every layout, so a single-area or one-product repository never asks.

## How a skill finds the folder

`areas.md` holds a Layout line and one row per area. The Layout line names one of the layouts above as `single area`, `one product`, `independent apps` or `mixed`. The example below is the independent layout, and the rest of this file reuses it.

```markdown
Layout: independent apps. The root `docs/` folder holds only what binds more than one app or belongs to no app.

| Area      | Path             | Label            | Checks          | Run from         | Setup                                | Used by | Docs                   |
| --------- | ---------------- | ---------------- | --------------- | ---------------- | ------------------------------------ | ------- | ---------------------- |
| rca       | `apps/rca`       | `area:rca`       | `uv run pytest` | `apps/rca`       | `uv sync --directory apps/rca`       | none    | `apps/rca/docs/`       |
| invoicing | `apps/invoicing` | `area:invoicing` | `pnpm test`     | `apps/invoicing` | `pnpm --dir apps/invoicing install`  | none    | `apps/invoicing/docs/` |
```

The Checks and Run from columns are the template's today and stay. The commands in the example are invented, not taken from a real repository. The rca app is not in a uv workspace; a workspace uses `uv sync --all-packages`, as the Setup rule below says.

A skill says "the docs folder of your area's row" in place of a fixed path. In the one-product layout every row names `docs/`, so the same sentence sends every area to the root. A single-area repository has one row, and nothing else changes.

These rules hold for the file:

- Every path in it starts at the repository root.
- A file belongs to its innermost row, so an area can sit inside another. Every repository with more than one row has a `.` row, named `root` with the label `area:root`, which owns every file outside the other rows, such as `.github/` or a root lockfile. Without it, a change to such a file touches no row, and the skill asks which area.
- Every row names a docs folder; `none` is not a value. An area that is not an app, such as `packages/ui` or `infra/`, names the folder that every area in its Used by cell shares, and otherwise the root `docs/`; the user confirms it. A package used only by `rca` names `apps/rca/docs/`, and one used by both apps names the root.
- The Used by cell names the areas that import this one directly. A change runs the checks of the chain: when `shared` is used by `client` and `server`, a change to it runs all three sets of checks, and an area that uses `client` runs too. A change that adds or removes an import between areas updates the Used by cell in the same pull request; without that, a stale cell skips the checks of an area that now depends on the change.
- When a work item changes a file whose nearest manifest sits in a folder that is no row's path and not on the "Not areas" line below the table, the skill stops and suggests rerunning `setup-workflow`. The "Not areas" line lists the folders with a manifest that the user declined as areas, such as `tests/fixtures/`, so the stop does not repeat for them. A package added without a rerun would otherwise fall to the `.` row and run none of its users' checks.
- The Setup cell holds the area's install command, or `none` when the area has nothing to install. A fresh worktree has no dependencies, so the command runs after a worktree is made, from the worktree root, once per worktree. `setup-workflow` writes each command so it works from there, such as `uv sync --all-packages` for a uv workspace. Rows with the same command, other than `none`, run it once.
- The workflow block in the root `AGENTS.md` points to the row. No other `AGENTS.md` gets a block; an `AGENTS.md` inside an area is the user's own.

The Setup rule comes from a test in a uv workspace of two apps. `uv sync` run inside `apps/rca` removed the other app's packages from the shared environment, so a command run from each area's folder breaks the other area's checks. A second test on uv 0.10.0 found the same removal for `--directory apps/rca`, `--project apps/rca` and `--package rca` run from the root; only `uv sync --all-packages` kept both apps' packages. `pnpm` was not tested.

## Area names

Each area has a short name, the Area cell. `setup-workflow` proposes the folder's name and the user confirms or changes it. The name is hard to change later, because it feeds these:

| Use | Example for `rca` |
| --- | --- |
| Label | `area:rca` |
| Commit scope | `fix(rca): …` |
| Decision IDs | `D-rca-0003` |
| Use case IDs | `UC-rca-2` |
| Question and assumption IDs | `Q-rca-3`, `A-rca-1` |

A name is unique in the repository. Two apps that both hold a `web` folder get names such as `rca-web`.

## IDs

Every kind of ID follows the same rules: decisions, use cases, questions and assumptions. Each docs folder numbers its own records. The root series keeps bare IDs such as `D-0012`. A record in an app's own folder carries the area name: `apps/rca/docs/decisions/0003-slug.md` is `D-rca-0003`.

A skill takes the next number after the highest the folder or file has ever held, read from git history on the branch and on the local copy of the target branch, plus the file as it stands. A number stays taken after a delete or a move. `skills/update-undecided/SKILL.md` holds the lookup for the root `UNDECIDED.md`: one command that prints one number, and `STOP` when the target branch is missing locally or the clone is shallow. On 2,001 commits, a lookup on the exact path ran in 0.06 seconds, and one with the glob below and the file as it stands in 0.11 seconds.

A subagent tested the form for an app's file in throwaway repositories on 2026-12-05:

- **The area part of the pattern is required**, as in `\*\*Q-rca-[0-9]+:`. An optional `(rca-)?` also matches the root's bare `Q-4`.
- **An app's file is read through the pathspec `':(glob)**/UNDECIDED.md'`**, so history from before a moved app folder counts. `--follow` gave wrong numbers when the move sat only on the target branch, and git refuses it with more than one path or with the glob.
- **The root file keeps its exact path.** The glob would also read the example IDs in shipped templates, such as `skills/update-undecided/templates/UNDECIDED.md`.
- **Area names with digits or hyphens work**: `app2`, `rca-web`, and `rca` beside `rca-web` each kept their own series.
- **Decision records are numbered from file names** with `git log --name-only` on the decisions folder. The result keeps its leading zeros, so the skill pads the next number.

Questions and assumptions keep two series. A question that becomes an assumption takes the next free assumption number and ends in "Was Q-6", because Q-6 and A-6 can both exist.

A record that moves between an app and the root gets a new ID. The old file stays in its folder, marked Superseded and pointing to the new one, so old citations still resolve.

When areas inside an app share the app's docs folder, such as `rca-client` and `rca-server` sharing `apps/rca/docs/`, the ID carries the name of the innermost row whose path holds that folder, here `rca`. An app with areas inside it therefore gets a row of its own. Every docs folder outside the root sits inside some row's path, so a product whose only row is `y/app` and whose folder is `y/docs/` gets a row `y`. This rule does not cover the root `docs/`, which every row of a one-product repository shares; bare IDs there are assumed below. A research report has no ID; a reader cites it by its path, and its path never changes.

The owner chose one series per folder over one series for the whole repository. Independent apps are worked in parallel, and one series makes two such branches take the same number.

### The duplicate check

Two branches in one folder can still clash, and the later branch renumbers before it merges. A record counts as a draft until it is on the target branch, so `record-decision` may renumber it and fix its citations on that branch.

The check is one command in `areas.md`, above the table. It runs before the pull request and again when the user approves the merge, because the clash appears at merge time. It fetches `origin/<target>`, with the target taken from `docs/workflow/git.md`, and compares every ID kind in each docs folder, skipping `research/`. A slice's pull request is compared against both the work branch and the target branch. The check can move into CI once `setup-workflow` writes files under `.github/`, which Q-9 decides for issue forms, a pull request template and `labels.yml`.

A counter file does not help: in a test, two branches raised the counter from 11 to 12, merged cleanly, and left two records numbered 0012. Two more options lost. A date and topic in place of a number drops the short ID that records and skills cite. The work item's number breaks when one work item settles two decisions.

## Walkthrough

This section becomes the monorepo part of `docs/how-it-works.md` at the end. It follows the example repository with the apps `rca` and `invoicing`.

1. **Open the repository at its root and run `setup-workflow`.** It proposes a layout, here "independent apps", with one row per app, and the area names `rca` and `invoicing`.
2. **Confirm the layout and the names.** This is the moment to shorten a name, because the name goes into labels, commit scopes and IDs.
3. **`setup-workflow` writes the root files.** These are `docs/workflow/`, `docs/conventions/`, the workflow block in the root `AGENTS.md`, and the labels `area:rca` and `area:invoicing`. It writes nothing inside an app.
4. **Describe each app.** `describe-project` writes `PROJECT.md`, `GLOSSARY.md` and `ARCHITECTURE.md` into `apps/rca/docs/`, and asks which app when none is named.
5. **Record a decision.** "The rca app caches trace queries on disk" lands in `apps/rca/docs/decisions/` as `D-rca-0003`. "All apps use strict typing" binds more than one app, so it lands in the root `docs/decisions/` as `D-0002` and names the apps.
6. **Track work.** A work item for rca carries `area:rca`, and `gh issue list --label area:rca` shows only that app's work. A work item that touches both apps carries both labels.
7. **Add an app or change the layout later.** Run `setup-workflow` again. It finds the earlier install and works out the rows again from the folders, manifests and lockfiles. It shows each value that drifted, such as a new app, a stale Used by cell or a removed area, and the user confirms each. The values in the file are the proposal: a value read from a manifest that differs shows beside it, and a column the file lacks is added. Of files, it writes only `docs/workflow/`, and it creates the label of a new area. For a `docs/conventions/git.md` that still holds a hand-written Scope table, it proposes the scope lines and writes them once the user confirms. It lists each knowledge doc now in the wrong folder, and the skill that writes each doc moves it.

The one-product layout differs in steps 4 and 5 only. `describe-project` runs once and writes to the root `docs/`. Every decision lands in the root `docs/decisions/` with a bare ID, whichever area it concerns.

A session can start at the repository root or inside an app's folder, such as `apps/rca`. Both load the root block, and the probe wrote to the right folders from both.

## Tracker

One tracker serves the repository. A work item carries the label of every area it touches. A label only one app uses is a line in the root `tracker.md`, marked "only with `area:rca`".

## Status of each point

**Decided by the owner**

- The layouts, with "mixed" as the Layout value for a repository of several products, and one install at the root
- The layout recorded in `areas.md`, with skills reading the row
- In the one-product layout, `setup-workflow` proposes the root `docs/` for every row
- `setup-workflow` proposes the layout and the user picks; a wrong proposal needs nothing more than the user's pick
- The split in "What sits where" for independent apps, with the root holding what binds more than one app or belongs to no app, and a root `GLOSSARY.md` once two apps share a term
- The app's folder by default, the root on the user's word, and the record names the apps it binds
- A skill reads its row's docs folder plus the root set; a record may supersede one in another folder
- The innermost-row rule for which area a skill works in, and asking only when no row or several docs folders match
- The rule for a missing `PROJECT.md` checks the row's docs folder, and skips it when that folder is the root `docs/` and another row names a folder of its own
- Every row names a docs folder; an area that is not an app names the folder its Used by areas share, otherwise the root `docs/`, and a `.` row owns the files outside the other rows
- In the independent layout, the root gets an `ARCHITECTURE.md` only for the areas that are not apps
- A Setup cell holds `none` when the area has nothing to install
- Every repository with more than one row has a `.` row, named `root` with the label `area:root`
- Every docs folder outside the root sits inside some row's path, so a product folder gets a row of its own
- A change to a file under a manifest whose folder is no row's path stops the skill, which suggests rerunning `setup-workflow`; folders the user declined as areas go on a "Not areas" line and never stop it
- A row that names the root `docs/` writes there by default
- One ID series per docs folder, with the area name in every ID kind of an app
- The next number after the highest the folder or file has held in git history; a shallow clone means asking first; numbers stay taken
- Questions and assumptions keep two series; a question that becomes an assumption takes the next assumption number
- A moved record stays in its old folder as Superseded, pointing to the new one
- When areas inside an app share the app's docs folder, the ID carries the name of the innermost row whose path holds that folder
- A research report has no ID, is cited by its path, and its path never changes
- The duplicate check: one command in `areas.md`, run before the pull request and again at merge approval, fetching the target from `git.md`, comparing every ID kind and skipping `research/`, with a slice compared against the work branch and the target branch
- A record counts as a draft until it is on the target branch, so `record-decision` may renumber it
- A short area name per app, unique in the repository, set in `setup-workflow`
- The area name is the commit scope
- One tracker, and several area labels on one work item
- The workflow block in the root `AGENTS.md` only
- Paths in `areas.md` written from the repository root
- The Used by cell lists direct users, and a change runs the checks of the chain; `setup-workflow` proposes it from the manifests and asks where no manifest declares the link; a change that adds or removes an import between areas updates the cell in the same pull request
- Each row gets a Setup cell with the area's install command, proposed from the lockfile and confirmed by the user; it runs from the worktree root, once per worktree
- A `setup-workflow` rerun updates the layout and the rows, shows each drift for the user to confirm, writes only `docs/workflow/` and the labels, proposes scope lines only for a `docs/conventions/git.md` with a hand-written Scope table and writes them once the user confirms, and lists docs in the wrong folder for the skills that write them. The file's values are the proposal, a differing manifest value shows beside them, and missing columns are added
- Scopes read from the rows, a list command per area
- D-0003 edited by hand once, outside `record-decision`, with the owner's permission of 2026-12-05 noted in the commit; the owner or an agent with that permission makes the edit
- `docs/how-it-works.md`, a general guide, gets the monorepo section at the end, written from how the built skills work
- Any start folder inside the repository works, not only the root. The owner chose it after both harnesses followed the rule in the probe.
- Beyond the rules above, nested apps, a work item across two areas and a row moved to its own folder get no rules now. Which cells a parent row holds, which labels a nested work item gets, and which docs folder a work item across two areas writes to are left to the `opus` tests

**Assumed**

- The ID carries the area name and the file name does not.
- Single-area and one-product repositories keep bare IDs such as `D-0012`, because their records sit in the root `docs/`.
- An area name is lowercase and made of letters, digits and hyphens. Which characters and what length a GitHub label allows was not checked.
- `setup-workflow` says at its confirm step that a rename later changes labels on old work items and every ID of that app.
- Two branches can each add a research report with the same file number, and the duplicate check skips `research/`. Both paths stay, because a report's path never changes; the cost is a repeated number in two file names.
- `setup-workflow` can read from the manifests whether the areas import each other, for the layout it proposes and for the Used by cell. Workspace dependencies in `package.json` are the one known case; other manifest formats were not checked.

**Open**

- Copy or plugin install, which stays Q-2 in `docs/UNDECIDED.md`.
- Whether the Codex sandbox lets a session started in an app folder write to the root `docs/`. The probe did not test it.
- Whether "any start folder" rules out a Claude Code project plugin in Q-2. An earlier test loaded such a plugin only from the root.

**Rejected**

- `setup-workflow` run once per app, as spec-kit does per member project. The tracker and the branches exist once per repository.
- A stated layout that each skill branches on. A rule change would mean editing every skill.
- One ID series for the whole repository, and a counter file. "IDs" gives the reasons.
- One series for questions and assumptions. Q-6 and A-6 can both exist, so a question that becomes an assumption needs a new number.
- A layout that setup detects with no question to the user. Two independent apps that share one library look like one product.
- Docs `none` in a row. A decision about `packages/ui` would have no folder to land in.
- A docs folder of its own for a shared package. A choice about it binds every app that uses it, and such a choice goes to the root.
- Keeping the Used by cell current only through a `setup-workflow` rerun. Nothing prompts a rerun, so a stale cell would skip checks until one happens.
- A Setup command run from each area's folder. In the uv test it broke the other area's checks.
- A separate skill for drift checks. It would read exactly what a `setup-workflow` rerun already reads.

**Left out**

- A target branch per app, which waits on Q-5
- An owner per app, a naming style per language, a commit style per app
- A `docs/workflow/` folder per app
- A skill that runs the Setup cell, the Used by checks and the duplicate check at merge approval. The implement, review and ship skills do not exist yet, so the templates of `areas.md` and `git.md` carry these rules until they do

## Evidence

**The probe.** With a one-step skill in place of the real skills, both harnesses put a decision record in the folder its area's row names, with the right number and ID, in every run: from the root, from an app's folder and from a folder below it. `docs/experiments/harness-tests.md` holds the cases, the rule text and the limits, under "A docs folder named per area".

**The review.** A subagent listed every fact in the root-level workflow files and looked for one that differs per app. Its holes became the Used by cell, the Setup cell, the innermost-row rule, unique names, scopes read from the rows and the list command per area. It judged a per-app `docs/workflow/` folder as not needed.

**The hole review.** Three subagents walked the setup and repository lifecycle, the skills, and the IDs and git mechanics through this design. Their holes became the root set every skill reads, the `.` row, the Setup rule, the chain of Used by checks, numbering from git history, the duplicate check at merge approval, and the rerun's update mode. Two tests backed it. Two branches adding a question under different subheadings of one `UNDECIDED.md` merged cleanly, so the duplicate check covers questions too. `uv sync` run in one app of a uv workspace removed the other app's packages.

## Decision records to write

These are written at the end, through `record-decision`, from what the built skills do. A committed record never changes, so a record written before the design has settled would need a superseding record for each correction.

**The areas file records the layout and each area's docs folder.**

- Decides: `docs/workflow/areas.md` holds the Layout line and the rows. Skills read the row and never a fixed path or a layout. `setup-workflow` proposes the layout and the user picks, and a rerun updates it. The workflow files and the workflow block exist once, at the root. Any start folder works.
- Lost: setup once per app, a layout that skills branch on, a `docs/workflow/` folder per app, the root as the only start folder, a separate drift-check skill.
- Rests on: report `docs/research/0015-monorepo-handling.md`, the probe of 2026-12-05, the subagent review and the hole review.

**Where knowledge docs live in each layout.**

- Decides: the root `docs/` for a single area and, as setup's proposal, for one product. For independent apps, a full set per app and a root set of `decisions/`, `research/` and `UNDECIDED.md` for what binds more than one app or belongs to no app, with a root `GLOSSARY.md` once two apps share a term and a root `ARCHITECTURE.md` for the areas that are not apps. An area that is not an app uses the folder its Used by areas share, otherwise the root. Every skill reads the root set beside its row's folder. The app's folder by default, the root on the user's word. A research report has no ID.
- Lost: root docs in every layout, docs per area inside one product, a root `PROJECT.md` for independent apps, a root for what binds every app only, an ID for research reports.

**Record IDs are numbered per docs folder.**

- Decides: one series per docs folder for every ID kind. Bare IDs at the root, the area name in an app's IDs, the name of the innermost row whose path holds the folder. The next number after the highest held in git history, and numbers stay taken. Questions and assumptions keep two series. A duplicate check before the pull request and at merge approval.
- Lost: one series for the repository, a counter file, a date and topic, the work item's number, the highest number in the folder today, one series for questions and assumptions.

**D-0003, edited by hand.** Its Decision names fixed root paths such as `docs/PROJECT.md`. The edit keeps the set of docs and replaces the paths with the docs folder of the area's row. `record-decision` changes only the front matter of a committed record, so it is edited by hand once, by the owner or by an agent with the owner's permission of 2026-12-05, which the commit notes.

Not a record: the Used by cell, the Setup cell, unique area names, scopes read from the rows and the list command per area. Each shapes one file or template and is cheap to change, so it fails the bar of `record-decision`.

## Work list

Records and docs of this repository, each through the skill that writes it unless it says otherwise:

- [ ] `docs/UNDECIDED.md`: remove Q-16, and add the Codex sandbox and the project plugin points under "Open" as open questions
- [ ] `docs/decisions/`: the records under "Decision records to write", once the skills are built
- [ ] `docs/decisions/0003-knowledge-docs-of-a-consuming-repository.md`: replace the fixed root paths, by hand
- [ ] `docs/GLOSSARY.md`: the Area entry gains the short name, the docs folder and the Used by cell, and drops "Not a commit scope"; add "layout" if the skills use the word
- [x] `docs/experiments/harness-tests.md`: the probe and the Codex run

The `setup-workflow` skill and its templates:

- [ ] `skills/setup-workflow/SKILL.md`: propose the layout from whether the areas import each other and let the user pick, give an app with areas inside it and each product folder a row of its own, add a `.` row when the repository has more than one row, confirm each area name and say it is hard to change, propose the docs folder, Used by and Setup cells, write Setup commands that run from the worktree root
- [ ] `skills/setup-workflow/SKILL.md`, rerun: find the earlier install, work out the rows again, show each drift for the user to confirm, put each manifest folder the user declines as an area on the "Not areas" line, write only `docs/workflow/` and the label of a new area, propose scope lines for a `docs/conventions/git.md` with a hand-written Scope table, list docs in the wrong folder for the skills that write them
- [ ] `skills/setup-workflow/SKILL.md`, description: trigger on a layout change and on drift
- [ ] The duplicate check command, above the table in `templates/workflow/areas.md`: fetch the target, compare every ID kind, skip `research/`, compare a slice against the work branch and the target branch; run it before the pull request and at merge approval
- [ ] `templates/workflow/areas.md`: the Layout line with its values, the Used by and Setup columns beside the existing ones, the rules under "How a skill finds the folder", no `none` in the Docs cell, the `.` row, the `root` name of the `.` row, the "Not areas" line
- [ ] `templates/workflow/git.md`, Worktrees: run the Setup cell from the worktree root after a worktree is made
- [ ] `templates/workflow/tracker.md`: several area labels, a list command per area, labels marked for one area
- [ ] `templates/conventions/git.md`: scopes read from the rows of `areas.md`
- [ ] `templates/agents-block.md`: the path rule and the pointer to the row, in place of fixed paths, keeping the pointer to the root's `decisions/`, `research/`, `UNDECIDED.md` and `GLOSSARY.md`, which every agent reads beside its row's folder; the rule for a missing `PROJECT.md` checks the row's docs folder, and skips it when that folder is the root `docs/` and another row names a folder of its own
- [ ] `AGENTS.md`: the block copied from the changed template

The stash "path conventions in skills, paused on Q-16", which is earlier work that waited for this design:

- [ ] Apply the stash and rewrite its path rule. It says `docs/` paths start at the repository root, which is wrong for an app's own docs folder; the rule in "How a skill finds the folder" replaces it.
- [ ] Keep its "Path wording in a skill" group in `docs/experiments/harness-tests.md`; the group "A docs folder named per area" sits further down so both apply.

The skills that read or write a knowledge doc, with their templates and references. Each reads its row's docs folder plus the root set:

- [ ] `record-decision`: the folder from the row, the root-or-app default, the ID with the area name, the number from git history with the lookup on file names under "IDs", a record as a draft until it is on the target branch, the superseding fields for a moved record, the `supersedes` placeholder
- [ ] `research`: the folder from the row and the root-or-app default; a report is cited by its path, which never changes
- [ ] `update-undecided`: check and update it for monorepos. The folder from the row and the root-or-app default; in the lookup, the row's docs folder, the area part of the pattern as required, and the glob pathspec for an app's file, as tested under "IDs". The root lookup from git history is done
- [ ] `update-project`: the area's docs folder, and use case IDs with the area name, numbered from git history
- [ ] `update-glossary`: the area's docs folder, and the root `GLOSSARY.md` once two apps share a term
- [ ] `write-architecture`: the area's docs folder, reading the code under every row whose Docs cell names that folder
- [ ] `describe-project`: read the area's docs, ask which app when none is named, change the root README through `write-repo-readme` when it adds an app, tag its hand-offs with the area
- [ ] `interview-me`: read the area's docs, tag its hand-offs with the area
- [ ] `coding-principles`: the rules that a change runs the checks of its Used by chain, and that a change adding or removing an import between areas updates the Used by cell in the same pull request. The skill states the rules; running the checks waits for the implement, review and ship skills, under "Left out"

Last:

- [ ] Rerun the probe cases against the real skills in both harnesses
- [ ] Test on `opus` how the changed skills behave and how much they ask of the agent, with the cases no run covers yet: nested areas, a mixed repository, a work item across two areas, the checks of the Used by chain, two apps wanting one name, an app added later, a layout change on a rerun, a session after compaction, a folder change mid-session, the Codex sandbox, the layout setup proposes from manifests other than `package.json`, `pnpm` Setup in a workspace, the number lookup under GNU tools on Linux and in a Codex session, an ID added only in a merge's conflict resolution, and a root `UNDECIDED.md` that held bare IDs before a monorepo conversion
- [ ] `docs/ARCHITECTURE.md`: rewrite the rows the changes touch
- [ ] `docs/workflow/` and `docs/conventions/git.md` of this repository: bring them in line with the new templates
- [ ] `docs/how-it-works.md`: write it from how the built skills work, with the layouts, the tables and the walkthrough of this file, and link it from `README.md`
- [ ] Move the tests recorded only here into a file in `docs/experiments/`: the `uv sync` tests, the lookup timing on 2,001 commits, the glob pathspec tests and the merge of two questions in one `UNDECIDED.md`
- [ ] Delete this file
