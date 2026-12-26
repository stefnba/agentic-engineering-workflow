# How the workflow works

The skills keep a repository's facts and decisions in files, so every agent reads what is settled instead of guessing. `setup-workflow` records the repository's facts once, in `docs/workflow/`. The other skills write the knowledge docs, each into the docs folder that its area's row of `docs/workflow/areas.md` names. The same skills serve a single app and a monorepo: only the rows of that file differ.

Sources: the skills under `skills/` and the tests in `docs/experiments/`.

## The files

`setup-workflow` writes the files every other skill reads:

| File | Holds |
| --- | --- |
| `docs/workflow/git.md` | The target branch, branch names, worktree steps and where a spec draft lives |
| `docs/workflow/areas.md` | The layout and one row per area |
| `docs/workflow/tracker.md` | The commands and labels of the tracker |
| `docs/workflow/models.md` | The model for each kind of work |
| `docs/conventions/` | The repository's own git and naming rules, written only when missing |
| The workflow block in `AGENTS.md` | Which file to read before which kind of work |

The knowledge docs each have one skill that writes them:

| Doc | Written by | Holds |
| --- | --- | --- |
| `PROJECT.md` | `update-project` | The problem, users, use cases, constraints and non-goals |
| `ARCHITECTURE.md` | `write-architecture` | The current shape of the code, each claim citing the code |
| `GLOSSARY.md` | `update-glossary` | One meaning per domain term |
| `decisions/` | `record-decision` | One record per decision that passes the bar |
| `UNDECIDED.md` | `update-undecided` | Open questions and working assumptions |
| `research/` | `research` | Sourced reports on outside facts |

`describe-project` writes the first set: it runs `write-architecture` when there is code, asks you to type `interview-me` for the questions, and hands each confirmed point to the skill that writes its doc.

## A first run

1. **Run `setup-workflow` at the repository root.** It reads the repository, proposes the target branch, the areas with their checks, the tracker labels and the models, and writes them once you confirm.
2. **Run `describe-project`.** It asks you to type `interview-me`, then writes the knowledge docs from the code and your answers. A point you decided lands in its doc; a point you left open lands in `UNDECIDED.md`.
3. **Keep the docs current as work goes on.** Say "record this decision" or "add this to the glossary", and the skill that owns the doc writes it and leaves the change uncommitted for you to review.

## From a work item to its spec

A work item you chose gets a spec in the steps below, and you start each one. In Claude Code you type `/write-spec 12`, in Codex `$write-spec 12`, and the other commands likewise. Each skill ends by naming the command you can type next.

| You type | What happens |
| --- | --- |
| `write-spec 12` | Claims the issue, checks for overlapping work, drafts what to build and why with you, and cuts it into slices that you confirm |
| `review-spec 12` | Optional and repeatable. Asks which angles to review, all by default. One fresh subagent per angle reviews the draft, and another checks and sorts their findings. You see how a fresh reader understood the spec and rule on each finding before it is fixed, or say `auto-fix` and get a short report of what changed. A fresh reviewer then checks only the fixes, at most twice |
| `publish-spec 12` | Approves the spec. The draft becomes the issue's title and body, each slice gets a ticket when there is more than one, and the draft is removed |

The draft is `.work/12/spec.md`, with one review file per angle in `reviews/` beside it. Both sit on the branch `spec/12`, in the worktree `.worktrees/spec-12` under the main checkout. That branch is never merged or pushed. Decision records, glossary terms and assumptions written along the way are committed on it too, and publishing carries them to the work branch.

`write-spec` also resumes a draft, drops one on your word, and reopens a published spec. It never starts `interview-me`: type that command yourself when an open question needs an interview. `publish-spec` asks before it publishes when a review is missing, skipped, unfinished or older than the draft. The published body ends with a Review section that names each angle, or reads "Not reviewed" when no review ran.

## Areas and layouts

An area is a folder built or tested on its own, such as one app. Each row of `docs/workflow/areas.md` names an area's path, checks, install command, the areas that use it, and its docs folder. The `find-area` skill takes the innermost row whose path holds the files the work touches, and gives that row's docs folder. It asks which area only when the work touches no file yet, or files whose rows name different docs folders. It stops and suggests rerunning `setup-workflow` when a touched file's nearest manifest sits in a folder that has no row and is not on the "Not areas" line, because that folder's checks would never run.

A repository with one area needs no layout. For more than one, `setup-workflow` proposes "one product" when the areas import each other, and "independent apps" when none does. You pick, and "mixed" is yours to pick.

| Layout | Example | Knowledge docs |
| --- | --- | --- |
| Single area | One app at the root | Root `docs/` |
| One product | `apps/client`, `apps/server`, `apps/shared` | Root `docs/`, one set for every area |
| Independent apps | `apps/rca`, `apps/invoicing` | A full set per app, plus a small root set |
| Mixed | Two products, each with a client and a server | Each product's docs folder, for its rows |

