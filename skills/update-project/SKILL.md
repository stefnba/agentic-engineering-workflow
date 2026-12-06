---
name: update-project
description: Use when the user says "add a use case", "add a non-goal", "that is out of scope", "update the roadmap" or "change who this is for", when another skill hands over a settled problem, user, use case, constraint, non-goal or roadmap change, or when a `PROJECT.md` no longer matches what the user says the project is for.
---

# Update the project description

`PROJECT.md` in the area's docs folder says what the project is, who it is for, what it must stay within and where it is heading, as the user settled it.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- The docs folder is the one in your area's row of `docs/workflow/areas.md`. Take the area in this order: the area the caller named in its hand-off; else, when every row of that file names the same docs folder, that folder, with no question; else the innermost row whose path holds the files the work touches, when the innermost rows of all those files name the same docs folder; else ask the user.
- Write to that folder. A point that binds several apps goes into each app's `PROJECT.md` on the user's word, or is handed back to the caller.
- Read your area's docs folder and the root set: the root `docs/decisions/`, `docs/research/`, `docs/UNDECIDED.md`, and `docs/GLOSSARY.md` when it exists.
- A record in the root `docs/` keeps a bare ID (`UC-4`). A record in any other docs folder carries the name of the innermost row whose path holds that folder (`UC-rca-2`).

## Guardrails

**Write only `PROJECT.md` in the area's docs folder, and in another app's docs folder for a point the user says binds that app too.**

**Write a point only when the user decided it or the code shows a user can already do it.** Run `update-undecided` with the area and each point the user left assumed or open, and list it in the report, never in the file. `PROJECT.md` is settled, so a reader takes every line in it as decided.

**Keep out of `PROJECT.md` anything someone could close:** a task, a bug, acceptance criteria, an estimate, an owner, a date, a status, a checkbox or an issue number. Return it as a candidate work item instead. Work lives in the tracker; a file that tracks it goes stale every week and turns into a second backlog.

**Keep out of `PROJECT.md` how the system is built:** its parts, stack, libraries, stores, endpoints and data flow. A line that a code change could make false belongs in the area's `ARCHITECTURE.md`, which `write-architecture` keeps true to the code.

**Write a constraint only when it comes from outside the code**, such as a customer, a law, a budget or a platform the project must run on. A technology the team chose is a candidate decision for `record-decision`, not a constraint.

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Sort each point

**First, open `PROJECT.md`, `GLOSSARY.md` and `UNDECIDED.md` in the area's docs folder and in the root `docs/` when they exist, the heading of each record in both `decisions/` folders, and the title of each report in both `research/` folders, with a file read in this run.** Read them also when an earlier turn of the session did: a list of file names is not a read, and a compacted session keeps only the names.

**Sort each point you were given:**

- **Work item:** someone could close it. Skip it, and return it as a candidate work item.
- **Elsewhere:** how the code is built goes to `write-architecture`, a technology the team chose and the reason for a hard-to-reverse choice to `record-decision`, and a term's meaning to `update-glossary`. Skip it, and name where it belongs.
- **New:** a problem, user, use case, constraint, non-goal or roadmap theme not in the file.
- **Same:** already in the file with the same meaning. Skip it.
- **Conflict:** contradicts a line in the file, such as a non-goal the user now wants as a use case.

**Ask the user to settle each conflict and each new point without a confirmed answer**, one numbered question per point, with the exact line you would write. A caller that ran an interview has already confirmed its points.

**Ask also when the user worded the point themself and no caller confirmed it, and write nothing before the user confirms the exact line.** A general yes, such as "go ahead as you propose", confirms only the lines you showed.

Done when each of those files was read in this run, and every new or conflicting point has a confirmed line or the user dropped it.

### 2. Write the lines

**When a read of the exact path of `PROJECT.md` fails, fill `templates/PROJECT.md` into it, and delete its comments as you fill.**

**Write one use case per thing a user can achieve, with the next free ID after the highest one the file has ever held.** An app's file carries the area name in each ID, such as `UC-rca-2`. A screen, an endpoint or a step is part of a use case, not one of its own. A removed use case leaves the file, so the file alone can hide the highest number, and a reused ID breaks the work items and decision records that cite it. Run this in a POSIX shell, with these placeholders filled:

- `<target-branch>`: the target branch that `docs/workflow/git.md` names.
- `<pathspec>`: for the root file its exact path, `docs/PROJECT.md`; for an app's file `':(glob)**/PROJECT.md'`, so history from before a moved app folder counts.
- `<id>`: the series, `UC-` for the root file or `UC-rca-` for an app's file. For an app, the area part is required: a pattern that makes it optional also matches the root's bare IDs.
- `<docs>`: the docs folder of the row, such as `docs` or `apps/rca/docs`.

```bash
( cd "$(git rev-parse --show-toplevel)" && git rev-parse -q --verify <target-branch> >/dev/null && [ "$(git rev-parse --is-shallow-repository)" = false ] && { git log -p --cc --full-history --format= HEAD <target-branch> -- <pathspec>; cat <docs>/PROJECT.md 2>/dev/null; } | grep -oE '<id>[0-9]+:' | grep -oE '[0-9]+:' | tr -d : | sort -n | tail -1 | awk 'END{print $NF+1}' ) || echo STOP
```

It reads the history of the branch and of the target branch, plus the file as it stands, so a number added but not committed counts too. `--cc --full-history` make it read a line that only a merge added or removed. Do not use the glob for the root file: it also reads the example IDs in shipped templates.

**Take the number only from this command's output, run as written.** The file alone misses removed lines, and a shortened command misses the target branch or the lines not yet committed. When the shell refuses the command, ask the user to allow it, and number nothing until it runs.

- **A number:** the new use case's number, already one above the highest the file has held; 1 when it has held none.
- **`STOP`:** the target branch is missing locally or the clone is shallow, so the history is incomplete. Number nothing, and tell the user, suggesting `git fetch origin <target-branch>:<target-branch>` or `git fetch --unshallow`.

**Write the roadmap as themes, at most about three each under Now, Next and Later, with no items under a theme.** A theme may name its milestone, so its detail stays in the tracker.

**Give each non-goal and each constraint its reason.** A non-goal without a reason gets reopened by the next reader.

**Edit a conflicting line in place.** Git keeps its history.

Done when each confirmed point has exactly one line, and the file holds nothing someone could close.

### 3. Report

**List each point as added, changed or skipped.** Give the reason for each skip: same, the file it belongs in, or a work item.

**List the candidate work items separately**, so the caller or the user can create them in the tracker.

Done when the caller or the user has both lists.
