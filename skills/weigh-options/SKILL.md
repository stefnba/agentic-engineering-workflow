---
name: weigh-options
description: Use before a reply recommends one of two or more options, when the user asks "what do you recommend", "which is better", "should we do X or Y" or "what are the options", or when a reply leaves the user a choice to make. Also use when the user says a recommendation was overwhelming or hard to compare. Not for a small choice where one option is plainly better and nothing breaks either way, or for the questions of an `interview-me` round, which use that skill's format.
---

# Weigh options

Lay out each decision so the user can compare its options at a glance and pick one.

## When to skip the layout

**Answer in one or two sentences when one option is plainly better and nothing breaks either way**, such as the name of a file. Name the choice you made in that sentence.

**Cite a choice that is already settled instead of weighing it again.** Before laying out a decision, look in `docs/decisions/` for an Accepted record that covers it and name that record. When an open question in `docs/UNDECIDED.md` covers it, name the question's id in the `Why it matters:` line.

## The layout

**Open with one line on what the decisions share**, such as the failure they all guard against. Leave it out for a single decision.

**Give each decision these parts, in order:**

1. A bold numbered heading that names the decision, then the pick: `**1. Where sessions live: A, Postgres**`. The number lets the user refer to it.
2. A bold `Why it matters:` line naming a concrete failure, or who is misled, while the decision stays open. When no failure comes to mind, skip the layout for this decision.
3. A table with the columns Option and Verdict. Letter the options from A, with the recommended option first. Its verdict is `**Recommended:**` and the reason it wins. Every other verdict is the fact that makes that option lose here.
4. Bullets, one sentence each and at most three: the recommended option's largest cost and whether it can be undone, then any condition that would flip the pick, written as `If <fact>, pick B instead.`

**Close with how to answer, one letter per decision**, such as "Reply with a letter per decision, like 1A, 2B." Ask for each decision on its own, never for one yes that settles all of them.

**Write nothing between one decision and the next beyond its parts.** Put advice that spans the decisions, such as the order in which to apply them, in one short paragraph after the last one, and leave out links and setup steps.

## The options

**List two or three options**, and never invent one to fill the table. When there are more, keep the strongest and name the dropped ones in one line under the table.

**List leaving things as they are as an option in every table, even when the user named only two options.** It counts toward the three, and its verdict is the failure from `Why it matters:`.

**Describe each losing option the way its best advocate would.** Then start each losing verdict with the fact that makes it lose, not with what the option does well: "Avoids X, but…", "Good for…" and "Depends on…" give no reason to pick against it.

**Mark a verdict that rests on a claim you did not check with "(unchecked)".** A table cell has no room to hedge, so a guess there reads as a finding.

**Recommend exactly one option when the choice turns on a fact.** When that fact is one only the user knows, recommend for the likelier case and end with one question asking for the fact.

**Before calling a choice a preference, look in the code for a fact that settles it.** A convention the code already follows is such a fact.

**When the choice turns on the user's preference rather than a fact, give no recommendation.** Say so, leave the pick out of the heading, and ask the question that decides it.

## Example

```markdown
**1. Where the retry limit lives: A, shared config file**

**Why it matters:** only the client knows the limit, so the server cannot reject a client that retries too often.

| Option | Verdict |
| --- | --- |
| A. One entry in the shared config file | **Recommended:** both services read one value, so one edit changes both |
| B. Leave it hard-coded in the client | The server cannot reject a client that retries too often |

- A costs one config read at server start, and reverting it is a one-line change.
- If no client outside this repository calls the server, pick B instead.

Reply A or B.
```
