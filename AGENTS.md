# AGENTS.md

## Goal

Agent skills for an engineering workflow, installed into other repositories: brainstorm and shape work, implement, review, and ship.

This is version 2, designed from an empty tree because version 1 grew too complex.

## Guardrails

- **Put every skill in `skills/<name>/`.** That folder is the product. To use a skill in this repository, link it: `.agents/skills/<name>` → `../../skills/<name>`.
- **Run the `writing` skill before writing or editing any Markdown file.**
- **Format every Markdown file you change with `uvx rumdl fmt <file>`.**
- **Beyond a skill's main path, add a rule only for a failure seen in real work, and record that failure in `docs/skill-rationale/<name>.md`.** One line holds the rule, what went wrong and the date. A failure found only in a dry run, an agent's review or a debate between agents does not count: leave its case out.
- **Depend only on mechanisms that both Claude Code and Codex have.** Read `docs/decisions/0006-one-harness-neutral-skill-text.md` (D-0006) before writing or changing a skill; its Decision section lists the rules.
- **Name the file in `docs/workflow/` that holds a repository fact, never the value (D-0004).** Procedure lives in the skills, and facts live in the repository.
- **Design without the earlier versions.** They are every commit up to the tag `v2-baseline`, and `git log` and `git blame` on this branch show them too; read them only when the owner asks.

## Docs

The block at the end of this file is what `setup-workflow` writes into a consuming repository, and this repository uses it too. In it, the user is the owner. Change the block only in `skills/setup-workflow/templates/agents-block.md`, then copy the changed lines here without the template's comments. After any change to either file, run this check; it prints nothing when the block matches the template, comments aside:

```bash
b() { awk '/^<!-- workflow:start -->$/{f=1} f&&/^<!--/&&!/^<!-- workflow:(start|end) -->$/{c=1} f&&!c{print} c&&/-->/{c=0} /^<!-- workflow:end -->$/{f=0}' "$1" | cat -s; }; diff <(b skills/setup-workflow/templates/agents-block.md) <(b AGENTS.md)
```

These docs exist only in this repository:

- `docs/walkthrough.md`: how the workflow and each stage works. Read the page that covers a skill before writing or changing it. Where it differs from the design notes or `docs/how-it-works.md`, follow the walkthrough, which will replace both.
- `docs/design-notes.md`: the owner's working draft of the design. Read it before writing or changing a skill. Build on an item only when it says **Decided**; ask the owner about any other.
  - **When you move one of its items into a decision record, a project doc or a skill, delete the item from the notes in the same commit.**
- `skills/<name>/notes.md`: the design notes for one skill not written yet, with the same **Decided**, **Assumed** and **Open** states. Read it before writing that skill. In the commit that writes the skill, move what stays useful to `docs/skill-rationale/<name>.md` and delete the notes.
- `docs/skill-rationale/<name>.md`: why one skill is built as it is, with the reasons, rejected alternatives, failures seen, and Assumed and Open points. Read it, when it exists, before changing that skill. The skill wins where the two differ.
  - **Change a reason in the same commit as its rule.**
- `docs/how-it-works.md`: how the skills fit together, for users of the workflow. Describe in it only what a skill already does; a design point no skill carries yet goes to its home first.
- `docs/experiments/harness-tests.md`: what was tested in Claude Code and Codex. Read it before relying on a harness behaviour.
- `docs/agent-failure-modes.md`: how coding agents go wrong in everyday use. Read it when designing a skill's guardrails.

<!-- workflow:start -->

## Workflow

Read these before the work they cover:

- `docs/workflow/git.md` before creating a branch or a worktree for a work item.
- `docs/workflow/areas.md` and the `coding-principles` skill before running checks or opening a pull request.
- `docs/workflow/tracker.md` before creating, claiming or closing a work item.
- `docs/workflow/models.md` before spawning a subagent.
- `docs/conventions/git.md` before any commit or pull request.
- `docs/conventions/naming.md` before naming a new file or folder.

Run the `check-record-ids` skill before opening a pull request, and again when the user approves the merge.

Merge a pull request only after the user approves that merge.

## Project docs

Settled means the user confirmed it. Change a settled file only through the skill that writes it.

**Run the `find-area` skill before reading or writing a project doc.** It names your area and that area's docs folder. The files below sit in that folder.

**Read the root `docs/decisions/`, `docs/research/`, `docs/UNDECIDED.md` and, when it exists, `docs/GLOSSARY.md` beside that folder.** When that folder is the root `docs/`, it is the same folder.

**When `PROJECT.md` is missing from that docs folder, the project is not described yet:** ask the user, and suggest running `describe-project`. Skip this check when that folder is the root `docs/` and another row of `docs/workflow/areas.md` names a folder of its own.

- `PROJECT.md`: settled. Read it before proposing a work item or changing scope.
- `GLOSSARY.md`: settled. Read it before writing a doc or naming anything, and use its terms in place of the words in their Avoid lists.
- `decisions/`: an Accepted record is settled, a Proposed one is not. Read the records before changing what one covers.
- `UNDECIDED.md`: open questions and working assumptions. Read it before building on a choice; build on an open question only after the user decides it.
- `ARCHITECTURE.md`: true to the commit it names. Read it to find where something lives, and before changing how the code is structured.
- `research/`: sourced reports on outside facts, evidence rather than decisions. Read the report on a topic before researching it again.

## Answers

- **Follow the first mention of an id in each reply with what it is about, in at most seven words:** `<id> (<what it is about>)`. This holds for every id, such as a decision record, an open question, a work item or a number from your own earlier list. The user does not remember what an id stands for.
- **Check every claim before you state it, by opening the file, running the command or reading the source in this session.** What you remember is not a check.
- **Leave out a claim you could have checked and did not.**
- **End every answer that makes a claim with this line:** `Basis: <what you checked, with the file or command>. Not checked: <each claim you had no means to check, with what would settle it>.`
- **When the user asks for a summary or recap, restate the earlier points without checking them again.**
- **Before you recommend one option, look in the code for a fact that settles the choice, and give that fact as the reason.** A convention the code already follows is such a fact.
- **Give each suggestion together with the problem it fixes: what fails, or who is misled, when things stay as they are.**
- **Leave out a suggestion that fixes no such problem.**
- **When no suggestion is left, say the thing is fine as it is.**
- **Ask for each decision on its own, never for one yes that settles several.**
- **When the user questions a claim, check it again with a fresh read or run, and change it only for a fact you can name.** The user's doubt alone is not one.

<!-- workflow:end -->
