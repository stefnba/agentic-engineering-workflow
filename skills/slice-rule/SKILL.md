---
name: slice-rule
description: Use when cutting a spec or a work item into slices, when checking such a cut, when the user asks "is this too big for one pull request" or "how should we split this", or when another skill asks for the slice rule.
---

# The slice rule

**Cut as few slices as possible and as many as necessary.** No default number exists.

## What every slice is

- **Vertical:** each behaviour in it runs end to end, through every layer it needs, never one layer alone.
- **Working:** it leaves the system working and has its own check that proves the behaviour.
- **Fitting:** one build session and one review. No figure exists for it: judge it and say why.
- **Revertable:** it is one pull request, which may hold several commits, so its merge can be undone as one unit until a later slice builds on it.

## How to reach the number

**List the behaviours the work delivers, then join behaviours into one slice while the result still meets every criterion above.** Stop when no join fits. The number of slices is what is left.

**Name the reason for each cut: the criterion a join with its neighbour would break.** Work kept as one slice has no cut: write `none, one slice`. For a cut the user asked for that no criterion gives, write `asked by the user`.

## Slices the criteria do not fit

**Flag each such slice, saying why.**

- **A refactor or migration step with no behaviour of its own** names the slice it enables and carries its own check. A refactor or migration goes expand, migrate, contract, and every state in between stays supported.
- **Work without layers**, such as docs, config or skill text, is one self-contained change with its own check.
- **Work that keeps behaviour**, such as a refactor that is the whole work item, has as its check that the existing behaviour still holds.
- **A slice git cannot undo**, such as a data migration, a changed stored format or an outside side effect, is not revertable: say what cannot be undone.
