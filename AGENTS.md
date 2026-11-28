# AGENTS.md

## Goal

Agent skills for an engineering workflow, installed into other repositories: brainstorm and shape work, implement, review, and ship.

This is version 2, designed from an empty tree because version 1 grew too complex.

## Guardrails

- **Put every skill in `skills/<name>/`.** That folder is the product. To use a skill in this repository, link it: `.agents/skills/<name>` → `../../skills/<name>`.
- **Run the `writing` skill before writing or editing any Markdown file.**
- **Format every Markdown file you change with `npx --yes prettier@3 --write <file>`.**
- **Use only mechanisms that both Claude Code and Codex have.** The skills must run under both.
- **Design without the earlier versions.** Tags `v1-final` and `v2-baseline` hold them; read them only when the owner asks.

## Docs

The block at the end of this file is what `setup-workflow` writes into a consuming repository, and this repository uses it too. In it, the user is the owner. Change the block only in `skills/setup-workflow/templates/agents-block.md`, then copy its Project docs section here. Its Workflow section arrives when `setup-workflow` runs here. This prints nothing when the copy matches:

```bash
diff <(sed -n '/^## Project docs/,/workflow:end/p' skills/setup-workflow/templates/agents-block.md) <(sed -n '/^## Project docs/,/workflow:end/p' AGENTS.md)
```

These docs exist only in this repository:

- `docs/design-notes.md`: the owner's working draft of the design. Build on an item only when it says **Decided**; ask the owner about any other.
- `docs/experiments/harness-tests.md`: what was tested in Claude Code and Codex. Read it before relying on a harness behaviour.
- `docs/agent-failure-modes.md`: how coding agents go wrong in everyday use. Read it when designing a skill's guardrails.

<!-- workflow:start -->

## Project docs

Settled means the user confirmed it. Change a settled file only through the skill that writes it. When `docs/PROJECT.md` is missing, the project is not described yet: ask the user, and suggest running `describe-project`.

- `docs/PROJECT.md`: settled. Read it before proposing a work item or changing scope.
- `docs/GLOSSARY.md`: settled. Read it before writing a doc or naming anything, and use its terms in place of the words in their Avoid lists.
- `docs/decisions/`: an Accepted record is settled, a Proposed one is not. Read the records before changing what one covers.
- `docs/UNDECIDED.md`: open questions and working assumptions. Read it before building on a choice; build on an open question only after the user decides it.
- `docs/ARCHITECTURE.md`: true to the commit it names. Read it to find where something lives, and before changing how the code is structured.
- `docs/research/`: sourced reports on outside facts, evidence rather than decisions. Read the report on a topic before researching it again.

<!-- workflow:end -->
