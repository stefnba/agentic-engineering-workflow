---
question: "What do Anthropic, OpenAI, published studies and maintained skill repositories say and do about how a skill instructs a coding agent: by outcome, by checklist, by ordered steps, or by a mix?"
researched: "2027-01-02"
versions: "Claude Code 2.1.358, Codex 0.180.0, superpowers 7.1.0, BMAD-METHOD 7.3.0"
---

# How skills instruct a coding agent: outcomes, checklists and steps

## Answer

- **Both vendors now advise a mix, chosen by the kind of work.** Judgment work gets the outcome, the constraints and a way to check the result. Ordered steps stay where the order matters or a deviation causes harm ([Anthropic prompt audit, 2026-12-22](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/prompt-audit.md), [OpenAI `skill-creator`, 2026-08-13](https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/skills/src/assets/samples/skill-creator/SKILL.md)).
- **The default moved, not the allowed forms.** In both vendors' skill guidance, outcome first became the rule during 2026, and steps became the exception. Each vendor still serves an undated page that recommends steps for skills ([Anthropic skill authoring](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices), [OpenAI Build skills](https://learn.chatgpt.com/docs/build-skills)).
- **A checklist of completion criteria and a checklist of steps are treated differently.** Anthropic's audit keeps a check against written criteria and drops a review of each step. Its undated authoring page still recommends a checklist to tick for complex tasks.
- **No current vendor page was found that fixes a skill's section headings.** Anthropic's guide of January 2026 recommends a layout. Maintained repositories share no layout either. All six mix forms.
- **The evidence for "outcomes beat steps" is thin.** One controlled study compared skills written as principles with checklist-like versions of the same skills. It found no reliable difference ([presentation granularity study, 2026-05-29](https://arxiv.org/html/2605.31408)). Another favours a compact specification over an ordered workflow, but the workflow text was also longer ([SkillAlign, 2026-09-07](https://arxiv.org/html/2609.07255v1)).
- **Removing structure has measured costs too.** Superpowers removed gates or arguments from skills and saw agents skip a design document or test-first work more often. It put both back in some form ([release notes](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/RELEASE-NOTES.md)).
- **A step that must happen is held better by code than by text.** Enforcement raised compliance in two studies, both by the authors of the tool tested. Result quality rose on some tasks and not on others ([finite-state control, 2026-11-07](https://arxiv.org/html/2611.10884v1), [SIGIL, 2026-09-29](https://arxiv.org/html/2607.27309v3)).

| Group | Default form | Ordered steps kept for | Models covered | Dates | Strength of evidence |
| --- | --- | --- | --- | --- | --- |
| Anthropic | Outcome, constraints, a check | Work where order or completeness matters; fragile operations | Claude only; strongest wording for Fable 5 and 5.1 | January to December 2026; many pages undated | Vendor advice; no test of skill layout found |
| OpenAI | Outcome, decision criteria, constraints, definition of done | Fragile operations; work where the process itself matters | GPT-5.5 to GPT-6.3 Astra; no advice on steps specific to Terra found | August and September 2026; many pages undated | Vendor advice; one internal sample on system prompts |
| Repositories | No common default | Work with dependencies, gates and releases | Superpowers names Sonnet 5 and 5.5 for some tests | July 2026 to January 2027 | Maintainers' judgment; superpowers adds small tests |
| Studies | No reliable difference between principles and checklists in one study | Not compared directly | Mostly older than the current models | May to December 2026 | Controlled, but small or indirect |
| Problem reports | Complaints about both too much and too little detail | Not applicable | Mostly Sonnet 5.5, Opus 5.5, GPT-6.2 Sol | March to December 2026 | Single reports; causes unproven |

## What does Anthropic advise, and has it changed for newer models?

**Outcomes and steps**

- The prompt audit guide lists step-by-step choreography for judgment tasks as a dated pattern. Its fix is: "State outcomes, constraints, and how to verify; keep numbered steps only where order truly matters" ([`prompt-audit.md`, section 1c, 2026-12-22](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/prompt-audit.md)). It names Opus 5.6, Fable 5.2, Sonnet 5.6 and Haiku 5.5.
- The same guide keeps exact steps "where exactly one sequence is safe (destructive commands, auth flows, compliance steps)" ([keep list, item 3](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/prompt-audit.md)).
- The skill authoring page sets the same rule: "Match the level of specificity to the task's fragility and variability" ([undated](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)).
- The Claude Code docs describe skills for actions such as deployments or commits as step-by-step instructions ([Claude Code skills, undated](https://code.claude.com/docs/en/skills)).

**Checklists and checks**

- For complex tasks, the authoring page recommends clear sequential steps. For particularly complex ones it adds a checklist that Claude copies and ticks off. Its reason is that steps prevent skipped validation ([undated](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)).
- The prompt audit keeps a check against a written "definition of done, completion criteria or rubric". It says a review of each step does not qualify ([section 1d, 2026-12-22](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/prompt-audit.md)).
- A rule that must hold every time belongs in a hook, according to the Claude Code docs ([undated](https://code.claude.com/docs/en/skills)).

**Length and sections**

- The authoring page asks for a body under 500 lines ([undated](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)). The prompt audit warns against cutting for length alone: "The harm comes from specific outdated instructions, not from volume" ([keep list, item 2, 2026-12-22](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/prompt-audit.md)).
- After compaction, Claude Code keeps only the first 5,000 tokens of each invoked skill. Its docs advise putting the most important instructions near the top ([undated](https://code.claude.com/docs/en/skills)).
- Anthropic's `skill-creator` and its skill template prescribe no body sections ([`skill-creator`, content of 2026-03-06](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/skill-creator/SKILL.md), [template](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/template/SKILL.md)).

**Differences between models**

- The Fable 5 guide says skills for earlier models "are often too prescriptive for Claude Fable 5 and can degrade output quality" ([undated](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5)). The prompt audit extends this to current Claude models, without published data.
- The Opus 5.6 and Sonnet 5.6 guides say to keep existing prompts and change them only for a behaviour you see ([Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6), [Sonnet 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-sonnet-5-6), both undated).
- The Fable 5.2 guide says the model reads "never" as absolute, and advises removing stop conditions the work does not need ([undated](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5-2)).
- The Haiku 5.5 guide adds an instruction to run a real check at low and medium effort ([undated](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-haiku-5-5)). The Opus 5 guide says verification instructions cause over-verification ([undated](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5)).
- Inferred: no single generic "check your work" line suits every Claude model, from the finding above. A named check against written criteria is the form the prompt audit keeps.

## What does OpenAI advise, and has it changed for newer models?

**Outcomes and steps**

- The `skill-creator` skill shipped in Codex 0.180.0 says: "For open-ended work, describe the outcome and relevant decision criteria." It reserves fixed sequences for "operations where deviation would cause a concrete problem" ([last changed 2026-08-13](https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/skills/src/assets/samples/skill-creator/SKILL.md)). It names no model.
- The same file says to avoid "a fixed structure, process, or number of steps when the task does not require one". It calls its layouts options, "not a required structure".
- OpenAI's blog says many skills were written as recipes, and "overly specific guidance can now hinder results where it previously helped" ([2026-09-11, GPT-6 Astra](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)). The post gives reasons and examples, but no measurement.
- The Build skills page says the opposite in one line: "Write imperative steps with explicit inputs and outputs" ([undated, describes CLI 0.176.0 and later](https://learn.chatgpt.com/docs/build-skills)).
- The prompting page says to start with the result, and to "describe a process when the process itself matters" ([undated, names GPT-6.3 Astra](https://learn.chatgpt.com/docs/prompting)).

**Definition of done and stop points**

- The Codex best practices page gives a prompt four parts by default: Goal, Context, Constraints and "Done when" ([undated, names GPT-6.3 Astra](https://learn.chatgpt.com/guides/best-practices)).
- `skill-creator` asks for a stopping condition "proportional to the risk" in workflows that retry or change external state ([2026-08-13](https://github.com/openai/codex/blob/rust-v0.180.0/codex-rs/skills/src/assets/samples/skill-creator/SKILL.md)).
- The blog warns that a required stop for review pulls GPT-6 Astra toward stopping early ([2026-09-11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)).

**What changed**

- The direction is older than GPT-6. The GPT-5.5 guide already said to avoid step-by-step guidance "unless the exact path matters" ([undated](https://developers.openai.com/api/docs/guides/latest-model/gpt-5.5)).
- The [March 2026 version](https://github.com/openai/codex/blob/59533a2c26/codex-rs/skills/src/assets/samples/skill-creator/SKILL.md) of `skill-creator` told authors to follow its steps in order, use the imperative and stay under 500 lines. The [August rewrite](https://github.com/openai/codex/pull/38384) dropped all three. The March version matches specificity to fragility, the August version to risk.

**Differences between models**

- "Guidance that helps Sol or Luna may overconstrain GPT-6 Astra", says the blog ([2026-09-11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)).
- The GPT-6.3 guide advises removing broad instructions one at a time and comparing each change on the same tasks ([undated; model released 2026-12-11](https://developers.openai.com/api/docs/guides/latest-model/gpt-6.3-astra)).
- OpenAI's only figures found are for system prompts. Leaner ones scored roughly 10–15% higher in "a sample of internal coding-agent eval runs", which OpenAI calls directional ([GPT-5.6 guide, undated](https://developers.openai.com/api/docs/guides/latest-model/gpt-5.6)).

## How do maintained skill repositories structure their skills, and what changed since July 2026?

Each repository was read at its newest commit on 2027-01-02. Some skills were read in full and others by headings only.

| Repository | Form today | Change since 2026-07-01 |
| --- | --- | --- |
| `anthropics/skills` | [`docx`](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/docx/SKILL.md) is gotchas plus "Verify the output", without numbered steps; [`mcp-builder`](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/mcp-builder/SKILL.md) keeps ordered phases | `docx` cut from 590 to 91 lines, together with a script change ([commit, 2026-07-17](https://github.com/anthropics/skills/commit/fa0fa64bdc967915dc8399e803be67759e1e62b8)) |
| `obra/superpowers` | Gates, tables and ordered phases, such as [`systematic-debugging`](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/skills/systematic-debugging/SKILL.md) | `brainstorming` lost its nine-item mandatory checklist in October, then regained ordered gates ([6.4.2 version](https://github.com/obra/superpowers/blob/v6.4.2/skills/brainstorming/SKILL.md), [release notes, 7.0.0 and 7.0.1](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/RELEASE-NOTES.md)) |
| `mattpocock/skills` | From reference only ([`tdd`](https://github.com/mattpocock/skills/blob/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/tdd/SKILL.md)) to an end state plus nine steps ([`implement-spec`](https://github.com/mattpocock/skills/blob/558baad362af1352fb24c7998d758ba15ed8d581/skills/engineering/implement-spec/SKILL.md)) | `tdd` dropped its workflow and per-cycle checklist ([changelog, 1.1.0, 2026-07-08](https://github.com/mattpocock/skills/blob/558baad362af1352fb24c7998d758ba15ed8d581/CHANGELOG.md)) |
| `BMAD-METHOD` | One outcome sentence, then ordered sections ([`build.md`](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07bc848a1f92fa28790237092cf3d260427/skills/method/bmad-agent-dev/references/build.md)) | Rebuilt as 7.0.0 ([changelog, 2026-11-29](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07bc848a1f92fa28790237092cf3d260427/CHANGELOG.md)) |
| `github/spec-kit` | Numbered outline, stop points and a "Done When" checklist ([`plan.md`](https://github.com/github/spec-kit/blob/571736d35db0f0611f2faf90bc0703f2eb632670/templates/commands/plan.md)) | No change of form found |
| `open-gsd/gsd-core` | Short command with an objective, then a long workflow of named steps ([`execute-phase`](https://github.com/open-gsd/gsd-core/blob/50f139fe4bb7a1568933830eefe8b51a7b75cb2c/gsd-core/workflows/execute-phase.md), 1,406 lines) | `plan-phase` split into two files, with its main steps kept ([commit, 2026-09-07](https://github.com/open-gsd/gsd-core/commit/8b7a0b696bbc655604be3ebe1ba4edaa8464a7e9)) |

**What their authoring guides say**

- BMAD advises: "State where the work must end, and let the model find the way." and "Number steps only when order matters." ([Write a Good Skill, 7.3.0](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07bc848a1f92fa28790237092cf3d260427/docs/toolsmith/write-a-good-skill.md)).
- Matt Pocock accepts all steps, all reference or both. Every step must end on a completion criterion ([`writing-for-agents`, last changed 2026-08-19](https://github.com/mattpocock/skills/blob/558baad362af1352fb24c7998d758ba15ed8d581/skills/productivity/writing-for-agents/SKILL.md)).
- Superpowers picks the form by the failure a test showed: "The form that bulletproofs one failure type measurably backfires on another." ([`writing-skills`, 7.1.0](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/skills/writing-skills/SKILL.md)). It says its philosophy differs from Anthropic's ([`AGENTS.md`, 7.1.0](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/AGENTS.md)).

**What the superpowers reversals showed**

- Version 6.2.0 deleted one section of the test-first skill, which weakened test-first behaviour. Its arguments then moved into a table in the skill ([release notes, 6.2.0, 2026-07-23](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/RELEASE-NOTES.md)).
- After the `brainstorming` rebuild, the agent skipped the design document in 24 of 24 runs of one scenario. With the gates back, it skipped it in 3 of 24 ([release notes, 7.0.1, 2026-10-21](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/RELEASE-NOTES.md)).
- Where the release notes name the model of a test, it is Sonnet 5 or Sonnet 5.5, both older than Sonnet 5.6 ([release notes, 6.4.2 and 7.1.0](https://github.com/obra/superpowers/blob/522986dabe61efd8bee711a6ffe30df679cf6195/RELEASE-NOTES.md)).
- Inferred: repositories mostly cut recaps, obvious advice and scripted steps, and kept order where a later stage needs an earlier one. This rests on the table above.

## What do studies measure about instruction style, length, checklists and enforced steps?

"Paired" means that the same tasks ran under each condition.

**Style**

- One study rewrote the same skills at several levels of abstraction, paired over 30 SkillsBench tasks. The high level held principles, invariants and decision rules. The low level held checklist-like operational steps ([presentation granularity study, 2026-05-29](https://arxiv.org/html/2605.31408); GPT-5.5 and DeepSeek V4-Flash).
- The checklist-like version differed from the principles by +0.7 points on GPT-5.5 and −6.7 on DeepSeek V4-Flash. Both intervals include zero. Length may differ between the versions (same study).
- A second study removed one section at a time from a skill with a procedure, examples, validation and recovery advice. No removal changed the pass rate by more than 6.9 points, too little to resolve with 12 tasks. Without the procedure, the first edit to the right file came later ([component ablation, 2026-12-08](https://arxiv.org/html/2612.12725); Haiku 4.5 and Sonnet 5 in Claude Code).
- SkillAlign gave agents the same skills in several forms, paired. A compact view held when the skill applies, actions, expected outputs, constraints and risks. It beat an ordered workflow view in all 18 reported pairings ([2026-09-07; MiniMax M2.7, a GPT Codex model and GLM-5](https://arxiv.org/html/2609.07255v1)).
- That result has limits. Single gaps were small against the noise, and the workflow view cost 2.9 units against 0.55 on SkillsBench. The checklist was part of the workflow view, not a form of its own (same study, Appendix B and C.2).
- In SkillsBench, 13 of 87 tasks got worse with a skill. The audit blames a heavy pipeline, a recipe that displaced a stronger default, or a tool the agent could not debug ([v4, 2026-06-14; includes Opus 4.7 and GPT-5.5](https://arxiv.org/html/2602.12670v4)).
- Adding one rule that names a command or path raised compliance on all 21 models tested in single answers. Changes to prose or examples alone barely did ([Agent Skill Evolution, 2026-10-04; up to Sonnet 4.5 and GPT-5.5](https://arxiv.org/html/2610.04832v1)).

**Length and number of rules**

- Skills of compact to detailed length gained 14.5 to 21.5 points in SkillsBench, and the longest class gained 0.7. The classes hold different tasks, and the longest has only five ([v4, Table 9](https://arxiv.org/html/2602.12670v4)).
- The length of a context file such as `AGENTS.md` showed no clear relation to success ([Evaluating AGENTS.md v3, 2026-09-29; Sonnet 4.5, GPT-5.2](https://arxiv.org/html/2602.11988v3)).
- Sonnet 5 met every rule in 93.8% of single answers at 10 rules, and in 23.8% at 40 rules ([Prompt Design at Scale, 2026-07-21](https://arxiv.org/html/2607.19257v1)). No agent was involved, and all rules applied to one answer, so this sets no limit for a skill.

**Following and enforcing a process**

- Agents followed 38.4% to 52.5% of process rules given as text. Runs that passed the tests did not follow them significantly more than runs that failed ([Coding Agents (Don't) Adhere, 2026-12-08; includes GPT-5.6 Luna](https://arxiv.org/html/2612.12229v1)).
- On a batch of 200 accounts, Haiku 4.5 under enforcement got 139.2 right and by the procedure. The strongest prompt got 90.9 fewer. Counting right decisions alone, the gap was small: 146.5 against 138.9 ([Executable finite-state control, 2026-11-07](https://arxiv.org/html/2611.10884v1)).
- In the same study, the same debugging steps were given to Sonnet 4.6 as a prompt or enforced by code. On hard tasks, enforcement resolved 69 of 100 against 62. On easy ones it was 87 against 86, at 1.33 times the cost (section 5.1). On the account batch, Sonnet 4.6 made 9.3 fewer right decisions under enforcement, over three seeds (section 4.2).
- Skills run as text met 26.2% to 54.0% of their requirements. The same skills compiled into code by Opus 5 met 100%. Pass rates on SkillsBench rose by 3.5 to 35.7 points, depending on the model ([SIGIL v3, 2026-09-29](https://arxiv.org/html/2607.27309v3)). The authors built the compiler they test, and the finite-state authors built their runtime.

**What was not found**

- No study was found that compares all three forms, outcome-only, checklist and ordered steps, on the same coding tasks. The closest is the principles against checklist comparison above, on SkillsBench tasks from 11 domains.

## What problems are reported with very detailed and with sparse skills?

A reporter's explanation of a cause is their claim. The one controlled test found of a skill's level of detail shows no reliable effect ([presentation granularity study, 2026-05-29](https://arxiv.org/html/2605.31408)).

**Very detailed skills**

- Steps are skipped while the output looks complete. A prescribed review ran in 16 of 19 posted reviews before, and in 0 of 20 after. Both the model (to Sonnet 5.5) and Claude Code had changed in between, and the command text had not ([claude-code #100401, 2026-10-08, open](https://github.com/anthropics/claude-code/issues/100401)).
- A skipped user prompt was reported on Sonnet 5.5. The reporter could not reproduce it in 45 headless runs ([claude-code #105883, 2026-10-29](https://github.com/anthropics/claude-code/issues/105883)).
- Detail does not prevent early stopping. A user with checklists and acceptance criteria reports that GPT-6.2 Sol does a small part and stops ([codex #63434, 2026-11-23, open](https://github.com/openai/codex/issues/63434)).
- Plans with full code left the executor no decisions ([superpowers #895, 2026-03-23](https://github.com/obra/superpowers/issues/895)). Version 6.4.2 switched to signatures, assertions and values. Plans then took a quarter of the time in the reproduced case, and 9 of 9 executed on Sonnet 5, as full-code plans did ([release, 2026-09-25](https://github.com/obra/superpowers/releases/tag/v6.4.2)).

**Sparse skills**

- A skill with no case for a layer without a test harness led the agent to skip test-first work there, without asking ([superpowers #2422, 2026-09-29, open](https://github.com/obra/superpowers/issues/2422)).
- A user says `brainstorming` 7 gives no place for failure modes or rejected approaches, so designs turn out shallow ([superpowers #2530, comment of 2026-11-28](https://github.com/obra/superpowers/issues/2530)).
- On plans, a user warns that acceptance criteria alone can pass while the approach is not the intended one ([superpowers #895, comment of 2026-08-21](https://github.com/obra/superpowers/issues/895)). This is an argument, not a measurement.
- Inferred: what was missed in these cases was specific, such as an exception or a required part of the output, from the reports above.

## Do Anthropic's migration guide, December 2026 posts and skills guide confirm its July 2026 advice?

They confirm it and add a condition, except for the older skills guide of January 2026.

- **July 2026:** Anthropic advised against overconstrained skills, "except in highly important areas". It had removed over 80% of Claude Code's system prompt for models like Opus 5 and Fable 5, "with no measurable loss on our coding evaluations" ([2026-07-24](https://claude.dev/blog/the-new-rules-of-context-engineering-for-claude-5-generation-models/)). That figure is about the system prompt, not skills.
- **Harness post:** "Avoid prescribing steps unless their order or completeness matters." It also asks for the goal, the reasons and completion criteria, and advises against intermediate quality reviews ([2026-12-08](https://claude.dev/blog/unhobbling-agent-harnesses/)).
- **Practices post:** "Claude can pick the steps if it knows the goal. A real procedure, like a release, fits better in a skill" ([2026-12-16](https://claude.dev/blog/rethinking-claude-code-best-practices/)). The line is about what to remove from `CLAUDE.md`.
- **Opus 5.6 post:** "Describe a good outcome, set up a way to score it, and leave how to get to the outcome open." ([2026-12-21](https://claude.dev/blog/getting-the-most-out-of-opus-5-6/)).
- **Migration guide:** for Fable 5.1 it advises "stating the goal and constraints over enumerating the steps", and an A/B test of the change. The Fable 5.2 section builds on that one. No advice on step lists in skills was found in the Opus, Sonnet and Haiku 5.x sections ([`model-migration.md`, 2026-12-22](https://github.com/anthropics/skills/blob/719bc4d770751e89b8937629f83a2f87bcdef070/skills/claude-api/shared/model-migration.md)).
- **Skills guide, January 2026:** it recommends a layout of Instructions with "Step 1", then Examples and Troubleshooting. It also suggests "CRITICAL" headers and repeating key points ([PDF, created 2026-01-26, pages 12 and 26](https://resources.anthropic.com/hubfs/The-Complete-Guide-to-Building-Skill-for-Claude.pdf)). The harness post advises against such emphasis. No statement was found that withdraws the PDF.

None of these sources reports a test of step-led against outcome-led skills.

## What do OpenAI's GPT-6.2 guide, its plugin skills and its pages on plans and Goal mode say or do?

- **GPT-6.2 guide (Astra and Sol):** it asks for the outcome, the decisions that need the user, and a final check against the request. It says nothing on ordered steps, checklists or skills ([undated; models released 2026-11-17](https://developers.openai.com/api/docs/guides/latest-model/gpt-6.2-astra.md)).
- **GPT-5.6 Sol guide:** it suggests the prompt sections Role, Personality, Goal, Success criteria, Constraints, Tools, Output and Stop rules. None of them holds steps ([undated](https://developers.openai.com/api/docs/guides/prompt-guidance-gpt-5p6.md)).
- **Goal mode:** a goal has an outcome, constraints and verification ([Long-running work, undated, names GPT-6.3 Astra](https://learn.chatgpt.com/docs/long-running-work.md)).
- **Execution plans:** a plan opens with its purpose, then gives exact steps, with checklists only for progress ([2025-10-07, archived](https://developers.openai.com/cookbook/articles/codex_exec_plans.md)). It covers one task, not a reusable skill.

OpenAI's own plugin skills are mixed (`openai/plugins`, commit of 2026-12-23):

- [`security-scan`](https://github.com/openai/plugins/blob/e9ae26d8afef9899c8e7cf6b3d50b1755d337cf3/plugins/codex-security/skills/security-scan/SKILL.md) has no numbered steps. It had 4 numbered lines before its rewrite of 2026-11-17, and 25 at its peak in July. Each version was counted on 2027-01-02 with `gh api --method GET "repos/openai/plugins/commits?path=<file>"`, `wc` and `grep`.
- [`fix-finding`](https://github.com/openai/plugins/blob/e9ae26d8afef9899c8e7cf6b3d50b1755d337cf3/plugins/codex-security/skills/fix-finding/SKILL.md) goes from Objective through a five-step workflow to an output contract and hard rules.
- [`openai-platform-api-key`](https://github.com/openai/plugins/blob/e9ae26d8afef9899c8e7cf6b3d50b1755d337cf3/plugins/openai-developers/skills/openai-platform-api-key/SKILL.md), which handles a secret, has a mandatory first step, eight workflow steps and "Stop until the user answers."
- Inferred: in these skills the practice matches `skill-creator`, with criteria for open-ended work and gates for risky work.

## What do evaluations by skill maintainers and tool makers measure?

**Single edits to a skill (superpowers)**

- Removing a section that argues for test-first work lowered that behaviour when the user pushed back. Claude fell from 8 of 10 runs to 5 of 10, and Codex from 6 of 9 to 3 of 7. The authors call this suggestive ([skill-edit campaign, 2026-07-06](https://github.com/prime-radiant-inc/superpowers-evals/blob/f993ea5/docs/experiments/2026-07-06-skill-edit-campaign-1932-1935.md)).
- In the same campaign, stripping motivational prose was neutral for 5 of the 6 skills measured. An exact two-option menu in place of a wrong one raised Claude from 0 of 5 to 5 of 5.
- A later version of `brainstorming` lets small work skip the design document. A blind-graded test found fewer needless questions, but more code written before any approval. That rose from 5 to 10 of 35 runs on Sonnet 5.5, and from 1 to 5 of 16 on Fable 5.2; Opus 5.5 stayed at 0 ([superpowers PR 2756, comment of 2026-12-10](https://github.com/obra/superpowers/pull/2756)).

**A whole workflow against none**

- An independent paired benchmark ran plain Codex against an adapted Superpowers 7.0.2. It covers 800 valid pairs on 42 issues. Solve rates were 53.8% plain and 52.3% with the workflow, a difference of −1.58 points (95% interval −4.59 to +1.21). Cost rose 87% ([paired study, 2026-12-30](https://github.com/rhiever/superpowers-benchmark/blob/e159797/paired/README.md)).
- Per model, only GPT-6.1 Terra's interval excludes zero, with a drop of 9.9 points. GPT-6 Luna, GPT-6.2 Sol and GPT-6.3 Astra show no clear change. The intervals are not corrected for comparing several models ([results, 2026-12-30](https://github.com/rhiever/superpowers-benchmark/blob/e159797/paired/results.csv)).
- On Haiku 5.5, Sonnet 5.6 and Opus 5.6, Superpowers 7.1 and no plugin both solved 55 of 81, at $19.02 against $15.06. An AI agent ran the tests, on contained Python tasks ([superpowers PR 2838, 2026-12-25](https://github.com/obra/superpowers/pull/2838)).
- The maintainer rejected that PR, which proposed slimmer rules. He said the slimmer rules turned the skills off on the scored issues, so the runs did not test them. He also said that sizing a task first lets models skip investigation and tests ([review of 2026-12-26](https://github.com/obra/superpowers/pull/2838)).

Inferred: these results speak about cost and compliance more than about style. The workflow tests cannot say which step, checklist or gate caused an effect.

## Open questions

- **Does an outcome-led version of a skill beat a step-led version on the current models?** The one comparison found, principles against checklist-like steps, used older models and showed no reliable difference ([presentation granularity study, 2026-05-29](https://arxiv.org/html/2605.31408)). The tests found of how agents behave with a skill on current models all concern Superpowers.
- **Are the two undated pages that recommend steps still current advice?** Neither Anthropic's authoring page nor OpenAI's Build skills page shows a date, and no changelog was found for the Anthropic page.
- **Do GPT-6.1 Terra, GPT-6.1 Sol and GPT-6 Luna need more explicit steps than Astra?** OpenAI's remark on Sol and Luna points that way. The [GPT-6 guide](https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md) (undated) covers all three, but its advice on behaviour is written for Astra. It gives no advice on steps for the others.
- **Was the Terra drop caused by the amount of process?** The benchmark files read give no cause.

## Method

- The user confirmed the brief. Sub-questions 6 to 8, on further Anthropic sources, further OpenAI sources and maintainers' evaluations, were added after confirmation.
- Eight researchers covered one sub-question each: Anthropic, OpenAI, repositories, studies, problem reports, more Anthropic sources, more OpenAI sources, and evaluations.
- All sources were opened on 2027-01-02. "Undated" means the page shows no date.
- Papers, long issues and many skills were read in part. Pull request discussions in the repositories were mostly not opened.
- No skill was run, and no two skill versions were compared.
- A checker who did not write the report opened the cited sources and repeated the searches for studies of skill form and for guides to the GPT-6 models. The search for a vendor page that fixes section headings was not repeated. It added two studies of skill form and the GPT-6 guide, which the report had said were not found. It also narrowed claims on enforcement, the release notes, `gsd-core`, `skill-creator` and PR 2838. All sections were reached, but long sources were searched for the cited passage, not read in full. The releases in `versions` were still the latest on 2027-01-02.
