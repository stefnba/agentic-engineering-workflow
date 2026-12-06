---
status: "{{Accepted | Proposed}}"
date: "{{YYYY-MM-DD}}" # the day the record was written
supersedes: "{{D-NNNN or D-area-NNNN}}" # delete this line when the record supersedes none
---

<!-- Fill every section; delete these comments as you fill. Remove a section only when it has nothing to say. -->

# D-{{NNNN, or area-NNNN outside the root docs/}}: {{TITLE}}

## Context

<!-- The problem and the forces at play, in two to four sentences. State each fact in full, with who showed it and when; the guardrails in SKILL.md list the only links a record may hold. -->

## Decision

<!-- The choice, stated as a fact in the present tense, and what it binds: the files, settings, commands or process steps it governs, and what it rules out, no wider than the user or a source stated it. A Decision that could apply to any repository is too vague to check. Example: Orders are stored in Postgres through `src/orders/repo.ts`; no other module opens a database connection. When it was found in code, cite the evidence as [path:symbol] or a commit. -->

## Alternatives

<!-- Each real alternative the user or a source named, and why it lost. When no source gave the reason, write "Reason not recorded." -->

## Consequences

<!-- Only the gains and costs, the cost of changing this later included, that the user or a source named, with who said it and when, such as "The owner said on 2026-11-28 that every stored amount would need migrating." When none was named, say so. -->

## Revisit if

<!-- The observable conditions that would reopen this decision, one bullet each, such as "more than four developers share the backlog". -->
