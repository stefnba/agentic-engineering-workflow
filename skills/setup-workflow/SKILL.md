---
name: setup-workflow
description: Use when a repository has no `docs/workflow/` folder, when another workflow skill reports a file in it missing or incomplete, or when the user says "set up the workflow", "install the workflow here" or "rerun setup". Also use when the target branch, a check command, the layout of a monorepo, the tracker labels or the models for the workflow change, and when the repository drifted from `docs/workflow/areas.md` (an app or package added or removed, a stale area row, or an import between areas that its Used by cell lacks).
---

# Set up the workflow

The repository has a `docs/workflow/` folder that holds the facts the workflow skills read, a `docs/conventions/` folder that holds its own git and naming rules, and both instruction files point to them and to the project docs that `describe-project` writes.

## Path conventions

- `templates/` and `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, `AGENTS.md`, `CLAUDE.md` and `.gitignore` start at the repository root that `git rev-parse --show-toplevel` prints in "Check the prerequisites", not the current directory.

## Guardrails

**Write only these:** the files in `docs/workflow/`, the files the next rule allows in `docs/conventions/`, the workflow block in `AGENTS.md`, the import line in `CLAUDE.md`, the lines `/.worktrees/` and `**/research/.work/` in `.gitignore`, the label of each new area, and the priorities that `references/rerun.md` copies. Every other line of those files belongs to the user. Write nothing inside an app, and no knowledge doc: a doc in the wrong folder is reported, and the skill that writes it moves it.

**In `docs/conventions/`, create a missing file and leave an existing one as it is.** An existing file holds the user's rules, which outlive the workflow. Report a conflict with `docs/workflow/` instead of editing it. The one exception is the hand-written Scope table of `docs/conventions/git.md` on a rerun, which the seed step covers.

**Record a value only when you observed it or the user confirmed it.** Every later skill runs the commands and uses the models in `docs/workflow/` as written, so a guessed value fails far from here. Write a gap as `TODO: <question for the user>`. In a table cell, write `TODO` alone and put the question in the report.

**Write nothing and create no label before the user answers yes in the confirm step.** Labels are visible to everyone with access to the repository.

**Delete an existing label only in the step "Ask about existing labels", and only a label the user named there.** Deleting a label removes it from every issue and pull request that carries it, and cannot be undone.

**Commit only after the user has looked at the written files and said yes in the step "Commit after the review".** The user judges the files themselves, not a paste of them in chat. Push only as that step says.

## Process

**Report each step in the shape of its example:** a bold heading, then one bullet per item, written as `item — value`, with at most one clause of reason. The examples are the format; the values in them are invented. Questions and next steps are plain sentences.

**State each fact once in a message, in one fact per bullet.** A bullet that chains facts with semicolons, or that repeats a fact from an earlier block, makes the user read the message twice to find what to check.

**Name where a value came from only when it is a guess, a fallback or a choice between sources**, such as checks taken from a manifest because CI runs none. Leave command output, such as an HTTP error body, out of the message.

### 1. Check the prerequisites

**Run these from the folder the user named, or the current folder, and keep the output:**

```bash
git rev-parse --show-toplevel
git remote get-url origin
git symbolic-ref --short refs/remotes/origin/HEAD
gh auth status
```

**Run every later command of this skill from the repository root that the first command printed.** `git check-ignore` and `git ls-files` answer for the current folder, so from an app's folder they miss the root `.gitignore` line and every file outside that folder.

**If `git symbolic-ref` fails, read the default branch from `git remote show origin`.** It fails in a fresh clone or a repository created by `gh repo create --push`; say in the default branch line which command gave the value.

**Open the first message the user sees with the Prerequisites block, with no sentence before it and every line of the example below on every run, whatever the outcome**, each with the value found. The git repository line is `❌` when `git rev-parse` fails. The remote line is `❌` when there is no remote or it is not on GitHub. A check that could not run because an earlier one failed is still `❌`, with the reason it could not run. A line whose fallback gave the value is `✅`.

```markdown
**Prerequisites**

- ✅ Git repository — root at `/home/dana/billing`
- ✅ Remote — `origin` → `git@github.com:acme/billing.git`
- ✅ Default branch — `main`, from `git remote show origin` because `git symbolic-ref` failed
- ✅ GitHub CLI — `gh` logged in as `dana-k`

