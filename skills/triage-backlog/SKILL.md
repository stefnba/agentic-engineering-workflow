---
name: triage-backlog
description: Use when the user says "triage the backlog", "what should I work on next", "which issue should I pick up" or "recommend a work item", or asks which work item to start, in a repository with `docs/workflow/tracker.md`.
---

# Triage the backlog

Recommend one work item from the backlog, checked against the code, and say why.

## Path conventions

- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Write no file and change nothing on GitHub:** claim, label, comment on and close nothing. Propose no type, priority or label either. The user picks.

## Process

### 1. Read the backlog

**Run the `track-work` skill.** Run its status script without a number, and its row that lists open work items with labels and bodies.

**Keep the items whose status is Backlog.** Pass over each that has an open blocking issue or the label `blocked` or `needs-decision`. When none is left, say why each was passed over, and stop.

Done when each open item is kept or passed over.

### 2. Order the items

**Order by the priority label first.** `docs/workflow/tracker.md` names the priority labels and their order.

**Within one priority, or without labels, judge by the roadmap and by what other work depends on the item.** Run the `find-area` skill once for each area label on the kept items, naming that area; with no area label, run it once without a name. Read the roadmap in the `PROJECT.md` of each docs folder it gives.

**Place the items with no priority label after all the labelled ones, ordered by the same judgment, and mark each `no priority`.**

Done when the kept items are in one order.

### 3. Check against the code

**Take the items from the top of the order, and stop at the first one confirmed as still needed.** Read each with the Read row, comments included, and search the code for each part of its request.

**Call an item `already built` only after you show the code that covers each part of the request.** When a part is missing, call it `partly built`; it is still needed.

**Note each item you come across that duplicates another.**

Done when one item is confirmed as still needed, or every kept item is checked.

### 4. Recommend

**Report in this shape, and leave out a line with nothing to say.** The content is invented.

```markdown
**Work on #41, send reminders for late invoices.** P1, and #48 is blocked by it.
**Code:** partly built. `src/billing/overdue.ts:12-40` finds late invoices; nothing sends a message.

**Already built:** #37, CSV export: `src/export/csv.ts:8-52` covers the download and every column it asks for.
**Duplicate:** #46 asks for the same as #41.
**Not checked:** #44, #39 (no priority).
**Passed over:** #48, blocked by #41.
```

**End by asking the user to type the `write-spec` command with the number of the item they pick.**

Done when the user has the report. An item the user then names for closing is closed through `track-work`.
