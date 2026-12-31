---
name: write-architecture
description: Use when a repository with code has no `ARCHITECTURE.md` in its docs folder, when that file no longer matches the code after a change to its structure, or when the user says "document the architecture", "map this codebase" or "how is this built". Also use when another skill asks for the architecture or for candidate decisions and terms drawn from code.
---

# Write the architecture

`ARCHITECTURE.md` in the docs folder in your area's row of `docs/workflow/areas.md` describes the current shape of the system, and every claim in it cites the code that shows it.

## Path conventions

- `templates/` and `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- Below, "the file" is each file this run writes: `ARCHITECTURE.md` in the area's docs folder, or a shared package's own, `<package>/docs/ARCHITECTURE.md`, where `<package>` is the Path of its row.
- A path written into a subagent's brief is absolute, because a subagent may resolve a relative one from its own current directory.

## Guardrails

**Write only the file.** Candidate decisions and terms go back to the caller or the user, for `record-decision` and `update-glossary`.

**Describe the code as it is.** Plans, intentions and choices the code does not show belong in decision records or in the area's `PROJECT.md`.

**Change an existing file only after the user approves the change.** Show the lines you would change, each with the cite that makes it true. When `implement` runs this skill, write the change without asking: the user reviews it in the pull request.

**Write no secret and no private data, such as a token or a customer's email address: everything in a docs folder must be safe to publish.**

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Check there is code to describe

**Run the `find-area` skill, and pass it the area the caller named in its hand-off when it named one.** It gives the area and its docs folder, or stops the work.

**When the user asks for a shared package's architecture, write only that package's own file.** Its row is the only row of this run, so take no rows from a docs folder. Create a package's own file only on such a request.

**For any other request, list every row whose Docs cell names the area's docs folder.** In one-product and single-area repositories every row names `docs/`, so the one file covers every area.

**When another row names a docs folder of its own, write the root `ARCHITECTURE.md` only for rows that name the root `docs/`**, the areas that are not apps, such as shared libraries or `infra/`. An app's file never describes them, and the root file never describes an app. When a write to the root `docs/` is refused, write nothing elsewhere: tell the user, and suggest starting the session at the repository root.

**In an area's file, leave out the inside of a row that has its own architecture file, `<Path>/docs/ARCHITECTURE.md` outside every Docs cell.** Where the area's file names that row, say what it owns and link its own file.

**Also update each row's own architecture file that `find-area` gave, when that row's code changed.** Add that row to the rows of this run, for its own file only: such a file covers its row alone.

**Run `git ls-files` from the repository root on the paths of those rows and look for source files**: files in a programming language, outside docs folders, configuration and build manifests. Keep only the files whose innermost row is one of those rows, and leave out the paths of other rows nested inside them, such as the apps under a `root` row with path `.`.

**When there are none, write nothing and stop.** Say that the architecture is written after the first end-to-end slice exists, because an empty file invites guesses.

Done when you have the source files to read, or the user knows why nothing was written.

### 2. Extract from the code

**Read `references/extract.md` and follow it.**

**When the file exists, extract only the parts that changed.** Run `git diff --name-only <commit>..HEAD`, with the commit its "Built from" line names, and extract each part holding a listed file. When the line is missing, or its commit is not in the history (`git cat-file -e <commit>^{commit}` fails), extract every part.

Done when each claim cites `[path:symbol]`, and each candidate decision names where it was seen.

### 3. Check every cite

**Open each cited path and find the symbol in it.** Drop a claim whose cite does not resolve, and list it under unconfirmed claims in the report.

**Check that each link in the file you will write points at a file that exists.**

Done when every cite and link resolves.

### 4. Write the file

**When a read of the file's exact path fails, fill `templates/ARCHITECTURE.md` into it, and delete its comments as you fill.** When it exists, get the approval the guardrail asks for, then change it.

**Set the "Built from" line to the output of `git rev-parse --short HEAD`.** An uncommitted change in a cited file makes the line false; say so in the report.

**When `implement` runs this skill, write the commit where the branch left the target branch instead, and the work item:** ``Built from commit `<sha>`, with the changes of #<number>.`` `git merge-base HEAD origin/<target branch>` prints that commit. A squash merge drops the branch's own commits, so the next run would not find them.

Done when every claim in the file carries a cite.

### 5. Test it with a fresh reader

**Give a fresh context window the file's text and three questions a new contributor would bring to this repository**, such as "which part writes an order", "where does a new field on an order go" and "what may the orders part not import". When the file exists, give it the text with your changes applied.

**Tell the window to answer from the text alone, naming the section it used or saying "not in the doc".** Leave your extraction out of its brief, so the answers show what the file alone gives.

**Check each answer against the code.** Fix the line behind a wrong answer. When the Parts table should have answered a "not in the doc" question, add the missing row. Leave out detail that only one file's code holds.

**When no fresh context window is available, skip the test and say so in the report.** You wrote the file, so your own reading of it tests nothing.

Done when each answer is checked against the code and the line behind each wrong one is fixed.

### 6. Report

**Report in this shape:**

```markdown
**Architecture** — `apps/rca/docs/ARCHITECTURE.md` written, covering `apps/rca/client` and `apps/rca/server`; 5 parts, 2 with no decision record; 2 data stores, 1 external system

**Candidate decisions**

- Orders are stored in Postgres through one repository class — `[src/orders/repository.ts:OrderRepository]`; rules out a document store

**Candidate terms**

- Settlement — names `src/billing/settlement.ts`; meaning unconfirmed

**Unconfirmed claims** — `docs/design-notes.md` says payments retry three times; no code shows it

**Not read** — `src/legacy/`; its window stopped before returning

**Fresh reader** — 2 of 3 right; it named the web part as the writer of orders, so the Parts row now names the orders part
```

Done when the caller or the user has the report.
