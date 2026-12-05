---
name: update-undecided
description: Use when the user says "note this as an open question", "we are assuming this for now", "that is not decided yet" or "park this", when another skill hands over points the user left assumed or open, or when a question or assumption in `docs/UNDECIDED.md` has been decided or dropped. Also use when work is about to build on a choice nobody made.
---

# Update the undecided list

`docs/UNDECIDED.md` holds each open question and each working assumption once, and nothing that is settled.

**Experimental: the format and the rules of this skill are new.** Add to your report each point that fitted no slot and each rule you could not follow as written, so the owner can change the skill.

## Guardrails

**Write only `docs/UNDECIDED.md`.**

**Write a point only as open or as assumed.** A point the user decided belongs in the file another skill writes, and a reader takes everything in this file as unsettled.

**Fill each slot only with what the user or a source said.** Write `not given` in a slot nobody answered, and list it in the report. An invented cost or an invented option reads exactly like a real one.

**Keep out anything work could close:** a task, a bug, a missing test. Return it as a candidate work item instead. This file holds what waits on a decision.

**Leave every change uncommitted.** The user reviews the diff first.

## Process

### 1. Sort each point

**Read `docs/UNDECIDED.md`, and sort each point you were given:**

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

Done when every new or changed point has a confirmed line, and every decided point has a named home or "none".

### 2. Write the lines

**When `docs/UNDECIDED.md` is missing, start it from `templates/UNDECIDED.md` in this skill's folder, and delete its comments.**

**Write an open question in this shape, under "Open questions":**

```markdown
- **Q-3: Which payment provider sends the reminders?** Options: the provider that takes the payments, or a separate mail service. Settles it: the price list of both for 10,000 mails a month. Blocks: payment reminders.
```

**Write a working assumption in this shape, under "Working assumptions":**

```markdown
- **A-2: Amounts are stored in euros only.** Why: every customer so far pays in euros. Cost to change: migrate every stored amount and add a currency to each invoice.
```

The content of both examples is invented.

**Give each line the next number of its kind, after the highest one the file has ever held.** Questions (`Q-n`) and assumptions (`A-n`) are two series. A decided or dropped point leaves the file, so the file alone can hide the highest number, and a reused number breaks the code and work items that cite it. Run this in a POSIX shell, with the target branch that `docs/workflow/git.md` names in place of `<target-branch>`, and with `A` in place of `Q` for assumptions:

```bash
git rev-parse -q --verify <target-branch> >/dev/null && [ "$(git rev-parse --is-shallow-repository)" = false ] && { git log -p --format= HEAD <target-branch> -- docs/UNDECIDED.md; cat docs/UNDECIDED.md 2>/dev/null; } | grep -oE '\*\*Q-[0-9]+:' | grep -oE '[0-9]+:' | tr -d : | sort -n | tail -1 || echo STOP
```

It reads the history of the branch and of the target branch, plus the file as it stands, so a number added but not committed counts too.

- **A number:** give the new line that number plus 1.
- **No output:** the file has held no ID of that kind; start at 1.
- **`STOP`:** the target branch is missing locally or the clone is shallow, so the history is incomplete. Number nothing, and tell the user, suggesting `git fetch origin <target-branch>:<target-branch>` or `git fetch --unshallow`.

**When a question becomes an assumption, remove the question and write the assumption with a new number, ending in "Was Q-3."** A reader who follows an old cite then finds it.

**Keep each point on one line.** A search for any word in it then returns the whole point.

**Group a section under topic subheadings once it holds more than about 15 lines.**

**Write "None." under a section that holds no line.**

Done when each confirmed point has exactly one line, and no decided or dropped point has one.

### 3. Report

**List each point as added, changed, removed or skipped, with its ID**, so a caller can cite it, with the reason for a skip and, for a decided point, the skill that writes its home.

**List separately:** each slot written as `not given`, each candidate work item, and each point or rule that did not fit this skill.

Done when the caller or the user has both lists.
