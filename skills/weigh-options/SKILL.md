---
name: weigh-options
description: Use before a reply recommends one of two or more options, when the user asks "what do you recommend", "which is better", "should we do X or Y" or "what are the options", or when a reply leaves the user a choice to make. Also use when the user says a recommendation was overwhelming or hard to compare. Not for a small choice where no failure follows from either option, or for the questions of an `interview-me` round.
---

# Weigh options

Lay out each decision so the user can compare its options at a glance and pick one.

## When to skip the layout

**Answer in one or two sentences that name your pick when you can name no failure that follows from either option**, such as the name of a file.

**Name the Accepted record in the area's or the root `decisions/` folder that covers a decision instead of weighing it again.**

## The layout

**Open with one line on what the decisions share**, such as the failure they all guard against. Leave it out for a single decision.

**Give each decision these parts, in order:**

1. A bold numbered heading that names the decision, then the pick: `**1. Where sessions live: A, Postgres**`. The number lets the user refer to it.
2. A bold `Why it matters:` line naming a concrete failure, or who is misled, while the decision stays open. When an open question in the area's or the root `UNDECIDED.md` covers the decision, name its id here. When you can name no failure, answer this decision as "When to skip the layout" says.
3. A table with the columns Option and Verdict. Letter the options from A, with the recommended option first. Its verdict is `**Recommended:**` and the reason it wins. Start every other verdict with the fact that makes that option lose here, such as "Each instance counts on its own", never with what the option does well.
4. Bullets, one sentence each and at most three: the recommended option's largest cost, whether it can be undone and what undoing it costs, then any condition that would flip the pick, written as `If <fact>, pick B instead.` Leave out how to build, configure, log or redact the option.

**Name a document or file in plain text instead of linking it.** A link anywhere in the layout pulls the reader away from the comparison.

**Cite a web source only inside the cell whose verdict rests on it**, by its name, linked or not, such as "per the Express docs". Put no link anywhere else in the reply.

**Write nothing between one decision and the next beyond its parts.**

**Put advice that spans the decisions in one paragraph of at most two sentences after the last one.** It says only the order of the decisions or how one depends on another, never what to configure, log or redact.

**End with how to answer, one letter per decision**, such as "Reply with a letter per decision, like 1A, 2B." Put any question for a fact or a preference just before this line. Ask for each decision on its own, never for one yes that settles all of them.

## The options

**List two or three options**, and never invent one to fill the table. When there are more, keep the strongest and name the dropped ones in one line under the table.

**List leaving things as they are in every table, even when the user named only two options.** It counts toward the three. Unless it is recommended, its verdict is the failure from `Why it matters:`.

**Word each option the way its best advocate would.**

**Check each claim in the layout in this session, by opening the file, running the command or reading the source.** What you remember is not a check. Mark any claim you could not check with "(unchecked)", whether it stands in a cell, the `Why it matters:` line or a bullet. A table cell has no room to hedge, so a guess there reads as a finding.

**Write a failure you did not see happen as a prediction**, such as "clients would retry at once".

**Before you weigh a choice, look in the code for a fact that settles it.** A convention the code already follows is such a fact. The language or framework alone is not: when no code uses either option yet, the choice is a matter of taste.

**Recommend exactly one option when the choice turns on a fact.** When the fact is about the world only the user can see, such as who calls a service, recommend for the likelier case and ask for the fact.

**When the choice is a matter of taste and every option meets every stated requirement, give no recommendation.** Say so in the `Why it matters:` line, leave the pick out of the heading, keep the options in the order they came, let each verdict name a concrete cost that option brings to this code or to whoever uses the result, such as a mapping layer, and ask who uses the result, not which option the team prefers. Keep the bullets, and let them say what changing the choice later costs.

## Example

```markdown
Both decisions decide whether the server can protect itself from clients that retry too often.

**1. Where the retry limit lives: A, shared config file**

**Why it matters:** only the client knows the limit, so the server cannot reject a client that retries too often.

| Option | Verdict |
| --- | --- |
| A. One entry in the shared config file | **Recommended:** both services read one value, so one edit changes both |
| B. Leave it hard-coded in the client | The server cannot reject a client that retries too often |

- A costs one config read at server start, and reverting it is a one-line change.
- If no client outside this repository calls the server, pick B instead.

**2. How the server answers a client over the limit: A, status 429**

**Why it matters:** the server answers with a 500 today, so clients would retry at once and add load.

| Option | Verdict |
| --- | --- |
| A. Status 429 with a Retry-After header | **Recommended:** clients that follow HTTP wait the stated time on their own, per RFC 6585 |
| B. Status 503 | Tells monitoring the whole server is down, so one noisy client would page on-call |
| C. Leave the 500 as it is | Clients would retry at once and add load |

- A changes the status that clients see, and reverting it is a one-line change.
- If a client treats every 4xx as final and never retries, pick B instead.

Reply with a letter per decision, like 1A, 2B.
```
