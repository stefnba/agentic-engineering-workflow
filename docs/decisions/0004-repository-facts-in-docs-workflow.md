---
status: Accepted
date: 2026-12-30
---

# D-0004: Repository facts in docs/workflow, procedure in the skills

## Context

The skills run in many consuming repositories, and those differ in their target branch, check commands, labels and models. A repository needs one place to customize these, and an installed skill is not that place, because every repository gets the same skill text. UC-1 has the user record such facts once, for every later skill to read.

## Decision

`docs/workflow/` is where a consuming repository customizes the workflow. It holds the repository facts, each in one file.

A repository fact is a setting, such as a name, a path, a label or a check command, that meets both tests:

- Repositories can differ in it.
- Every skill works with any valid value of it.

One skill that reads it is enough. The names skills look a fact up by, such as a line, column or row name, stay fixed.

Everything else has another home:

| What | Home |
| --- | --- |
| Procedure, meaning rules and steps of the workflow, and settings with one fixed value | The skill, or a shared reference skill when several skills need it |
| The repository's own rules for all work, such as its commit message style | `docs/conventions/`, even when a skill reads them |
| Rules an agent needs when no skill runs | The workflow block of `AGENTS.md` |

`setup-workflow` proposes a default for each fact and writes what the user confirmed or what it observed. The repository edits the fact there. A skill names the file that holds a fact, never its value: "run the checks in `docs/workflow/areas.md`", not the command.

This rules out a fact's value written into a skill, a skill that works the value out on each run, and workflow docs or scripts copied into a consuming repository by setup.

## Alternatives

**Everything in a reference skill, with no file in the repository.** The owner rejected it on 2026-12-30: a repository should be able to customize part of the workflow, and needs a place of its own for that.

**Only settings that more than one skill reads.** Agent reviews on 2026-12-30 found that this moves a repository's own setting into a skill whenever only one skill reads it.

**Workflow docs and scripts copied into the consuming repository.** BMAD's setup builds a `_bmad/` folder with scripts in the project ([setup.py at e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574/skills/core-tools/bmad/scripts/setup.py)), and spec-kit's CLI copies `.specify/scripts/` and `.specify/templates/` ([`__init__.py` at f201054712](https://github.com/github/spec-kit/blob/f201054712/src/specify_cli/__init__.py)). It lost because a copy goes stale: a project's `_bmad/scripts/render_skill.py` lagged the updated skills and broke them silently ([BMAD #3209, 2026-11-16](https://github.com/bmad-code-org/BMAD-METHOD/issues/3209)). A research report of 2026-11-28 found both.

**The skill works the fact out on each run.** Elephant Goldfish's `egm-bootstrap` finds the test command from the root build manifest ([SKILL.md at 46933754e6](https://github.com/google/elephant-goldfish-model/blob/46933754e6/skills/egm-bootstrap/SKILL.md)), as the same report found. Reason not recorded, beyond UC-1, which has the user record each fact once.

## Consequences

Easier:

- A fact changes in one file, and every skill reads the new value.
- One skill text serves every consuming repository.
- Procedure changes with the skill, with no copy in each repository to update.

Harder:

- A skill cannot run before `setup-workflow` has written `docs/workflow/`. `setup-workflow` is the skill to run when another skill reports a file there missing.
- A repository cannot change procedure or a fixed setting by editing `docs/workflow/`.

No cost of changing this later was named.
