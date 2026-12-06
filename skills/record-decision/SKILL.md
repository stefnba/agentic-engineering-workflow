---
name: record-decision
description: Use when the user says "record this decision", "write an ADR", "accept D-0003" or "supersede D-0003", when another skill hands over a settled or candidate decision to record, or when a choice just settled is hard to reverse, affects more than one feature, would surprise a reader of the code, and had a real alternative. Not for routine implementation choices.
---

# Record a decision

A decision that meets the bar is a numbered record in the `decisions/` folder of the area's docs folder, with a status that says whether the user accepted it.

## Path conventions

- `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- The docs folder is the one in your area's row of `docs/workflow/areas.md`. Take the area in this order: the area the caller named in its hand-off; else, when every row of that file names the same docs folder, that folder, with no question; else the innermost row whose path holds the files the work touches, when the innermost rows of all those files name the same docs folder; else ask the user.
- Write to that folder's `decisions/` by default. When the folder is not the root `docs/`, write to the root `docs/decisions/` only when the user says the decision binds more than one app, and the record names those apps. A row that names the root writes to the root. When a write to the root `docs/` is refused, write nothing elsewhere: tell the user, and suggest starting the session at the repository root.
- Read your area's docs folder and the root set: the root `docs/decisions/`, `docs/research/`, `docs/UNDECIDED.md`, and `docs/GLOSSARY.md` when it exists.
- A record in the root `docs/` keeps a bare ID (`D-0012`). A record in any other docs folder carries the name of the innermost row whose path holds that folder (`D-rca-0003`).

## Guardrails

**Write only the new record in the `decisions/` folder you chose, and the front matter of the record it supersedes, wherever that sits.** A record counts as a draft until it is on the target branch, so revise it in place on the user's feedback, and renumber it and fix its citations on that branch when `check-record-ids` finds the number taken. In a record on the target branch, change only its front matter: `status` to Accepted when the user accepts it, or the superseding fields below.

**Mark a record Accepted only when the user accepted, in this conversation, the choice as its Decision section states it.** Agents propose decisions; the user accepts them. A decision found in code, suggested by an agent, or stated more broadly than the user saw is Proposed. A general yes, such as "go ahead as you propose", accepts only the text you showed.

**Write only the alternatives, reasons and facts that the user or a source gave, each with its source.** An invented alternative fabricates a debate that never happened, and an invented reason is later read as the team's.

**State every fact the record rests on in the record itself, with who showed it and when:** "The owner reported on 2026-11-28 that agents create and remove worktrees correctly." A committed record never changes, so a link to a file that does change soon points at text that no longer says what the record claims.

**Link only to what stays put under a committed record:** another record by ID (`D-0003`, `D-rca-0003`), a use case by ID (`UC-4`, `UC-rca-2`), the files and code the Decision binds, as `path` or `[path:symbol]`, and a commit already on the target branch. Check a commit with `git merge-base --is-ancestor <commit> <target>`; a commit only on a work branch disappears when that branch is squash-merged. Cite any other file, research reports and the rest of `docs/` included, as that file at such a commit: `docs/research/0012-decision-records.md` at commit `e68e2f8`.

**Treat a working draft as no source:** an `UNDECIDED.md`, an experiment log, a plan, a work item or a chat. Write what it showed and who said it, and leave out the file.

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Test the decision against the bar

**First, open `PROJECT.md`, `GLOSSARY.md` and `UNDECIDED.md` in the area's docs folder and in the root `docs/` when they exist, the heading of each record in both `decisions/` folders, and the title of each report in both `research/` folders, with a file read in this run.** Read them also when an earlier turn of the session did: a list of file names is not a read, and a compacted session keeps only the names.

**Record it only when all four hold:** it is hard to reverse, it affects more than one feature, a reader of the code would wonder why, and a real alternative existed. Most choices fail, and declining is the usual outcome: a record nobody needs buries the ones that matter.

**Choices that tend to pass:** lock-in technology, such as a database or an auth provider; boundaries between parts and who owns which data; a deliberate deviation from the obvious path; a constraint the code cannot show, such as a compliance rule or a partner contract.

**Ask the user, in one message, for what neither the user nor a source has given yet:** the alternatives and what sank each, what the decision costs, and what would reopen it. Send it before drafting, also when the request names an alternative: what sank it is the user's to say. With no alternative, the choice was the default and fails the bar. With no cost, the trade-off has not been found; say in Consequences that none was named.

**When the bar fails, name the test that failed and where the choice belongs instead, and stop:** the doc it shapes, such as the area's `ARCHITECTURE.md`, its `GLOSSARY.md` for a choice of name or term, or a code comment beside the code it explains.

**When the user questions a record that passed, answer with the test each part of the bar passes.** Drop it only when the user's answer makes a test fail.

**When the user rejected the decision, write no record.** Report it as rejected, so the caller can list it.

Done when each of those files was read in this run, and the decision passes the bar or the user has the test it fails.

### 2. Number the record

**When the user accepts an existing Proposed record, set its `status` to Accepted and go to the report.**

**Take the next number after the highest the `decisions/` folder has ever held.** The first record is `0001`. A missing folder means no records yet; create it. A delete or a move does not free a number, so the folder alone can hide the highest one, and a reused number breaks every record and work item that cites it. Run this in a POSIX shell, with these placeholders filled:

- `<target-branch>`: the target branch that `docs/workflow/git.md` names.
- `<decisions>`: the `decisions/` folder of the area's docs folder, such as `docs/decisions/` or `apps/rca/docs/decisions/`, a path from the repository root.
- `<pathspec>`: for the root folder its exact path, `docs/decisions/`; for an app's folder `':(glob)**/decisions/*.md'`, so a record deleted before a moved app folder counts.
- `<id>`: the series, `D-` for the root folder or `D-rca-` for an app's folder.

```bash
( cd "$(git rev-parse --show-toplevel)" && git rev-parse -q --verify <target-branch> >/dev/null && [ "$(git rev-parse --is-shallow-repository)" = false ] && { git log --name-only --cc --full-history --format= HEAD <target-branch> -- <decisions>; ls <decisions> 2>/dev/null; cat <decisions>*.md 2>/dev/null; git log -p --cc --full-history --format= HEAD <target-branch> -- <pathspec>; } | sed -nE -e 's#^([^ ]*/)?([0-9]{4})-[^0-9/ ][^/ ]*\.md$#\2#p' -e 's/^[-+ ]*# <id>([0-9]{4}):.*/\1/p' | sort | tail -1 | awk 'END{printf "%04d\n", $NF+1}' ) || echo STOP
```

It reads the file names in the history of the branch and of the target branch, plus the folder as it stands, so a record not yet committed counts too. It also reads the ID in each record's heading, which carries the area name, so a record deleted before its app folder moved counts. A file name whose slug starts with a digit, such as a dated `2026-08-20-slug.md` from an earlier convention, is skipped, and the heading still counts a record such as `0004-2fa-login.md`. `--cc --full-history` make it read a record that only a merge added or removed. The root folder never moves, so its exact path is enough.

**Take the number only from this command's output, run as written.** A listing of the folder misses deleted records, and a shortened command misses the target branch or the uncommitted records. When the shell refuses the command, ask the user to allow it, and number nothing until it runs.

- **A number, such as `0008`:** the new record's number, already one above the highest the folder has held; `0001` when it has held none.
- **`STOP`:** the target branch is missing locally or the clone is shallow, so the history is incomplete. Number nothing, and tell the user, suggesting `git fetch origin <target-branch>:<target-branch>` or `git fetch --unshallow`.

Two branches can take the same number in one folder. The `check-record-ids` skill finds that before the merge, and the later branch renumbers its draft.

**Read each record in the `decisions/` folder you chose and in the root one whose title touches the same topic.** When the new decision replaces or narrows one, even in part, the new record supersedes all of it.

**Before superseding an Accepted record, quote its Decision to the user and ask whether the new decision replaces it.** When the user says no, report the conflict and write nothing.

Done when you have the number and the record it supersedes, or none.

### 3. Write the record

**Fill `templates/decision.md` into `NNNN-slug.md` in the folder you chose, and delete its comments and placeholder hints as you fill.** The slug is the title in kebab-case, and the ID is `D-` plus the same four digits, such as `D-0007`. For a record outside the root `docs/`, the ID is `D-` plus the name of the innermost row whose path holds that folder plus the digits, such as `D-rca-0007`, and the same ID heads the record.

**Set the status from what the user said:**

| The user | Status | Also |
| --- | --- | --- |
| Accepted it | Accepted | |
| Has not seen it yet | Proposed | |

**When the user left the choice assumed or open, write no record, and run `update-undecided` with the area and the point.** A record holds only what the user decided or has yet to see, so a reader can take each line at face value.

**When it supersedes a record, restate in the new record every part of the old decision still in force, and say in Context what changed.** Each topic then has one record that holds, and nobody traces a chain. Set the old record's `status` to Superseded and add `superseded_by: <the new ID>`; the new record names the old one in `supersedes`. A record in one folder may supersede one in another.

**When the user moves a decision between an app and the root, write a new record in the new folder with a new ID.** The old file stays where it is, marked Superseded and pointing to the new one, so old citations still resolve.

Done when the record exists, its Decision names what it binds, each section holds content or was removed as empty, and every link is one the guardrails allow.

### 4. Report

**Report one line per decision handed to you, recorded or not, in this shape:**

```markdown
- `apps/rca/docs/decisions/0007-postgres-for-orders.md` — D-rca-0007, Accepted; supersedes D-rca-0002
- Not recorded: three retries on payment calls — affects one feature; belongs in a code comment beside the client
```

Done when the caller or the user has, for each decision, the path, ID and status, or the test it failed.
