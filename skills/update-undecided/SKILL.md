---
name: update-undecided
description: Use when the user says "note this as an open question", "we are assuming this for now", "that is not decided yet" or "park this", when another skill hands over points the user left assumed or open, or when a question or assumption in an `UNDECIDED.md` has been decided or dropped. Also use when work is about to build on a choice nobody made.
---

# Update the undecided list

`UNDECIDED.md` in the area's docs folder holds each open question and each working assumption once, and nothing that is settled.

**Experimental: the format and the rules of this skill are new.** Add to your report each point that fitted no slot and each rule you could not follow as written, so the owner can change the skill.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- The docs folder is the one in your area's row of `docs/workflow/areas.md`. Take the area in this order: the area the caller named in its hand-off; else, when every row of that file names the same docs folder, that folder, with no question; else the innermost row whose path holds the files the work touches, when the innermost rows of all those files name the same docs folder; else ask the user.
- Write to that folder by default. When it is not the root `docs/`, write to the root `docs/UNDECIDED.md` only when the user says the point binds more than one app, and name those apps in the question or assumption itself, such as "Which logging library do rca and invoicing use?" A row that names the root writes to the root. When a write to the root `docs/` is refused, write nothing elsewhere: tell the user, and suggest starting the session at the repository root.
- Do not build on a point in the area's `UNDECIDED.md` or the root one as settled.
- A line in the root file keeps a bare ID (`Q-3`, `A-1`). A line in any other docs folder carries the name of the innermost row whose path holds that folder (`Q-rca-3`, `A-rca-1`).

## Guardrails

**Write only `UNDECIDED.md` in the area's docs folder, or in the root `docs/`.**

**Write a point only as open or as assumed.** A point the user decided belongs in the file another skill writes, and a reader takes everything in this file as unsettled.

**Fill each slot only with what the user or a source said.** Write `not given` in a slot nobody answered, and list it in the report. An invented cost or an invented option reads exactly like a real one.

**Keep out anything work could close:** a task, a bug, a missing test. Return it as a candidate work item instead. This file holds what waits on a decision.

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Sort each point

**First, open the area's `UNDECIDED.md` and the root one with a file read in this run, also when an earlier turn of the session read them.** A compacted session keeps their names, not their lines.

**Sort each point you were given:**

- **Decided:** the user settled it. Remove its line when the file has one, and name the skill that writes its home:

  | The point is about | Skill |
  | --- | --- |
  | What the project is for, its users, use cases or non-goals | `update-project` |
  | What a term means | `update-glossary` |
  | A choice that is hard to reverse and affects more than one feature | `record-decision` |
  | How the code is built | `write-architecture` |
  | None of these | none; say so |

- **Dropped:** the user no longer wants it answered. Remove its line.
- **Work item:** work could close it. Skip it, and return it as a candidate work item.
- **New:** not in the file.
- **Same:** in the file with the same meaning. Skip it.
- **Changed:** in the file with another answer, another option or another state, such as a question the user answered with "you choose".

**Ask the user to settle each new or changed point without a confirmed line**, one numbered question per point, with the exact line you would write. A caller that ran an interview has already confirmed its points.

**Ask also when the user worded the point themself and no caller confirmed it, and write nothing before the user confirms the exact line.** The user's wording gives the question, and only the user can say whether its options, what settles it and what it blocks are right or `not given`. A general yes, such as "go ahead as you propose", confirms only the lines you showed, so show each line before you change it.

Done when both files were read in this run, every new or changed point has a confirmed line, and every decided point has a named home or "none".

### 2. Write the lines

**When a read of the file's exact path fails, start it from `templates/UNDECIDED.md`, and delete its comments.**

**Write an open question in this shape, under "Open questions":**

```markdown
- **Q-3: Which payment provider sends the reminders?** Options: the provider that takes the payments, or a separate mail service. Settles it: the price list of both for 10,000 mails a month. Blocks: payment reminders.
```

**Write a working assumption in this shape, under "Working assumptions":**

```markdown
- **A-2: Amounts are stored in euros only.** Why: every customer so far pays in euros. Cost to change: migrate every stored amount and add a currency to each invoice.
```

The content of both examples is invented.

**Give each line the next number of its kind, after the highest one the file has ever held.** Questions (`Q-n`) and assumptions (`A-n`) are two series. An app's file carries the area name in each ID, such as `Q-rca-3`. A decided or dropped point leaves the file, so the file alone can hide the highest number, and a reused number breaks the code and work items that cite it. Run this in a POSIX shell, with these placeholders filled:

- `<target-branch>`: the target branch that `docs/workflow/git.md` names.
- `<docs>`: the docs folder of the row, such as `docs` or `apps/rca/docs`.
- `<pathspec>`: for the root file its exact path, `docs/UNDECIDED.md`; for an app's file `':(glob)**/UNDECIDED.md'`, so history from before a moved app folder counts.
- `<id>`: the series, `Q-` for the root file or `Q-rca-` for an app's file, with `A` in place of `Q` for assumptions. For an app, the area part is required: a pattern that makes it optional also matches the root's bare IDs.

```bash
( cd "$(git rev-parse --show-toplevel)" && git rev-parse -q --verify <target-branch> >/dev/null && [ "$(git rev-parse --is-shallow-repository)" = false ] && { git log -p --cc --full-history --format= HEAD <target-branch> -- <pathspec>; cat <docs>/UNDECIDED.md 2>/dev/null; } | grep -oE '\*\*<id>[0-9]+:' | grep -oE '[0-9]+:' | tr -d : | sort -n | tail -1 | awk 'END{print $NF+1}' ) || echo STOP
```

It reads the history of the branch and of the target branch, plus the file as it stands, so a number added but not committed counts too. `--cc --full-history` make it read a line that only a merge added or removed. Do not use the glob for the root file: it also reads the example IDs in shipped templates.

**Take the number only from this command's output, run as written.** The file alone misses removed lines, and a shortened command misses the target branch or the lines not yet committed. When the shell refuses the command, ask the user to allow it, and number nothing until it runs.

- **A number:** the new line's number, already one above the highest the file has held; 1 when it has held none.
- **`STOP`:** the target branch is missing locally or the clone is shallow, so the history is incomplete. Number nothing, and tell the user, suggesting `git fetch origin <target-branch>:<target-branch>` or `git fetch --unshallow`.

**When a question becomes an assumption, remove the question and write the assumption with the next free assumption number, ending in "Was Q-3."** An app's line ends in "Was Q-rca-3." Q-3 and A-3 can both exist, so the assumption never reuses the question's number. A reader who follows an old cite then finds it.

**Keep each point on one line.** A search for any word in it then returns the whole point.

**Group a section under topic subheadings once it holds more than about 15 lines.**

**Write "None." under a section that holds no line.**

Done when each confirmed point has exactly one line, and no decided or dropped point has one.

### 3. Report

**List each point as added, changed, removed or skipped, with its ID**, so a caller can cite it, with the reason for a skip and, for a decided point, the skill that writes its home.

**List separately:** each slot written as `not given`, each candidate work item, and each point or rule that did not fit this skill.

Done when the caller or the user has both lists.