A client and its server share users, terms and one architecture, so they share one set of docs. Independent apps share none of these, so each keeps its own.

The rest of this section follows a repository of independent apps, `apps/rca` and `apps/invoicing`. Its `areas.md` reads:

```markdown
Layout: independent apps.

| Area      | Path             | Label            | Checks          | Run from         | Setup                                                 | Used by | Docs                   |
| --------- | ---------------- | ---------------- | --------------- | ---------------- | ----------------------------------------------------- | ------- | ---------------------- |
| root      | `.`              | `area:root`      | none            | none             | none                                                  | none    | `docs/`                |
| rca       | `apps/rca`       | `area:rca`       | `uv run pytest` | `apps/rca`       | `uv sync --locked --directory apps/rca`               | none    | `apps/rca/docs/`       |
| invoicing | `apps/invoicing` | `area:invoicing` | `pnpm test`     | `apps/invoicing` | `pnpm --dir apps/invoicing install --frozen-lockfile` | none    | `apps/invoicing/docs/` |

Not areas: none
```

The `root` row owns every file outside the other rows, such as `.github/`.

### What sits where

`docs/workflow/`, `docs/conventions/` and the workflow block exist once, at the root, in every layout: the tracker, the branches and the conventions belong to the repository. In this example the other docs split like this:

| Doc | Root `docs/` | `apps/rca/docs/` |
| --- | --- | --- |
| `decisions/`, `research/`, `UNDECIDED.md` | What binds more than one app or belongs to no app | What binds rca |
| `GLOSSARY.md` | Only once two apps share a term | rca's terms |
| `PROJECT.md` | None; the root README lists the apps | rca's |
| `ARCHITECTURE.md` | Only for areas that are not apps | rca's |

A skill writes to its row's folder, and to the root only when you say the point binds more than one app. It always reads the root `decisions/`, `research/`, `UNDECIDED.md` and `GLOSSARY.md` beside its row's folder, so an app record never contradicts a root record nobody read.

An area that is not an app, such as `packages/ui`, names the docs folder that every area using it shares, otherwise the root.

### IDs

Each docs folder numbers its own records. The root keeps bare IDs such as `D-0002`. Any other folder's IDs carry the name of the innermost row that holds the folder, such as `D-rca-0003`, `UC-rca-2` or `Q-rca-3`; in the mixed layout that is the product's row. The row name therefore goes into labels, commit scopes and IDs, and is hard to change later.

The writing skills ask `check-record-ids` for the next number in the folder they write to, so a record written to the root gets a root number. It fetches the target branch from `origin` first. It returns one above the highest number the folder has ever held, on your branch, on the target branch, or in the files as they stand. A deleted or moved record keeps its number taken, so no citation ever points at a different record. A shallow clone or a failed fetch stops the numbering, and the skill tells you why.

Two branches can still take the same number. The `check-record-ids` skill runs before the pull request and again when you approve the merge, and the later branch renumbers its draft.

### Walkthrough

1. **Open the repository at its root and run `setup-workflow`.** It proposes "independent apps", a row per app, and the names `rca` and `invoicing`.
2. **Confirm the layout and the names.** Shorten a name now, before it reaches labels and IDs.
3. **`setup-workflow` writes the root files** and creates the labels `area:rca` and `area:invoicing`. It writes nothing inside an app.
4. **Run `describe-project` for each app.** It writes `PROJECT.md`, `GLOSSARY.md` and `ARCHITECTURE.md` into `apps/rca/docs/`, and asks which app when you name none.
5. **Record a decision.** "rca caches trace queries on disk" lands in `apps/rca/docs/decisions/` as `D-rca-0003`. "All apps use strict typing" binds both apps, so it lands in the root `docs/decisions/` as `D-0002` and names them.
6. **Track work.** A work item for rca carries `area:rca`; one that touches both apps carries both labels.
7. **Add an app or change the layout later by running `setup-workflow` again.** It works out the rows from the folders and manifests, shows each drift for you to confirm, and lists each doc now in the wrong folder for the skill that writes it.

In the one-product layout, steps 4 and 5 differ: `describe-project` runs once, and every record lands in the root `docs/` with a bare ID.

A session can start at the root or inside an app's folder. Both load the root workflow block, and the skills resolve every path from the repository root. A Codex session started inside an app's folder may be refused a write to the root `docs/`; the skill then writes nothing and suggests starting at the root.

### Checks and installs

The Used by cell names the areas that import an area directly. A change runs the checks of its area and of every area up the Used by chain. A change that adds or removes an import between areas updates that cell in the same pull request.

The Setup cell holds an area's install command. It runs once per fresh worktree, from the worktree root. In a uv workspace that command is `uv sync --all-packages`, because `uv sync` for one app removes the other apps' packages from the shared environment.