All pass. Reading what is already in the repository.
```

**If any line is `❌`, stop and write nothing.** Say why the workflow needs it: work items are GitHub issues, and status is read from issues and pull requests. Then print the commands that fix it, in the order they must run, and leave running them to the user.

| Failure | Commands to print |
| --- | --- |
| Not a git repository | `git init`, `git add -A`, `git commit -m "Initial commit"`, then the commands of the next failure that applies |
| `gh` not logged in | `gh auth login` |
| No remote, and no repository on GitHub yet | `gh repo create <name> --private --source=. --remote=origin --push` |
| No remote, and the repository exists on GitHub | `git remote add origin <url>`, then `git push -u origin <branch>` |
| Remote not on GitHub | None. Say that only GitHub issues are supported as a tracker so far. |

**Close a stop with "Then rerun `setup-workflow`."**

Done when every line is `✅`, or the user has the report and the commands.

### 2. Read the repository

**Read each item below, in this order, and send nothing in this step.** The findings fill the confirm message, so each fact reaches the user once. `absent` is the normal value on a first run, not a failure.

- **`docs/workflow/`:** present means a rerun. Read its files and offer their values as the proposal in the confirm step. On a rerun, read `references/rerun.md` now, before the next item: it adds items to read and bullets to the confirm message.
- **`docs/conventions/`:** name each file. Note each fact that a `docs/workflow/` file would also state, such as a branch name for workflow work or a worktree path.
- **`AGENTS.md` and `CLAUDE.md`:** which exist, whether `AGENTS.md` holds the workflow markers, and whether `CLAUDE.md` holds `@AGENTS.md`. Also name each line outside the markers, in either file, that tells an agent when to read a file the workflow block names, because the agent then gets two pointers to one file that can disagree.
- **README:** the root README, for how the repository is built and checked.
- **Merge methods:** what `gh repo view --json mergeCommitAllowed,squashMergeAllowed` reports. It decides the Merge method line of `docs/workflow/git.md`.
- **Repository:** the user and name from the command below. Use them for the tracker line of `docs/workflow/tracker.md`, not the folder or the manifest name.

  ```bash
  gh repo view --json name,owner --jq '.owner.login + "/" + .name'
  ```

- **Issue types:** the names the query below returns. Personal accounts and organizations both have issue types. Report `none` when the query returns an empty list, and ask the user in the confirm step when it fails. confirm: this query was run only against a personal account when this skill was written.

  ```bash
  gh api graphql -F owner='{owner}' -F name='{repo}' -f query='query($owner: String!, $name: String!) { repository(owner: $owner, name: $name) { issueTypes(first: 25) { nodes { name } } } }'
  ```

- **Priority field:** whether the query below prints `Urgent`, `High`, `Medium` and `Low`. GitHub gives every account this field. When it is missing or lacks one of them, ask the user in the confirm step to add it in the account's settings, under Planning.

  ```bash
  gh api graphql -F owner='{owner}' -F name='{repo}' -f query='query($owner: String!, $name: String!) { repository(owner: $owner, name: $name) { issueFields(first: 25) { nodes { ... on IssueFieldSingleSelect { name options { name } } } } } }' --jq '.data.repository.issueFields.nodes[] | select(.name == "Priority") | .options[].name'
  ```

- **Default branch protection:** run both commands below, with the default branch in place of `<branch>`. Read the result from this table; a result it does not name falls to its last row. confirm: what the first returns for a caller without admin rights was not checked when this skill was written.

  ```bash
  gh api "repos/{owner}/{repo}/branches/<branch>/protection"
  gh api "repos/{owner}/{repo}/rules/branches/<branch>"
  ```

  | Result | Report |
  | -------------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
  | HTTP 404 "Branch not protected", and `[]` | Not protected |
  | HTTP 403 "Upgrade to GitHub Pro or make this repository public" from either call | Not protected; a private repository on a free plan cannot have protection |
  | A protection object, or a non-empty rule list | The rules it names, such as required reviews |
  | Any other failure | `unknown`; ask the user in the confirm step |

- **Layout:** check every signal below, because one repository can hold several workspaces, such as a Cargo workspace beside a Go module. Name each signal that hits and the directories it found, or say single area and name what you checked.
  1. A workspace declaration: `pnpm-workspace.yaml`, `workspaces` in the root `package.json`, `[workspace]` in `Cargo.toml`, `[tool.uv.workspace]` in `pyproject.toml`, `go.work`.
  2. A monorepo build tool at the root: `turbo.json`, `nx.json`, `lerna.json`, `rush.json`, `moon.yml`.
  3. More than one manifest below the root, at any depth, found in the output of `git ls-files` for `package.json`, `Cargo.toml`, `go.mod`, `pyproject.toml`, `build.gradle*`, `pom.xml`.
- **Areas and checks:** for each area, its path, its check commands, the directory each runs from, and the file each came from. They fill the Areas table of the confirm message. Also find the area's own docs folder, such as `apps/web/docs/`; every row names a folder, never `none`, and a single-area row names `docs/`. A check is a command that tests, lints or type-checks. Judge a script by what it runs, not by its name: a `build` script that runs only `tsc` type-checks. A type-check that writes files, such as `tsc` under a config without `noEmit`, is a build; name what it writes and ask in the confirm step whether it counts.
  - Take the commands CI runs for the area, as written in the CI configuration.
  - Put a CI command that checks several areas at once from the root, such as `npm test --workspaces` or `cargo test --workspace`, as written into the row of each area it covers, run from `.`.
  - When CI runs none, take the checking scripts of the area's manifest or task runner file, and say that CI runs none. Write each as the command that runs the script from the area's folder, such as `pnpm build` for a `build` script, and give that folder as where it runs.
  - When neither has one, the area has no checks: write `none` for its checks and for where they run.
  - Leave out a script of the root manifest that CI does not run, because it belongs to no area. Name each one left out in an `Also found` bullet of the confirm message, so the user sees it was dropped, and ask no question about it.
- **Commit style**, only when `docs/conventions/git.md` is missing: how many of the last 30 subjects of `git log --format=%s` match `type(scope): summary` or `type: summary`. The history follows the template's style when at least 80% match. With fewer than 10 commits, report it as too short to judge, such as `6 commits, too short to judge`, and use the template's style.
- **File names**, only when `docs/conventions/naming.md` is missing: the case style of the directory and file names in `git ls-files`, leaving out names a tool requires, such as `package.json`.
- **Skills:** whether any `SKILL.md` file exists in the repository outside `.agents/skills/` and `.claude/skills/`, which hold the installed workflow skills. Only then do the `<skill>` and `skills` scope rows of `templates/conventions/git.md` apply.
- **Research working files:** whether `git check-ignore -q docs/research/.work/x` reports the working folder of the `research` skill as ignored.
- **Worktrees:**
  - Whether `git check-ignore -q .worktrees/x` reports `.worktrees/` as ignored.
  - Each test, lint or type-check config whose file patterns reach `.worktrees/` and do not respect `.gitignore`, because such a tool scans every worktree's copy of the code. A pattern resolves from its config's folder, so only a config at the repository root, or one whose pattern climbs to it with `../`, can reach it. An example is a root `tsconfig.json` whose `include` is `**/*.ts` and whose `exclude` lacks `.worktrees`.
  - Each area whose type-check has no config in the area's own folder, and what the parent config it falls back to covers. For example, `tsc` in a folder without `tsconfig.json` uses the root one and so checks more than its area.

- **Area links**, only with more than one area: whether the areas import each other, read from the manifests, such as `workspace:` dependencies in `package.json`. Name each link as `user` → `used`. Name each pair of areas whose manifests declare no link either way, so the confirm step can ask. Only `package.json` was checked as a source of links when this skill was written. For any other manifest format, such as a path dependency in `Cargo.toml` or a `require` in `go.mod`, name what you read as unverified and ask about every pair of areas in the confirm step.
- **Install commands:** the lockfile each area installs from, and the install command that works from the worktree root, because a fresh worktree has no dependencies and the command runs once per worktree from its root. A command run from an area's folder can break another area's checks: in a uv workspace, `uv sync` inside one app removed the other app's packages, and `uv sync --all-packages` from the root kept both. Propose the command that installs from the lockfile without changing it, such as `npm ci`, or `pnpm install --frozen-lockfile` from the root of a pnpm workspace, because an install that rewrites the lockfile leaves a change in every worktree. confirm: `pnpm` was not tested. `none` when the area has nothing to install.

**Treat the layout as a reading the user confirms.** A vendored dependency or an examples folder trips the manifest glob.

**Propose as not an area each manifest folder that is a fixture, an example, a vendored dependency or a dev task runner, such as an `xtask` crate, also when the workspace declares it as a member.** It builds or tests nothing the product ships.

Done when each slot of the templates in `templates/workflow/` has an observed value or a named gap, and, on a rerun, every drift is named.

### 3. Confirm with the user, then end your turn

**Confirm the decisions, not the file bodies, and show no file or block in full.** Pasted text buries the values the user has to check, and the user reads the written files before the commit.

**Send one message in plain chat with these parts in order, then end your turn and wait for a yes:**

1. **Settings:** one bullet each for the target branch, the layout, the tracker repository with its issue types, or `none` with the type labels that replace them, and, when a convention file will be created, the commit style, the pull request title limit and the file-name style. Say in the target branch bullet whether it is protected, or that it waits on its question. End with one `Also found` bullet for each finding that no other line of the message states, such as a root script left out or an area without checks, and leave it out when there is none.
2. **Areas:** a table with one row per area and the columns Area, Path, Checks, Run from, Used by and Docs. When every row has the same Setup command, give it in one line under the table; otherwise add a Setup column. Put the "Not areas" line under the table too. On a rerun, add the drift bullets of `rerun.md`, In the confirm message, after the table.
3. **Writes:** one bullet per file, with its action, which is create, update, add the workflow block, add the import line or skip with the reason, and in a few words what the file will hold for this repository. Name the settings it carries, not its lines. Give `CLAUDE.md` the action that the `AGENTS.md` and `CLAUDE.md` item of the step "Read the repository" found: create when it is missing, add the import line when it lacks `@AGENTS.md`, skip when it holds it. End with the line `I write these files without committing, so you can look at them before I commit.`
4. **Labels:** the labels to create, each with its description. Compare `gh label list --limit 200` with the labels in `templates/workflow/tracker.md`, the type labels when the account has no issue types, and one `area:<name>` label per area. Take each description from the text after the label's dash in `templates/workflow/tracker.md`, with the area's path filled in for an area label, or "Work anywhere in the repository" for an area at `.`. Leave existing labels out of this message; the step "Ask about existing labels" covers them.
5. **Questions:** a numbered list, one item per gap, per row of the table below that applies, and on a rerun per question of `rerun.md`, each with your proposal. Put them last, so the user reads them right before answering, and refer to them from Settings and Areas by number, such as `pending question 1`.
6. **The closing line:** `Answer by number to change a proposal, or say yes to take them all. Proceed?` With no question, only `Proceed?`.

**A single-area repository has one row, at `.`, named after the package its manifest names, or after the folder when the manifest names none, with the docs folder `docs/` and no `root` row.** It gets no layout or rows question, and an area names question only by its row in the table below.

**Give each row below that applies its own numbered question, also when Settings or Areas already states the proposal.** The user answers questions; a proposal in Settings reads as already decided.

| Ask when | Question bullet |
| --- | --- |
| The default branch requires reviews, blocks direct pushes, requires linear history, or its protection is `unknown` | **Target branch:** whether work may merge into it, or lands on another branch such as `dev`. Otherwise the default branch is a setting. |
| More than one area | **Layout:** `one product` when the areas import each other, `independent apps` when none does, and name which areas the proposal rests on. Say that a product of its own, such as two products with a client and a server each, is `mixed`. The user picks; a wrong proposal needs only the pick, such as for a client and a server that talk over HTTP alone. In the one product layout, propose the root `docs/` for every row. In the independent apps and mixed layouts, propose for an app its own docs folder, such as `apps/rca/docs/`, and for an area that is not an app the folder that every area in its Used by cell shares, otherwise the root `docs/`. An area that is not an app and that no area uses, such as `infra/`, takes the docs folder of the one app it serves, and the root `docs/` when it serves several or none. In the mixed layout, give each product folder a row of its own, named after the product, and propose for it and every row inside it the docs folder at the product's folder, such as `crates/docs/`, even before that folder exists. |
| More than one area | **Rows:** an app with areas inside it gets a row of its own, so that the IDs of its docs name it. A product folder gets a row when the layout proposal or the repository gives it a docs folder that no other row's path holds; any other folder without a manifest gets none. Add a row for `.` named `root` with the label `area:root`; it owns every file outside the other rows. When an area's manifest sits at the repository root, such as a `pyproject.toml` at `.`, give the `root` row that area's checks, Run from and Setup too, so a change to its tests or lockfile runs them; keep the area's own row when its source has a folder of its own. |
| More than one row, or one area whose manifest names a package other than its folder | **Area names**, in one bullet: a proposed name for each area, which the user confirms or changes. With one area, propose the package name and offer the folder's name beside it, because the folder of a single-area repository is the clone's name, not the product's. With more than one row, propose the folder's name and offer a differing package name beside it. A name is unique in the repository (two apps with a `web` folder become `rca-web` and `invoicing-web`) and holds lowercase letters, digits and hyphens. Say that a later rename changes the label on old work items and every ID of that app, the commit scope included, so this is the moment to shorten it. |
| More than one area | **Used by:** each cell lists the areas that import the row's area directly, proposed from the manifests. Ask whether one imports the other, one line per pair, in the form `Used by — <a> and <b>: does one import the other?`, also when you propose an answer: for each pair with no declared link, and for every pair when the links came from a manifest other than `package.json`. In the mixed layout, ask every pair across products too, one line each, as for a pair inside a product. Say that a change runs the checks of the chain of users. |
| More than one row | **Setup:** the command from the Install commands item of the step "Read the repository", written to run from the worktree root. Ask for the command where no lockfile names one. With one row, propose the command in the line under the Areas table, not as a question of its own. |
| A manifest folder you propose as not an area | **Each such folder:** whether it is an area, or goes on the "Not areas" line, so a change under it never stops the work to rerun this skill. Say that the entry covers every folder below it. |
| Always | **Models**, in one bullet, because models cannot be observed in the repository. Propose a model for each kind of work in `templates/workflow/models.md` and each harness, from `references/model-tiers.md`. Then name every model `codex debug models` listed, so the user can pick another. |
| A conflict noted under `docs/conventions/` | **Each conflict:** which value `docs/workflow/` should hold. |
| The query for issue types failed | **Issue types:** whether the account has `Feature`, `Task` and `Bug`. |
| Fewer than 80% of at least 10 subjects match | **Commit style:** whether `docs/conventions/git.md` should describe the history's style instead. |
| The file-name style differs from `templates/conventions/naming.md` | **File-name style:** which style the file should state. |
| Checks taken from a manifest because CI runs none for the area | **Checks:** whether they count, and for a type-check that writes files, what it writes. |
| A line outside the markers points to a file the block names | **Each pointer:** whether the user deletes it. Quote the line and the block's line beside it. Leave that edit to the user; the line is theirs. |
| A config scans worktrees | **Each config:** whether to add `.worktrees` to its exclusions. When the config has no exclusion list yet, propose the tool's defaults with `.worktrees` added, because a new list replaces the defaults: for a `tsconfig.json`, `"exclude": ["node_modules", ".worktrees"]`. Name in the same bullet each area whose type-check falls back to that config, because its check then scans every worktree too, and the rest of what that config covers. Leave that edit to the user; it is outside what this skill writes. |

The comments in the example are fill rules; leave them out of the message.

```markdown
<!-- When this is the first message the user sees, the Prerequisites block opens it, every line. -->
<the Prerequisites block>

**Settings**

- Target branch — `main`, pending question 1
- Layout — one product, pending question 2
- Tracker — GitHub issues in `acme/billing`, with the types `Feature`, `Task`, `Bug`
- Pull request titles — at most 65 characters, because squash merges are allowed
- Commit style — `type(scope): summary`, the template's
- File names — the template's rules
- Also found — `pnpm -r lint` in the root `package.json` is left out, because CI does not run it
- Also found — `ui` has no checks, because its `build` script runs only `vite build`

**Areas**

<!-- One row per area. Add a Setup column only when the rows differ. -->

| Area | Path | Checks | Run from | Used by | Docs |
| --- | --- | --- | --- | --- | --- |
| `web` | `apps/web` | `pnpm --filter web test`, `pnpm --filter web lint` | `.` | none | `docs/` |
| `api` | `apps/api` | `pnpm test`, pending question 6 | `apps/api` | none | `docs/` |
| `ui` | `packages/ui` | none | none | `web` | `docs/` |
| `root` | `.` | none | none | none | `docs/` |

Every area sets up with `pnpm install --frozen-lockfile` from the root. Not areas: `tests/fixtures/`.

**Writes**

- `docs/workflow/git.md` — create: the target branch, branch names and the `.worktrees/` path
- `docs/workflow/areas.md` — create: the Areas table above
- `docs/workflow/tracker.md` — create: the tracker setting and the labels below
- `docs/workflow/models.md` — create: the models of question 8
- `docs/conventions/git.md` — skip, because it exists and is yours
- `docs/conventions/naming.md` — create: the template's file-name rules
- `AGENTS.md` — add the workflow block at the end: when to read each file above, how to find the project docs, and how to answer
- `CLAUDE.md` — create with the line `@AGENTS.md`, so Claude Code reads `AGENTS.md`
- `.gitignore` — add `/.worktrees/` and `**/research/.work/`, the working files of a research run

I write these files without committing, so you can look at them before I commit.

**Labels**

- `area:web` — Work in apps/web
- `area:root` — Work anywhere in the repository
- `needs-decision` — Waits on a decision

**Questions**

<!-- One numbered item per row of the question table that applies, also when Settings or Areas states the proposal. -->

1. Target branch — `main` requires reviews. May work merge into it, or does it land on `dev`?
2. Layout — `web` imports `ui`, by `workspace:*` in its `package.json`, so I propose one product with the root `docs/` for every area. Or are they independent apps?
3. Area names — `web`, `api`, `ui`, `root`. A later rename changes the labels on old work items and every ID of that area. Keep them?
<!-- Used by: one item per pair, naming both areas; in the mixed layout, every pair across products too. -->
4. Used by — `web` and `api` declare no link. Does one import the other?
5. Used by — `api` and `ui` declare no link. Does one import the other?
6. Checks of `api` — CI runs none. Does `pnpm test` from `apps/api/package.json` count?
7. `tests/fixtures/` — holds a `package.json` for tests. Is it an area, or does it go on the "Not areas" line?
8. Models — I propose:
   - Claude Code: `opus` for shaping and both reviews, `sonnet` for implement
   - Codex: `gpt-6.1-sol` at `high` for shaping and both reviews, `gpt-6.1-terra` at `medium` for implement

   Keep them? `codex debug models` also lists `gpt-6-sol` and `gpt-6-luna`.
9. Your glossary line — "Read `docs/GLOSSARY.md` before writing any doc" in `AGENTS.md` duplicates the block's line "Read it before writing a doc or naming anything". Will you delete yours?
10. Root `tsconfig.json` — it would type-check every worktree, and so would `ui`'s `tsc`, which falls back to it. Will you add `"exclude": ["node_modules", ".worktrees"]`? A new `exclude` replaces the default, which leaves out `node_modules`.
11. Worktree path — your `docs/conventions/git.md` names `.claude/worktrees/`. Should `docs/workflow/git.md` hold that path, or `.worktrees/`?

Answer by number to change a proposal, or say yes to take them all. Proceed?
```

