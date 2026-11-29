---
status: Accepted
date: 2026-11-29
---

# D-0006: One harness-neutral skill text

## Context

Every skill must run under both Claude Code and Codex, a constraint the owner set for the project. The two harnesses name their tools differently, read different front matter keys and resolve bundled files differently.

`docs/research/0003-cross-harness-support.md` at commit `fa57665`, researched on 2026-11-28, read seven reference repositories. Five serve every harness from one skill text, and two generate a copy per harness. All seven report cross-harness problems. The skills in `skills/` were already written to the rules below when the owner confirmed them on 2026-11-29. The owner added that metadata only one harness reads must stay possible.

## Decision

Each skill has one text, in `skills/<name>/`, that both harnesses read unchanged. These rules keep it neutral:

- A skill depends only on the front matter keys `name` and `description`, in strict YAML.
- Skill text names the action, never a harness tool, and asks the user in plain chat.
- A skill asks for a subagent in prose and ships no agent definition file.
- The files a skill ships, such as its references and templates, sit inside its own folder, and no path to them uses a harness variable.

A skill may add metadata that only one harness reads, such as a further front matter key or an `agents/openai.yaml` beside its `SKILL.md`, when the skill still runs under the other harness without it.

This rules out a branch or a tool map per harness inside a skill, a generated copy per harness, agent definition files for one harness, and files shared between skills through a plugin root. The guardrail that cites this record in `AGENTS.md` carries the rules.

## Alternatives

**Harness-specific wording inside the skill.** elephant-goldfish-model, read at its `main` commit `4693375`, opens each skill with a branch per harness, maps "spawn a subagent" inline to each harness's tool name, ships agent adapters for Claude Code only, and reaches shared files through `${CLAUDE_PLUGIN_ROOT}`, per the report. The owner rejected it on 2026-11-29: how well such wording works is untested here, most reference repositories do without it, and neutral wording should not be made more complicated while it works under both harnesses.

**A generated copy per harness.** spec-kit and gsd-core generate one, per the report, which also found generators and installers that damaged files ([gsd-core #5199](https://github.com/open-gsd/gsd-core/issues/5199), [spec-kit #5002](https://github.com/github/spec-kit/issues/5002)). Reason not recorded.

## Consequences

Easier:

- One text per skill to write, review and test, with no build step and no copy that drifts.
- An install that copies a skill folder alone loses none of that skill's references and templates.

Harder:

- A skill cannot depend on what only one harness has, such as an agent definition that limits a reviewer to read-only tools, which the report found in elephant-goldfish-model.
- Metadata for one harness has no effect under the other. Codex reads only `name`, `description` and `metadata.short-description` from front matter, and takes its invocation policy from `agents/openai.yaml`, per the report. The report also found such metadata drifting between the two files in mattpocock/skills ([#1431](https://github.com/mattpocock/skills/issues/1431)).
- Neutral wording leaves the choice of tool to the model, and the owner had not yet seen it tested under both harnesses for every skill on 2026-11-29.

Changing this later: harness-specific wording would be added skill by skill. The existing text would stay valid.

## Revisit if

- Neutral wording is seen to fail under one harness, and a skill needs harness-specific wording as elephant-goldfish-model uses.
- Neutral wording costs many more tokens than harness-specific wording would.
