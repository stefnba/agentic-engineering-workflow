---
status: Accepted
date: 2026-11-29
---

# D-0004: Repository facts in docs/workflow, procedure in the skills

## Context

The skills run in many consuming repositories, and each repository has its own facts: its target branch, its check commands, its tracker labels and its models. UC-1 has the user record those facts once, for every later skill to read. D-0001 already applies this to the tracker. On 2026-11-29 a check run for the owner found no doc that states the rule for every other fact, while the skills still to come, for shaping, implementing, reviewing and shipping, will need branches, checks and labels.

## Decision

Each repository fact lives in one file in `docs/workflow/`, which `setup-workflow` writes, and the procedure lives in the skill under `skills/<name>/`. A skill names the file that holds a fact, never its value: "run the checks in `docs/workflow/areas.md`", not the command itself. No workflow documentation is copied into a consuming repository.

This rules out a fact's value written into a skill, a skill that works the value out on each run, and workflow docs or scripts copied into a consuming repository by setup.

## Alternatives

**Workflow docs and scripts copied into the consuming repository.** BMAD's setup builds a `_bmad/` folder with scripts in the project ([setup.py at e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574/skills/core-tools/bmad/scripts/setup.py)), and spec-kit's CLI copies `.specify/scripts/` and `.specify/templates/` ([`__init__.py` at f201054712](https://github.com/github/spec-kit/blob/f201054712/src/specify_cli/__init__.py)). It lost because a copy goes stale: a project's `_bmad/scripts/render_skill.py` lagged the updated skills and broke them silently ([BMAD #3209, 2026-11-16](https://github.com/bmad-code-org/BMAD-METHOD/issues/3209)). A research report of 2026-11-28 found both.

**The skill works the fact out on each run.** Elephant Goldfish's `egm-bootstrap` finds the test command from the root build manifest ([SKILL.md at 46933754e6](https://github.com/google/elephant-goldfish-model/blob/46933754e6/skills/egm-bootstrap/SKILL.md)), as the same report found. Reason not recorded, beyond UC-1, which has the user record each fact once.

## Consequences

Easier:

- A fact changes in one file, and every skill reads the new value.
- One skill text serves every consuming repository.

Harder:

- A skill cannot run before `setup-workflow` has written `docs/workflow/`. `setup-workflow` is the skill to run when another skill reports a file there missing.

No cost of changing this later was named.