Done when the message held a numbered question for each row of the table that applies, one Used by line per pair, and no file or block in full, and the user has answered yes, confirmed or corrected every setting, and answered every question.

### 4. Write `docs/workflow/`

**Fill each template in `templates/workflow/` into the file of the same name in `docs/workflow/`, and delete its comments as you fill.** A comment that survives marks an unfilled slot.

**Write the Layout line, one row per confirmed area, the `.` row named `root` when the repository has more than one row, and the "Not areas" line from the confirm step.** Every row names a docs folder; `none` is not a value, and a repository with one area has one row naming `docs/`.

**On a rerun, change only the values and texts named as a drift, and only those the user confirmed.** Take the file's values as the starting point, add each column the file lacks with the confirmed value, add each `- <Name>:` line that the template has and the file lacks, as the confirm message listed them, and keep every line the user added. Then follow "After writing `docs/workflow/`" in `references/rerun.md`.

**Add the lines `/.worktrees/` and `**/research/.work/` at the end of `.gitignore`, on a rerun too, each unless `git check-ignore` already reported its folder as ignored.** Create `.gitignore` if it is missing. Keep `research/` in the second pattern: a plain `.work/` would also ignore the spec drafts, which are committed.

Done when every file in `docs/workflow/` exists, holds no comment and no `{{...}}` marker, every `TODO` in it is one the user accepted, every row of `areas.md` holds a value in every column, and `git check-ignore -q` succeeds for `.worktrees/x` and for `docs/research/.work/x`.

