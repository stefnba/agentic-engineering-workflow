---
status: Accepted
date: 2026-11-29
---

# D-0005: Skills call each other by bare name

## Context

Several skills need the same procedure or the same rules, such as questioning the user or the format of a doc. The owner's first design draft of 2026-11-25 ruled out one skill depending on another, because plugin namespaces differ between Claude Code and Codex. The skills written since do depend on each other: `describe-project` runs `write-architecture` and the skills that write each doc. A research report on cross-harness support, written for the owner on 2026-11-28, found that a flag limiting a skill to the user also blocks calls to it: in mattpocock/skills, `disable-model-invocation: true` on `grill-me` blocks the call its own body asks for ([#1052](https://github.com/mattpocock/skills/issues/1052)). On 2026-11-29 the owner accepted that the skills are modular and call each other.

The owner had that report tested in this repository on 2026-11-29, on Claude Code 2.1.332 and Codex CLI 0.159.2, with three or more headless runs per case.

On Claude Code, a skill flagged with `disable-model-invocation: true` ran in 1 of 7 runs where another skill's text asked for it. In that one run the agent read the skill's file from disk and never called the skill. Claude Code refused every call the agent made for the flagged skill (8 of 8), and left it out of the skill list the model sees. The skill ran in 0 of 3 runs where the user asked for it in plain words. It ran in 3 of 3 runs where the user typed its slash command.

On Codex, `policy.allow_implicit_invocation: false` in `agents/openai.yaml` only removed the skill from that list: the skill still ran in 3 of 3 runs when another skill or the prompt named it. Codex ignored `disable-model-invocation`.

This record first banned the flag on every skill. The owner narrowed the ban on 2026-11-29, after the test, and allowed this edit to a committed record.

On 2026-12-30 `interview-me` was dropped from the example of calls above, because `describe-project` now asks the user to start it.

## Decision

A skill may depend on invoking another skill, and it names that skill by its bare name, such as `find-area`. Text that two skills need sits in one skill, and the other invokes it.

A skill under `skills/` that another skill invokes sets no flag that limits it to the user, because on Claude Code such a flag also blocks calls from other skills. A skill that no other skill invokes may set one: `disable-model-invocation: true` in its `SKILL.md` for Claude Code, and `policy.allow_implicit_invocation: false` in an `agents/openai.yaml` beside it for Codex.

This rules out a shared folder beside the skills, a build step that copies text into them, and skills that are each self-contained.

## Alternatives

**No user-only flag on any skill.** This record chose it at first. The owner rejected it on 2026-11-29: the harm the ban rested on, a blocked call from another skill, cannot reach a skill that no other skill calls.

**Self-contained skills that call no other skill.** The owner's first draft of 2026-11-25 chose this, because plugin namespaces differ between the harnesses. Reason it lost: not recorded, beyond the skills written since needing each other.

**A shared folder beside the skills, or a build step that copies text into them.** A research report on knowledge across skills, written for the owner on 2026-11-28, found that no reference repository lets a skill reach a hand-edited shared folder after a folder-by-folder install, and found installs that lost or missed shared files: [elephant-goldfish-model #150](https://github.com/google/elephant-goldfish-model/issues/150), [BMAD #3244](https://github.com/bmad-code-org/BMAD-METHOD/issues/3244) and [mattpocock/skills #1458](https://github.com/mattpocock/skills/issues/1458).

## Consequences

Easier:

- Each rule or format has one owning skill, so no copy of it drifts.
- A skill that only the user should start can be hidden from the model: under both harnesses the flagged skill is absent from the list the model sees. Whether that keeps a harness from starting it on a prompt that only matches its description was not tested.

Harder:

- A skill fails when a skill it calls is not installed, as the report on knowledge across skills found in [mattpocock/skills #475](https://github.com/mattpocock/skills/issues/475) and [#1319](https://github.com/mattpocock/skills/issues/1319).
- A bare name can resolve to a harness built-in instead: in mattpocock/skills, `implement` calls `code-review`, which Claude Code resolves to its own review ([#1215](https://github.com/mattpocock/skills/issues/1215)), as the report on cross-harness support found. Whether the skill names share a unique prefix is still open.
- A flagged skill that later gains a caller breaks on Claude Code only: the call is refused there and works on Codex. Whoever adds a call to a skill must check that skill for the flag.
- On Claude Code a flagged skill no longer starts from a request in plain words, so the user must type its slash command.
- Only Claude Code refuses a call, and an agent there can still read the skill's file from disk, as one test run did. On Codex a flagged skill still runs when a prompt or another skill names it.
- The test did not cover interactive sessions, sessions that may run shell commands, or other models.

No cost of changing this later was named.

## Revisit if

- A harness changes how the flag acts, such as Claude Code letting another skill call a flagged skill.
