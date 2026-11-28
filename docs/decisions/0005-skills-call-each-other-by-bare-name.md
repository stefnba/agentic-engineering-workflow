---
status: Accepted
date: 2026-11-29
---

# D-0005: Skills call each other by bare name

## Context

Several skills need the same procedure or the same rules, such as questioning the user or the format of a doc. The owner's first design draft of 2026-11-25 ruled out one skill depending on another, because plugin namespaces differ between Claude Code and Codex. The skills written since do depend on each other: `describe-project` runs `interview-me`, `write-architecture` and the skills that write each doc. A research report on cross-harness support, written for the owner on 2026-11-28, found that a flag limiting a skill to the user also blocks calls to it: in mattpocock/skills, `disable-model-invocation: true` on `grill-me` blocks the call its own body asks for ([#1052](https://github.com/mattpocock/skills/issues/1052)). On 2026-11-29 the owner accepted that the skills are modular and call each other.

## Decision

A skill may depend on invoking another skill, and it names that skill by its bare name, such as `interview-me`. Text that two skills need sits in one skill, and the other invokes it. Every skill stays callable by the model: no skill under `skills/` sets a flag that limits it to the user, because such a flag also blocks calls from other skills.

This rules out a shared folder beside the skills, a build step that copies text into them, and skills that are each self-contained.

## Alternatives

**Self-contained skills that call no other skill.** The owner's first draft of 2026-11-25 chose this, because plugin namespaces differ between the harnesses. Reason it lost: not recorded, beyond the skills written since needing each other.

**A shared folder beside the skills, or a build step that copies text into them.** A research report on knowledge across skills, written for the owner on 2026-11-28, found that no reference repository lets a skill reach a hand-edited shared folder after a folder-by-folder install, and found installs that lost or missed shared files: [elephant-goldfish-model #150](https://github.com/google/elephant-goldfish-model/issues/150), [BMAD #3244](https://github.com/bmad-code-org/BMAD-METHOD/issues/3244) and [mattpocock/skills #1458](https://github.com/mattpocock/skills/issues/1458).

## Consequences

Easier:

- Each rule or format has one owning skill, so no copy of it drifts.

Harder:

- A skill fails when a skill it calls is not installed, as the report on knowledge across skills found in [mattpocock/skills #475](https://github.com/mattpocock/skills/issues/475) and [#1319](https://github.com/mattpocock/skills/issues/1319).
- A bare name can resolve to a harness built-in instead: in mattpocock/skills, `implement` calls `code-review`, which Claude Code resolves to its own review ([#1215](https://github.com/mattpocock/skills/issues/1215)), as the report on cross-harness support found. Whether the skill names share a unique prefix is still open.
- With no flag limiting a skill to the user, Codex can start a skill such as `setup-workflow` without being asked. This drops the plan of the owner's first draft to prevent that.

No cost of changing this later was named.