### 5. Seed `docs/conventions/`

**For each template in `templates/conventions/` with no file of the same name in `docs/conventions/`, fill it and write it there.** Delete its comments as you fill. Keep the template's generic area row, which points at `docs/workflow/areas.md`, and write no row per area. Take the skills reading for the `<skill>` and `skills` rows, and the commit style, merge methods and file-name style from the confirm step.

**On a rerun, when `docs/conventions/git.md` holds a hand-written Scope table, replace only its per-area rows with the template's generic row, which points at `docs/workflow/areas.md`, and only after the user said yes in the confirm step.** The file is the user's: leave every other line of it as it is.

Done when every template in `templates/conventions/` has a file of the same name in `docs/conventions/`, each file written in this step holds no comment and no `{{...}}` marker, and no file that existed before changed, except by the Scope table rule above.

### 6. Point the instruction files to them

**Fill `templates/agents-block.md` and put it at the end of `AGENTS.md`, after a blank line, and create the file if it is missing.** Delete its comments as you fill, except the marker lines `<!-- workflow:start -->` and `<!-- workflow:end -->`: they are comments too, and a rerun finds the block by them. If the two marker lines already exist, replace what is between them where they stand, on a rerun too, so an earlier install gets the current block.

**Make `CLAUDE.md` import `AGENTS.md`.** If `CLAUDE.md` is missing, create it with the single line `@AGENTS.md`. If it exists without that line, add the line at the top.

