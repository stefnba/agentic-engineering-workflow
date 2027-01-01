---
name: prototype
description: Use when the user asks to prototype, mock up or try out a screen, a user flow, an API, an architecture or a piece of logic before building it, or says "show me some variants" or "which layout works better", and when a question about what to build cannot be settled by talking. Not for settling structure, names or the shape of an API by talking, which is `write-design`.
---

# Prototype

The user picks an answer to one question by trying it.

## Path conventions

- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- Worktree paths in `docs/workflow/git.md` are relative to the main checkout, the first entry of `git worktree list`.

## Guardrails

**Start only after the user asked for a prototype or said yes to your offer.** Offer it with its question, then wait.

**Keep the prototype throwaway.** Write no tests, open no pull request, never merge the branch, and copy none of its code into the product.

**Use made-up data and no secrets.** The branch is pushed. Connect to nothing in production.

## Process

### 1. Agree the question

**State the one question the prototype answers, and its kind: a screen or user flow, an API or architecture, or logic.**

Done when the user has confirmed the question.

### 2. Make the branch and worktree

**Read the Prototype branch and Prototype worktree path lines of `docs/workflow/git.md`.** When the file or a line is missing, tell the user to run `setup-workflow`, and stop.

**Cut the branch from the target branch as fetched from origin, never from a work branch, whose unapproved draft would be pushed with it.** Use `git worktree add -b <branch> <worktree> <base>`; when the branch already exists, add its worktree without `-b`.

**Run the Setup cells of `docs/workflow/areas.md` for what the prototype has to run,** from the worktree root.

Done when the worktree is on the prototype branch.

### 3. Make the variants

Keep standalone files in `prototype/` at the worktree root.

**For a screen or user flow, start with three variants that differ in structure, not only in colour or wording.** Go up to five only when the further ones really differ in structure. When the app has a real page for it, put the variants on that page behind a `?variant=` switch. Else write one standalone HTML file that switches between them.

**For an API or architecture, write three to five versions in one document, each with an example of its use and its trade-offs.** End with a comparison and your recommendation. Build only the versions the user wants to try.

**For logic, make one small HTML page on which the user clicks through the cases.**

Done when you have opened or read every variant without an error.

### 4. Get the pick

**Give the user the exact command or path to look at it:** an absolute file path, or the command to run from the worktree and the address of each variant.

**Ask which one they pick, and wait.** Change or add variants as they ask.

Done when the user picked or stopped.

### 5. Keep the pick

**Commit the prototype's files by path, following `docs/conventions/git.md` when it exists, and push with `git push -u origin <branch>`.** Do this also when there is no pick. When the push fails, say why.

**Hand back the pick in words, the prototype branch name and its link on GitHub, for the spec's Constraints.** The words say what was chosen and what to keep, so the spec reads without the branch.

- **A spec draft exists** in the work item's worktree: add this to its Constraints. When the work has a `design.md` and the pick is about structure, the words go into their choice in that file instead. The branch and its link stay in Constraints, where `implement` and `ship` look for them. Commit the changed files there.
- **No spec draft yet, but its `request.md` exists** in that worktree: add this to "Later answers" there and commit the file.
- **Neither exists:** leave the result in the conversation for `write-spec`.

Keep the branch and worktree; `ship` deletes them.

Done when the branch is pushed or the user knows why not.
