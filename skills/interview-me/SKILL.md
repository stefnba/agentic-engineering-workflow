---
name: interview-me
description: Use when the user wants a plan, design, idea or project questioned until nothing in it is left assumed, says "interview me", "grill me", "question me on this" or "stress-test this", or when another skill needs the user's decisions before it writes anything. Also use when a plan rests on answers nobody has given yet, even if the user did not ask to be interviewed.
---

# Interview the user

The user and you share one understanding of the topic, and every point in it is marked decided, assumed or open.

## Path conventions

- `docs/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Ask the user for decisions and look up facts yourself.** A fact sits in the repository, its history or a tool's output; a decision is a choice between options. Asking the user for a fact you could read wastes their attention.

**Name the source of every fact you state**, such as the area's `PROJECT.md`, Users, or say you could not verify it. A decision that rests on an unverified fact stays open.

**Record a point only as the user settled it.** When the user says "you choose" or "not sure", record it as assumed, with what you chose and what changing it later would cost, or as open. A question the user did not answer stays open. Never turn either into decided.

**Take each answer for the question number it names.** A reply that names no number, such as a bare "yes" to a round, accepts nothing; ask which questions it answers.

**Put every call you make yourself into the round as assumed**, so the user can reject it. A default the user never heard is one they could not reject.

**Ask the user every decision that is hard to reverse, even one that looks minor**: changing it later means migrating data, breaking users or reworking more than one feature. When the user answers such a decision with "you choose" or "not sure", restate its trade-offs once; if the user still does not decide, mark it open.

**Include the smaller option in every choice**: leave it out, or keep it as it is. Recommend it when nothing you found argues for more.

**Hold a recommendation when the user challenges it.** Say whether their point changes it and why, and change it only for a reason you can name.

**Write no file and change nothing while interviewing.** The interview ends in a summary. The caller, or the user, decides what gets written.

## Process

### 1. Read the project docs

**Find the area the topic concerns.** Read `docs/workflow/areas.md`. The area is the one the caller named in its hand-off; else, when every row names the same docs folder, that folder, with no question; else the innermost row whose path holds the files the topic touches, when the innermost rows of all those files name the same docs folder; else ask the user which area.

**Read `PROJECT.md`, `GLOSSARY.md`, `ARCHITECTURE.md`, `UNDECIDED.md`, `decisions/` and `research/` in the docs folder in your area's row, and the root set, when they exist.** The root set is the root `docs/decisions/`, `docs/research/`, `docs/UNDECIDED.md`, and `docs/GLOSSARY.md`. Check an open question in either `UNDECIDED.md` before asking it again. Use the glossary's terms in your questions. When the user uses a term in a different sense than the glossary, ask about it as a decision.

Done when you have named the area and read each of these that exists, or found that none does.

### 2. Map the decisions

**List the decisions the topic needs, each with the decisions it depends on.** When the caller gave topics, start from those. When the repository has no docs and no code, start from these: the problem, who it is for, the core use cases, the constraints, what done means and what is out of scope.

**Leave out a decision the repository or the conversation already settles, and one whose answer would not change the outcome.** Settle such a minor point yourself and mark it assumed. A decision that is hard to reverse is never minor.

**Note each idea outside the topic as out of scope**, instead of mapping it.

Done when every decision on the list either has its prerequisites named or has none.

### 3. Ask in rounds

**Ask three to five decisions whose prerequisites are settled, in one message, then wait for the answers.** Ask fewer only when fewer are askable. A decision that depends on one still open belongs in a later round.

**Put a contradiction first**, quoting both sides, when an answer conflicts with the repository or an earlier answer. Then pick the decisions whose answers unblock the most others.

**Before sending a round, look up the facts its questions need**, in a fresh context window when one is available and directly otherwise. Move a question whose fact is still missing to the next round.

**Number each question, say why its answer matters, and for a choice between options give your recommended answer, worded so "yes" accepts it.** End the round with how to reply. The example shows the format; its content is invented:

```markdown
❓ **Q1. Does the first release send the invoices itself?**
Finance staff send each invoice by hand today (`PROJECT.md`, Users). Sending adds an email provider and a retry rule to every invoice run.

- A. Build the invoice only, and leave sending to finance staff
- B. Build and send from the start

➡️ Recommended: A, because no user named so far asked for sending. Yes?

❓ **Q2. …**

Reply by number, such as "Q1 yes, Q2 B, Q3 not sure".
```

**When neither the repository nor the conversation points to an answer, ask an open question with no recommendation**, such as "What problem does this solve, and for whom?" A recommendation there is a guess the user will wave through.

**After each round, mark every answer decided, assumed or open, and recompute which decisions are now askable.** An answer can add decisions to the map or remove some. When an answer changes an earlier one or brings new facts, mark again every decision that depended on it.

**Ask an unanswered question again in the next round, under its number.**

**Challenge a vague answer, or one that names a solution instead of a need, once in the next round**: ask what it must achieve, or what breaks without it. It stays open until the user answers.

**Mark a decision open, naming its blocker, when it depends on a decision the user left open.** It cannot be asked in this interview.

**When the user says "stop", "done" or "enough", mark every decision not yet asked open**, with "not asked" as its blocker, and go to the summary.

Done when no decision on the map is askable and every decision has a mark.

### 4. Hand back the summary

**Send the summary in this shape and ask the user to confirm it.** The content of the example is invented:

```markdown
**Decided**

- Q1 `billing` Sending invoices in the first release — build only; finance staff keep sending by hand
- Q2 `billing` Storage — the customer's existing Postgres; record candidate

**Assumed**

- Q4 `billing` Currency — euros only; a second currency means migrating every stored amount
- Q5 `billing` Log format — plain text; switching later means changing one writer

**Open**

- Q6 `billing` Which payment provider — blocks payment reminders
- Q7 `billing` Reminder schedule — blocked by Q6

**Out of scope**

- `billing` A customer portal — came up in Q3
```

**List the assumed points hardest to reverse first**, so the user checks those before the rest.

**Tag a decided point "record candidate" when it is hard to reverse, affects more than one feature and had a real alternative.** `record-decision` makes the final call; an untagged point needs no record.

**Tag every point in the summary with its area**, such as `rca`, so the skill that records it writes to the right docs folder. A point the user says binds more than one app carries the names of those apps.

**When the user corrects the summary, change it and ask again.** When the correction brings new facts or changes the goal, go back to mapping the decisions.

Done when the user confirms the summary. Hand it to the caller, or, when the user started the interview, ask what to do with it.