Done when `AGENTS.md` holds exactly one pair of markers, the block names every file in `docs/workflow/` and `docs/conventions/` and every project doc in the template, holds no comment between the markers, and `CLAUDE.md` holds the line `@AGENTS.md`.

### 7. Create the tracker labels

**Create each label the user approved in the confirm step, which on a rerun includes the label of each new area** with `gh label create "<name>" --description "<description>"`, using the description shown in the confirm step. Leave the colour to `gh`.

Done when `gh label list --limit 200` shows every label named in `docs/workflow/tracker.md` and `docs/workflow/areas.md`, or the user declined it.

### 8. Ask about existing labels, then end your turn

**List every label that existed before this run and is not named in `docs/workflow/tracker.md` or `docs/workflow/areas.md`.** For each, count the issues and the pull requests that carry it:

```bash
gh issue list --label "<name>" --state all --limit 1000 --json number --jq length
gh pr list --label "<name>" --state all --limit 1000 --json number --jq length
```

**Send the list as a message of its own, then end your turn and wait for the answer.** Put nothing else in that message, on a rerun too: no line before or after it on the labels created or skipped, the files written or anything else. Those go in the report of the next step, which comes only after the answer. Propose keeping every label.

```markdown
**Existing labels**

These labels were here before the workflow. The workflow does not use them.

- `bug` — 4 issues, 0 pull requests
- `enhancement` — 0 issues, 0 pull requests
- `wontfix` — 0 issues, 0 pull requests

Deleting a label removes it from every issue and pull request that carries it, and cannot be undone. I propose keeping all of them. Which, if any, should I delete?
```

