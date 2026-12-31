---
name: update-project
description: Use when the user says "add a use case", "add a non-goal", "that is out of scope", "update the roadmap" or "change who this is for", when another skill hands over a settled problem, user, use case, constraint, non-goal or roadmap change, or when a `PROJECT.md` no longer matches what the user says the project is for.
---

# Update the project description

`PROJECT.md` in the area's docs folder says what the project is, who it is for, what it must stay within and where it is heading, as the user settled it.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Write only `PROJECT.md` in the area's docs folder, and in another app's docs folder for a point the user says binds that app too.** List any other point that binds several apps in the report, naming the apps it may bind, so the user can say which of them it binds.

**Write a point only when the user decided it or the code shows a user can already do it.** Run `update-undecided` with the area and each point the user left assumed or open, and list it in the report, never in the file. `PROJECT.md` is settled, so a reader takes every line in it as decided.

**Keep out of `PROJECT.md` anything someone could close:** a task, a bug, acceptance criteria, an estimate, an owner, a date, a status, a checkbox or an issue number. Return it as a candidate work item instead. Work lives in the tracker; a file that tracks it goes stale every week and turns into a second backlog.

**Keep out of `PROJECT.md` how the system is built:** its parts, stack, libraries, stores, endpoints and data flow. A line that a code change could make false belongs in the area's `ARCHITECTURE.md`, which `write-architecture` keeps true to the code.

**Write a constraint only when it comes from outside the code**, such as a customer, a law, a budget or a platform the project must run on. A technology the team chose is a candidate decision for `record-decision`, not a constraint.

**Write no secret and no private data, such as a token or a customer's email address: everything in a docs folder must be safe to publish.**

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Sort each point

**Run the `find-area` skill, and pass it the area the caller named in its hand-off when it named one.** It gives the area and its docs folder, or stops the work.

**Open `PROJECT.md`, `GLOSSARY.md` and `UNDECIDED.md` in the area's docs folder and in the root `docs/` when they exist, the heading of each record in both `decisions/` folders, and the title of each report in both `research/` folders, with a file read in this run.** Read them also when an earlier turn of the session did: a list of file names is not a read, and a compacted session keeps only the names.

**Sort each point you were given:**

- **Work item:** someone could close it. Skip it, and return it as a candidate work item.
- **Elsewhere:** how the code is built goes to `write-architecture`, a technology the team chose and the reason for a hard-to-reverse choice to `record-decision`, and a term's meaning to `update-glossary`. Skip it, and name where it belongs.
- **New:** a problem, user, use case, constraint, non-goal or roadmap theme not in the file.
- **Same:** already in the file with the same meaning. Skip it.
- **Conflict:** contradicts a line in the file, such as a non-goal the user now wants as a use case.

**Ask the user to settle each conflict and each new point without a confirmed answer**, one numbered question per point, with the exact line you would write. Points from a confirmed interview summary need no second yes.

**Show each non-goal and constraint with its reason in the line, and ask for the reason when the user gave none.** A reason you suggested becomes the user's only when they pick it by name. An answer to another question, such as which apps, picks none.

**Ask also when the user worded the point themself and no caller confirmed it, and write nothing before the user confirms the exact line.** A general yes, such as "go ahead as you propose", covers only the text you showed, and only when you showed one version of it: when you offered options, ask which one before you write.

Done when each of those files was read in this run, and every new or conflicting point has a confirmed line or the user dropped it.

### 2. Write the lines

**When the docs folder is the root `docs/` and another row of `docs/workflow/areas.md` names a docs folder of its own, the root has no `PROJECT.md`: write nothing, and ask the user which app each point belongs to.** A root `PROJECT.md` would describe no product.

**When a read of the exact path of `PROJECT.md` fails, fill `templates/PROJECT.md` into it, and delete its comments as you fill.**

**Write one use case per thing a user can achieve, with the next free ID after the highest one the file has ever held.** A file in any docs folder but the root `docs/` carries, in each ID, the name of the innermost row whose path holds that folder, such as `UC-rca-2`. A screen, an endpoint or a step is part of a use case, not one of its own. A removed use case leaves the file, so the file alone can hide the highest number, and a reused ID breaks the work items and decision records that cite it.

**Take the number only from the `check-record-ids` skill: ask it for the next `use-case` ID in the docs folder of the `PROJECT.md` you write, which is another app's folder for that app's copy, and write the ID it gives as it is.** It reads the history of this branch and of the target branch, plus the folder as it stands, so deleted, moved and uncommitted use cases count. When it returns a `STOP:` line, number nothing and tell the user its reason.

**Write the roadmap as themes, at most about three each under Now, Next and Later, with no items under a theme.** A theme may name its milestone, so its detail stays in the tracker.

**Give each non-goal and each constraint the reason the user gave or picked.** A non-goal without a reason gets reopened by the next reader.

**Edit a conflicting line in place.** Git keeps its history.

Done when each confirmed point has exactly one line, and the file holds nothing someone could close.

### 3. Report

**List each point as added, changed or skipped.** Give the reason for each skip: same, the file it belongs in, a work item, or the apps a point may bind.

**List the candidate work items separately, numbered**, so the caller can pass them on, or the user can add the ones they want with the `add-backlog` command.

Done when the caller or the user has both lists.