**Delete only the labels the user names in the answer**, each with `gh label delete "<name>" --yes`. Keep every label when the answer names none or is unclear.

Done when the user has answered, and `gh label list --limit 200` no longer shows each label they named and still shows every other one.

### 9. Report

**Report one bullet per path or folder, one for the labels created, and one for the existing labels: written, updated, created, deleted, kept, or skipped with the reason.** Then list every `TODO` that remains with its question, and the user's next steps: each edit the user agreed to in the confirm step that this skill does not make. On a rerun, name each knowledge doc found in the wrong folder, with the skill that writes it and moves it. When the docs folder of a row lacks `PROJECT.md`, the last next step is running `describe-project` for that area. The root `docs/` is exempt while another row names a docs folder of its own.

**Close with the review question, then end your turn and wait for the answer.**

```markdown
**Installed**

- `docs/workflow/` — written: `git.md`, `areas.md`, `tracker.md`, `models.md`
- `docs/conventions/git.md` — skipped; it exists and stays as it is
- `docs/conventions/naming.md` — written from template
- `AGENTS.md` — workflow block added at the end
- `CLAUDE.md` — created with `@AGENTS.md`
- `.gitignore` — added `/.worktrees/` and `**/research/.work/`
- Labels — created `area:web`, `area:api`, `area:ui`, `area:root`, `needs-decision`, `blocked`
- Existing labels — deleted `wontfix`, as you asked; kept `bug` and `enhancement`

**Open**

- `TODO` in `docs/workflow/models.md` — which Codex model and reasoning effort for implement?

**Yours from here**

- Add `"exclude": ["node_modules", ".worktrees"]` to the root `tsconfig.json`, as you agreed. This skill does not edit that file.
- Delete the glossary line in the Docs section of `AGENTS.md`, as you agreed. The block now points to that file.
- `docs/conventions/` is yours to edit.
- On a rerun: `apps/rca/docs/GLOSSARY.md` sits in the wrong folder for its row. Run `update-glossary`; it moves the file.
- Run `describe-project` next, so agents know what this repository is for. `docs/PROJECT.md` is missing.

Nothing is committed yet. Look over the files with `git diff` and `git status`. Commit and push them, or tell me what to change?
```

Done when the user has the report and has answered the review question.

### 10. Commit after the review

**When the user asks for a change, make it within what the guardrails let this skill write, say what changed, and ask the review question again.**

**When the user says yes, commit every file this run wrote, and only those, in one commit on the current branch.** Write the message by `docs/conventions/git.md`. When the user declines the commit, leave the files uncommitted.

**Then push the target branch, so that every work item starts from these files.** An unpushed commit ends up in the first work item's pull request, and after its squash merge the local target branch no longer fast-forwards. First run `git fetch origin` and `git log --oneline origin/<target branch>..HEAD`. When it lists a commit besides this one, name each one and ask before pushing, because the push sends them too. Push with `git push origin <target branch>`.

**When the target branch is not the default branch, run the two protection commands of the step "Read the repository" for it before pushing.** That step reads only the default branch.

**Do not push when the target branch is protected against direct pushes or its protection is `unknown`, when the current branch is not the target branch, or when the user declined the push.** Tell the user that the commit is only local and has to reach the target branch before the first work item. When a push is refused, say the same and give the error.

Done when the commit holds every file this run wrote and no other and is pushed, or the user knows that it is only local, or the user declined the commit.

## Checklist

- [ ] Every file in `docs/workflow/` has no comment and no `{{...}}` marker.
- [ ] Every check command was read from the repository and every model confirmed by the user.
- [ ] Every area name is unique, was confirmed, and the user was told a rename later changes labels and IDs.
- [ ] Every row of `docs/workflow/areas.md` has a value in every column, a docs folder other than `none`, and a Setup command that runs from the worktree root; a repository with more than one row has the `root` row.
- [ ] Every manifest folder is a row, on the "Not areas" line, or below a folder on it.
- [ ] On a rerun, the user confirmed each drift one by one, and the only files written are in `docs/workflow/`, the workflow block between the markers in `AGENTS.md`, the missing `.gitignore` lines, the confirmed Scope table, and the label of a new area.
- [ ] No file in `docs/conventions/` that existed before was changed, except by the seed step's Scope table rule.
- [ ] `AGENTS.md` has one workflow block naming every file in both folders and every project doc, and `CLAUDE.md` imports `AGENTS.md`.
- [ ] Every label in `docs/workflow/tracker.md` and `docs/workflow/areas.md` exists in the tracker, or the user declined it.
- [ ] `.gitignore` ignores `.worktrees/` and `docs/research/.work/`.
- [ ] Every deleted label was named by the user in the step "Ask about existing labels".
- [ ] Nothing was committed before the user said yes in the step "Commit after the review", and the commit is pushed or the user knows it is only local.
