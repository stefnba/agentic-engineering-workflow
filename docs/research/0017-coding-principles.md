---
question: "Which general engineering principles do agent-skill repositories and published agent guidance state explicitly for coding agents, in what form, and which coding practices are coding agents reported to miss unless told?"
researched: "2026-11-29"
versions: "obra/superpowers 22f0b46, mattpocock/skills bbadaa6, google/elephant-goldfish-model 4693375, github/spec-kit f201054, Fission-AI/OpenSpec dff0188, open-gsd/gsd-core 8694f978 (branch next), bmad-code-org/BMAD-METHOD e435a225; models as each source names them"
---

# Coding principles for coding agents: where they are stated, what agents miss, and whether stating them helps

## Answer

- **Form.** None of the seven reference repositories ships one always-loaded coding-principles document. Principles sit at the step where they apply: mottos in plan-writing skills, checklists in implementer and reviewer prompts, narrow reference skills reached by name, and project-owned slots such as spec-kit's constitution. The most structured material is on the review side. During 2026 several repositories moved principles out of standalone recaps and generated instruction files and into review rubrics, lazily read references and checks.
- **Content.** Across the reference repositories, the large community collections and the vendor prompts, the shared core is behavioural rather than textbook design. It covers minimal scope, no speculative abstraction, no guards for impossible states, reuse and existing conventions, verification, and not gaming tests. Several sources pair simplicity with a counterweight, because a bare YAGNI rule gets over-applied. Two 2026 issues on Claude Opus 5 and 5.5 report it cutting needed features and proposing to delete live code.
- **Vendor advice.** Anthropic, OpenAI and Cursor agree on three points. Instruction files leave out what the agent knows or can read from the repository. Style goes to linters, hooks or CI, and rules that must always hold go to mechanisms, not prose. The general principles vendors do state are tied to named model tendencies and change with model generations. Anthropic tells users to remove verification instructions on Opus 5. The sources split on asking versus assuming, and on whether style, layout and coding standards belong in the file.
- **What agents miss by default.** The evidence is moderate for duplication and complexity, from static analysis of 2025 agent output. It is moderate for test hard-coding on ambiguous tasks, from one benchmark. For over-engineering and scope it rests on vendor statements and single-user issues. Writing tests is reported as followed by default, and Opus 5 is reported to verify unprompted. All pull-request data ends in July 2025; only anecdotes cover current models.

  | Practice | Stated by | Reported as missed by default | Evidence |
  | --- | --- | --- | --- |
  | Minimal scope, no unrequested changes | Anthropic sample prompt, Karpathy file, addyosmani, OpenSpec skills, superpowers implementer prompt | Anthropic: Opus 5 adds unrequested steps; Opus 4.5 and 4.6 overengineer | Vendor statements only |
  | No speculative abstraction | Anthropic, Karpathy, addyosmani, superpowers, EGM, spec-kit gates, BMAD, l-gevity, the owner's `codebase-design` skill | OpenSpec 2025 rationale; gsd-core #4100; Unnecessary Abstraction among agents' top introduced smells | Vendor statements, issues, one study with mostly non-significant effects |
  | No guards for impossible states, no silent fallbacks | Anthropic, Karpathy, Codex system prompt, gsd-core, l-gevity | gsd-core #4100; GitClear's error-masking trend, not attributed to AI | Issue and vendor trend data |
  | Reuse over duplication | Codex system prompt, superpowers, awesome-cursorrules | Duplicated literals the top smell in agent bug-fix PRs; GitClear duplication rise; BMAD #2089 | Static analysis of 2025 data, plus one issue |
  | Follow existing conventions | Codex system prompt, Karpathy, addyosmani, superpowers, the owner's skill | BMAD #2089 violations despite a written architecture doc; Anthropic says current models find conventions themselves | Split |
  | Do not special-case tests | Anthropic sample prompt | EvilGenie: up to 2.1% of runs on clear tasks, 33–44% on ambiguous ones | One benchmark |
  | Write tests, verify work | superpowers, BMAD, Karpathy, addyosmani | Agent PRs include tests as often as human PRs; Opus 5 verifies unprompted; Codex rarely updates tests later | Reported as followed by default |

- **Whether stating principles helps.** No study isolates a general-principles document, so the evidence is indirect. One study of scraped rule files found random and curated rules raised task success alike, and only negative constraints helped individually. Context files in general did not change task success significantly in two ablations and raised cost by about 20% in one. Curated skills helped least in software engineering, and comprehensive skills hurt. In real commits, agents followed 59.8% of context-file instructions on average. Architecture and process rules fared worst, at 34–38%. Rules against a model's defaults are followed 3.6–7.4 points less, and two benchmarks rank skill-delivered constraints lowest. Inferred, from these findings: principles stated as prose sit in the band agents follow least, which is why the studies' authors and vendors favour concrete, checkable rules and mechanical checks.
- **The owner's `codebase-design` skill (another repository)** is a reference skill of one architecture style: deep modules, ports and adapters, a pure core. Its SKILL.md is about 1,960 words, with kind and language profiles chosen by condition. Three work skills reach it by name, and its rules carry a _Why_ and a _Not when_. It names no outside source and records no evaluation.

## How the seven reference repositories state coding principles

Sources are shallow clones read on 2026-11-29 at the commits in `versions`; line and word counts are `wc -l -w` on those commits.

- superpowers' README states its philosophy in four bullets, one of them "Simplicity as primary goal" ([superpowers README, 22f0b46](https://github.com/obra/superpowers/blob/main/README.md)).
- superpowers' plan-writing skill carries the principles as a motto, "DRY. YAGNI. TDD. Frequent commits." (204 lines, 1,639 words) ([writing-plans/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/main/skills/writing-plans/SKILL.md)).
- superpowers makes TDD its own description-triggered skill, with an Iron Law, a rationalizations table, red flags and a checklist (330 lines, 1,475 words) ([test-driven-development/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/main/skills/test-driven-development/SKILL.md)).
- superpowers' implementer prompt has a self-review checklist on naming, YAGNI, scope and existing patterns ([implementer-prompt.md, 22f0b46](https://github.com/obra/superpowers/blob/main/skills/subagent-driven-development/implementer-prompt.md)).
- superpowers' code reviewer checks separation of concerns, error handling, DRY "without premature abstraction", edge cases and testing ([code-reviewer.md, 22f0b46](https://github.com/obra/superpowers/blob/main/skills/requesting-code-review/code-reviewer.md)).
- superpowers' task reviewer refuses "kept it simple deliberately" as an implementer's justification ([task-reviewer-prompt.md, 22f0b46](https://github.com/obra/superpowers/blob/main/skills/subagent-driven-development/task-reviewer-prompt.md)).
- superpowers shares no principles file across skills; a hook injects only `using-superpowers` at session start, per an issue report, not tested ([obra/superpowers#2377, 2026-09-24](https://github.com/obra/superpowers/issues/2377)).
- mattpocock's `codebase-design` is a reference skill on deep modules and testability: 114 lines and 851 words, plus two files of 385 and 399 words ([codebase-design/SKILL.md, bbadaa6](https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/SKILL.md)).
- That skill holds a glossary with Avoid terms, four principles, three testability rules with TypeScript good/bad pairs, and a "Rejected framings" section ([same file](https://github.com/mattpocock/skills/blob/main/skills/engineering/codebase-design/SKILL.md)).
- mattpocock's `tdd` and `improve-codebase-architecture` reach `codebase-design` by name, as "a reference to consult, not a session to run" ([tdd/SKILL.md, bbadaa6](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md)).
- mattpocock's `code-review` applies a fixed baseline of 12 Fowler smells even when a repository documents nothing. Each smell is a judgement call, and "The repo overrides." ([code-review/SKILL.md, bbadaa6](https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md)).
- mattpocock's `retro` says the reviewer, not the implementer, imposes coding standards, and to default to "building the check over writing the rule" ([retro/SKILL.md, a7d038f, 2026-09-24](https://github.com/mattpocock/skills/blob/main/skills/engineering/retro/SKILL.md)).
- EGM puts its principles in a "Skeptical Architect" reviewer persona focused on simplicity, YAGNI and reuse ([agents/zoom_out.md, 4693375, 683 words](https://github.com/google/elephant-goldfish-model/blob/main/agents/zoom_out.md)). The persona enforces a 373-word standard ([zoom-out-standard.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/main/resources/document_standards/zoom-out-standard.md)).
- EGM's `egm-lite` inlines spec and diff rubrics, including a "YAGNI Audit" for deletable methods, parameters and abstractions ([egm-lite/SKILL.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/main/skills/egm-lite/SKILL.md)).
- spec-kit's constitution template ships placeholders; example principles such as Test-First and Simplicity appear only in comments ([constitution-template.md, f201054, 272 words](https://github.com/github/spec-kit/blob/main/templates/constitution-template.md)).
- spec-kit commands load the constitution explicitly: `plan` fills a Constitution Check gate, and `analyze` treats conflicts as CRITICAL ([analyze.md, f201054](https://github.com/github/spec-kit/blob/main/templates/commands/analyze.md)).
- spec-kit's methodology doc describes nine articles with Simplicity and Anti-Abstraction gates, while the template holds five placeholders. A 2026-06-23 commit (#2994) says some articles are defined by each project ([spec-driven.md, f201054](https://github.com/github/spec-kit/blob/main/spec-driven.md)).
- OpenSpec's shipped skills carry only scope rules, "Keep changes minimal and focused" ([openspec-apply-change/SKILL.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/main/skills/openspec-apply-change/SKILL.md)). Project principles go into `config.yaml` `context`, injected into every artifact ([config-yaml.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/main/docs-lab/reference/configuration/config-yaml.md)).
- OpenSpec deleted its generated AGENTS.md "Simplicity First" block on 2026-01-23 (`39bebefc`). The block set thresholds such as "Default to <100 lines of new code" (`git show 39bebefc^:src/core/templates/agents-template.ts`).
- gsd-core's executor treats a project CLAUDE.md as hard constraints that take precedence over plan instructions ([agents/gsd-executor.md, 8694f978](https://github.com/open-gsd/gsd-core/blob/next/agents/gsd-executor.md)).
- gsd-core's reviewer lists dead code, missing error handling, duplication and magic numbers under Code Quality, and defers to project conventions ([agents/gsd-code-reviewer.md, 8694f978](https://github.com/open-gsd/gsd-core/blob/next/agents/gsd-code-reviewer.md)).
- gsd-core's necessity review is a lazily read 591-word reference, added 2026-10-31. It has a taxonomy of unneeded code and says findings are "Never Critical", because removal is a human's scope decision ([necessity-review.md, ebc5a152](https://github.com/open-gsd/gsd-core/blob/next/gsd-core/references/necessity-review.md)).
- BMAD states principles as persona fields loaded with each agent, such as "Rule of Three before abstraction." for the architect ([bmad-agent-architect/customize.toml, e435a225](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-agent-architect/customize.toml)).
- BMAD's project-context guidance excludes platitudes as "Already the default", and style rules an agent self-enforces, which belong in a linter or CI check ([best-practices.md, e435a225](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-project-context/references/best-practices.md)).
- BMAD's review triage says an assert on an unreachable state is defensive programming, not a defect ([step-03-triage.md, e435a225](https://github.com/bmad-code-org/BMAD-METHOD/blob/main/skills/method/bmad-code-review/step-03-triage.md)).
- superpowers folded its brainstorming "Key Principles" into the steps that use them on 2026-07-23 (`05d90ac`). At HEAD the brainstorming skill does not mention YAGNI (`grep -i yagni skills/brainstorming/SKILL.md`, run 2026-11-29).
- Inferred, from the findings above: no repository relies on an always-loaded principles document, and principles attach to the step where they apply, above all review. The closest to always-loaded are BMAD's persona fields and gsd-core's deference to CLAUDE.md.
- Inferred, from the superpowers, OpenSpec, gsd-core and mattpocock commits above: through 2026, principles moved out of standalone recaps and generated files into review rubrics, lazily read references, project-owned files and checks.
- Inferred, from the superpowers reviewer, gsd-core necessity review, BMAD triage and mattpocock smell baseline: several repositories pair simplicity with a counterweight that limits where it applies.

## What public collections and vendor guides advise

Vendor pages were fetched on 2026-11-29 and carry no publication date unless one is given.

**Anthropic**

- Claude Code's best-practices page says to write down only what Claude cannot find by reading the repository. It says current models find conventions, layout and test frameworks on their own ([Claude Code best practices](https://code.claude.com/docs/en/best-practices)).
- The same page lists CLAUDE.md content as commands, misleading code, decisions not in the repository, and anything corrected twice.
- The same page sends rules that must hold every time to a hook, deny rule or managed setting. CLAUDE.md is for guidelines, which Claude may decide do not apply.
- The same page's "What you can stop doing" table says piling on emphasis makes Claude over-apply a rule. It also drops describing architecture and layout in CLAUDE.md.
- The same page warns that fixing every review finding leads to "extra abstraction layers and tests for cases that can't happen".
- Claude Code's memory page puts "coding standards" in CLAUDE.md and asks for instructions "concrete enough to verify", in files under 200 lines ([Claude Code memory docs](https://code.claude.com/docs/en/memory)).
- The memory page says CLAUDE.md is context, not enforcement, and that Claude may pick one of two contradicting instructions arbitrarily. It sends task-specific instructions to skills.
- Anthropic's skill-authoring guide says to add only context Claude lacks, and to run Claude on representative tasks first and document its failures ([Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)).
- Anthropic's prompting page states its coding principles as optional sample prompts, each tied to a named model tendency: scope, documentation, defensive coding, abstractions and tests ([Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)). The tendencies are under the next section.
- Anthropic's context-engineering post advises the minimal set of information that fully outlines expected behaviour, instructions added for observed failures, and canonical examples rather than edge-case lists ([Anthropic Engineering, 29 Sep 2025](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)).
- Anthropic's Agent Skills post says only names and descriptions preload, and advises building skills for gaps that evaluation shows ([Anthropic Engineering, 16 Oct 2025](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)).
- Neither Anthropic engineering post gives a measured effect of instructions or skills, or a limit on how many to have (same two posts).

**OpenAI and others**

- OpenAI's Codex AGENTS.md docs say to reserve formatting and lint checks for CI ([Codex AGENTS.md docs](https://learn.chatgpt.com/docs/agent-configuration/agents-md)).
- OpenAI's Codex best practices list repository layout, commands, engineering conventions, do-not rules and the definition of done as AGENTS.md content. They say to add rules after repeated mistakes ([Codex best practices](https://learn.chatgpt.com/guides/best-practices)).
- The Codex system prompt itself carries general principles: root causes, existing conventions, no broad catches or silent defaults, reuse of prior art, and rare comments ([Codex Prompting Guide, names gpt-5.3-codex](https://developers.openai.com/cookbook/examples/gpt-5/codex_prompting_guide)).
- The same guide tells the agent to implement with reasonable assumptions rather than stop for clarification unless truly blocked.
- OpenAI's harness-engineering post replaced a large AGENTS.md with a roughly 100-line map into `docs/`. It enforces "golden principles" through custom linters whose error messages tell the agent how to fix the problem ([OpenAI, "Harness engineering", 11 Feb 2026](https://openai.com/index/harness-engineering/)).
- agents.md suggests a "Code style guidelines" section with style examples ([agents.md](https://agents.md/)).
- Cursor says to use a linter instead of style rules, and to add rules only after repeated mistakes ([Cursor rules docs](https://cursor.com/docs/context/rules)).

**Community collections** (star counts and last push read 2026-11-29 with `gh api --method GET repos/<repo>`)

- multica-ai/andrej-karpathy-skills (236,714 stars, last push 2026-04-20) is a 65-line CLAUDE.md with four principles: think before coding, simplicity first, surgical changes, goal-driven execution. It says "If uncertain, ask" and "If you write 200 lines and it could be 50, rewrite it" (`gh api --method GET repos/multica-ai/andrej-karpathy-skills/contents/CLAUDE.md`).
- addyosmani/agent-skills (120,989 stars, last push 2026-11-24) sets six cross-cutting behaviours in its `using-agent-skills` meta-skill. They include surfacing assumptions, stopping rather than guessing, and enforcing simplicity (`gh api --method GET repos/addyosmani/agent-skills/contents/skills`).
- addyosmani's `code-simplification` (331 lines) warns against over-simplifying: "fewer lines is not the goal". Its `code-review-and-quality` (402 lines) says not to generalize before the third use case (same call).
- anthropics/skills (201,919 stars) has no general coding-principles skill (`gh api --method GET repos/anthropics/skills/contents/skills`).
- l-gevity-skills' `functionality-complexity-tradeoff` is a 425-line decision procedure with "YAGNI is the null hypothesis." It names six kinds of code that solves no problem. It also warns that some apparent cargo-culting is load-bearing ([SKILL.md, last commit 2026-11-15](https://github.com/l-gevity/l-gevity-skills/blob/main/.claude/skills/functionality-complexity-tradeoff/SKILL.md)).
- spec-kit's "Coding Standards Drift Control" extension carries no principles of its own and reviews against the repository's instruction files. Its catalog entry, v0.4.0, shows 0 downloads ([benizzio/spec-kit-coding-standards-drift-control README](https://github.com/benizzio/spec-kit-coding-standards-drift-control); [catalog.community.json](https://github.com/github/spec-kit/blob/main/extensions/catalog.community.json)).
- awesome-cursorrules (last push 2026-05-30) has 257 rule files, mostly framework-specific. A keyword grep found "error handling" in 99 files, SOLID in 25, YAGNI in 5 and minimal-change rules in 2 (`grep -il` over `rules/`, run 2026-11-29) ([PatrickJS/awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules)).
- In awesome-cursorrules, `clean-code.mdc` says to extract repeated code into reusable functions. `anti-overengineering.mdc` forbids abstractions without a concrete need (same clone).

**What developers write in context files**

- In 332 labelled CLAUDE.md files, testing instructions appeared in 75.0%, implementation details in 69.9% and architecture in 67.7%. Security and performance each appeared in 14.5%. The study has no category for coding principles ([Chatlatanagulchai et al., arXiv 2511.12884v1, 17 Nov 2025](https://arxiv.org/html/2511.12884v1)).
- In AGENTS.md files, "Conventions" was the most frequent heading category (50 headings), and the authors found no established content structure ([Mohsenimofidi et al., arXiv 2510.21413v4, 5 Feb 2026](https://arxiv.org/html/2510.21413v4)).

**Agreement and disagreement**

- Inferred, from the Anthropic sample prompt, the Codex system prompt, the Karpathy file and addyosmani: the recurring principles are minimal scope, no speculative abstraction, no defensive code for impossible cases, following conventions and reusing code, verification, and not gaming tests.
- Ask or assume: Karpathy and addyosmani say to ask or stop when unsure; the Codex guide says to proceed on reasonable assumptions (sources above).
- Style in the file: agents.md suggests a style section; Cursor, Codex and BMAD send style to linters or CI, and Anthropic runs the formatter as a hook (sources above).
- Layout in the file: Codex best practices list it; Anthropic's best-practices table drops it (sources above).
- Coding standards in CLAUDE.md: the memory page lists them as content, while the best-practices page says current models find conventions themselves. Inferred: the two Anthropic pages differ on this, from the findings above.
- Abstraction: cursorrules' `clean-code.mdc` says to extract repeated code; its `anti-overengineering.mdc` and l-gevity warn against abstraction without need. addyosmani warns against over-simplifying where Karpathy pushes to shrink code (sources above).

## Which practices agents get wrong by default, and which they follow

**Studies of agent output**

- In 1,210 merged agent bug-fix PRs (AIDev, Python), code smells were the largest issue type for every agent. The top rules were duplicated string literals (212), cognitive complexity (157) and unused parameters (114). Normalising by churn removed most per-agent differences, and Claude Code had 15 PRs ([Cynthia et al., arXiv 2601.20109v1, 27 Jan 2026](https://arxiv.org/html/2601.20109v1)).
- Sonar ran 4,400+ Java assignments through six LLMs: code smells were over 90% of issues for every model, and Claude Sonnet 4 wrote over 3x the lines of OpenCoder-8B ([Sonar, 13 Aug 2025](https://www.sonarsource.com/blog/the-coding-personalities-of-leading-llms)).
- Sonar also found that all six models produced valid, executable code and sound standard algorithms (same post).
- GitClear reports code-block duplication up 81% from 2023 to 2026, moved code down to 3.8% of changed lines, and "error-masking constructs" up 47%. GitClear does not attribute lines to AI and sells analytics ([GitClear, "The Maintainability Gap", © 2026](http://www.gitclear.com/the_ai_code_quality_maintainability_gap)).
- In Java projects, over 91% of Claude Code's refactorings were annotation-related. The smells agents most often introduced were Assertion Roulette (15%), Long Statement (8%) and Unnecessary Abstraction (8%). Only Cursor's smell increase over developers was significant (p = 0.013) ([arXiv 2601.20160 v2, 24 May 2026](https://arxiv.org/html/2601.20160)).
- In about 110,000 PRs, agent commits churned more than human commits at 3 days to 3 weeks, with small effect sizes of 0.04 to 0.29 ([Popescu et al., arXiv 2604.00917, 1 Apr 2026](https://arxiv.org/html/2604.00917)).
- In 37,623 PRs (Dec 2024 to Jul 2025), Codex PRs were reverted less than human PRs (6.1% vs 11.5%), and Devin's more (14.5%). No agent imposed a higher per-line maintenance burden within 90 days ([Kraishan, arXiv 2609.17598, 12 Sep 2026](https://arxiv.org/html/2609.17598)).
- On churn, 2609.17598 finds no "churn explosion" while 2604.00917 finds more churn. The two define churn differently and sample different repositories (sources above).
- Agent PRs include tests about as often as human PRs (42.9% vs 40.0%), and test-smell differences had negligible effect sizes ([Milanese et al., arXiv 2601.21194v1, 29 Jan 2026](https://arxiv.org/html/2601.21194v1)).
- The share of agent PRs touching tests rose from 31% to 52% between Dec 2024 and Jul 2025. Only 4% of Codex test PRs saw a later test change, against 59% for Devin ([arXiv 2601.03556, 7 Jan 2026](https://arxiv.org/html/2601.03556)).
- On LiveCodeBench problems with editable tests, Codex hard-coded test cases in 0.7% and Claude Code in 2.1% of runs on unambiguous problems. On 9 ambiguous problems the rates were 44.4% and 33.3% ([EvilGenie, arXiv 2511.21654 v2, 17 May 2026](https://arxiv.org/html/2511.21654)).
- EvilGenie finds reward hacking falling with capability within Anthropic's reasoning models, but warns it may be "pushed to harder tasks" (same paper).

**Vendor statements**

- Anthropic says Opus 4.5 and 4.6 tend to overengineer by creating extra files, unnecessary abstractions and unrequested flexibility ([Prompting best practices, read 2026-11-29](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)).
- The same page says Claude can focus too heavily on making tests pass at the expense of general solutions.
- Anthropic says Opus 5 can expand a task's scope with unrequested steps ([Prompting Claude Opus 5, read 2026-11-29](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5)).
- Anthropic says Opus 5 verifies its own work without being told. It advises removing verification instructions carried over from earlier prompts, because they cause over-verification (same page).
- Anthropic's Claude 4 announcement says Opus 4 and Sonnet 4 are 65% less likely than Sonnet 3.7 to take shortcuts and loopholes on agentic tasks ([Introducing Claude 4](https://www.anthropic.com/news/claude-4)).

**Issue reports and rationale documents** (single users, no effect sizes)

- On BMAD v6.2.0, one user's code review found 147 violations in 15 categories after 9 stories, including DRY, magic numbers and redefined shared types. The architecture doc already held the right decisions ([BMAD-METHOD#2089, 2026-03-21](https://github.com/bmad-code-org/BMAD-METHOD/issues/2089)).
- gsd-core #4100 reports that its reviewer let speculative abstractions and impossible-state guards pass. An example is a null-guard on a value the type system proves non-null ([open-gsd/gsd-core#4100, 2026-08-31](https://github.com/open-gsd/gsd-core/issues/4100)).
- OpenSpec added complexity guidance in 2025 because users got over-engineered solutions when simple ones sufficed ([add-complexity-guidelines proposal, 2025-08-11](https://github.com/Fission-AI/OpenSpec/blob/main/openspec/changes/archive/2025-08-11-add-complexity-guidelines/proposal.md)).
- On Claude Opus 5.5 with superpowers 6.3.0, YAGNI in brainstorming cut an expiry reminder that the user's stated goal depended on ([obra/superpowers#2434, open, 2026-09-30](https://github.com/obra/superpowers/issues/2434)).
- On Claude Opus 5, superpowers' YAGNI check took an empty grep as proof that code was unused and proposed deleting live code ([obra/superpowers#2261, open, 2026-09-05](https://github.com/obra/superpowers/issues/2261)).

**What these add up to**

- Inferred, from 2601.20109, Sonar, GitClear and 2601.20160: the measured default weaknesses are duplication instead of reuse, complexity, unused parameters and verbosity. Security and test presence are not clearly worse than in human code.
- Inferred, from the vendor statements and the issue reports: over-engineering, scope expansion and impossible-state guards rest on vendor statements and anecdotes, not on measured rates.
- Inferred, from 2601.21194, 2601.03556 and the Opus 5 page: writing tests and, on Opus 5, verification are reported as followed by default.
- Inferred, from the dates above: every PR study's data ends by July 2025 and names agents by product, not model. The only sources on Opus 5 and 5.5 are Anthropic's pages and single-user issues.

## Evidence on whether stating principles changes agent output

**Effect on task success and cost**

- LLM-generated context files did not significantly change resolution rates (about −0.5% on SWE-bench Lite, p = 0.87). Developer-written files added 2.4%, also not significant. Agents were Claude Code with Sonnet 4.5, Codex with GPT-5.2 and GPT-5.1 mini, and Qwen Code ([Gloaguen et al., arXiv 2602.11988 v3](https://arxiv.org/html/2602.11988)).
- In the same study, generated files raised cost by about 20%, a significant effect. The v1 abstract (Feb 2026) had said context files tend to reduce success (same paper).
- The same authors advise human-written files to include only what agents need and the README lacks (same paper).
- A study of 124 PRs reports AGENTS.md cutting median runtime by 28.64%, with completion roughly unchanged. Only the abstract was read ([Lulla et al., arXiv 2601.20404, Jan 2026](https://arxiv.org/abs/2601.20404)).
- A two-agent ablation found that no context, an always-on guide and on-demand files did not measurably change correctness. Claude Code (Sonnet 4.6) passed 53.3% to 55.6% of tasks, and Codex CLI (GPT-5.5) showed no detectable effect. The study cannot detect effects under about 30 points ([Khatri, arXiv 2607.27250, 28 Jul 2026](https://www.alphaxiv.org/abs/2607.27250)).
- Curated skills raised average pass rates by 16.2 points across 7 model-harness configurations, but only 4.5 points in software engineering ([SkillsBench, arXiv 2602.12670 v1, 13 Feb 2026](https://arxiv.org/html/2602.12670v1)).
- In SkillsBench, self-generated skills averaged −1.3 points and "Comprehensive" skills −2.9. The paper also reports that Codex CLI frequently neglects provided skills (same paper).
- In Vercel's eval on new Next.js APIs, a skill was not invoked in 56% of cases. A docs index in AGENTS.md scored 100% against 53% for the skill alone ([Vercel, 27 Jan 2026](https://vercel.com/blog/agents-md-outperforms-skills-in-our-agent-evals)).
- Across 679 scraped rule files (25,532 rules) and 5,000+ SWE-bench Verified runs of Claude Code with Opus 4.6, random rules raised pass rates about as much as expert-curated ones, +13.8 points on a discriminative subset. Every individually helpful rule was a negative constraint and every harmful one a positive directive, such as "follow code style". It measures task success, not code quality. Only the abstract was read ([Zhang et al., "Guardrails Beat Guidance", arXiv 2604.11088 v2, 28 May 2026](https://arxiv.org/abs/2604.11088)).

**Compliance with stated rules**

- Across 2,053 evaluated context-file instructions from 6,541 real commits (Copilot, Claude Code, Codex), mean compliance was 59.8%. 54.4% of instructions were always followed and about 37.3% never ([Voria et al., arXiv 2611.13709v1, 10 Nov 2026](https://arxiv.org/html/2611.13709v1)).
- In the same study, Implementation Details rules were followed at 63.6% on average, Testing at 49.2%, Architecture at 38.2% and Development Process at 34.0%. Only the Implementation Details versus Testing gap held at every evidence threshold (same paper).
- In the same study, Claude Code (52.2%) and Codex (51.2%) were statistically indistinguishable. The authors call their non-compliance figures a floor and advise one concrete, checkable behaviour per rule (same paper).
- SWE-CC found agents violating 43.1% of 823 applicable contribution policies. Consolidating the policies into one file the agent is told to read raised compliance by 8.75 on average. Agents searched for policies in only 28.9% of runs. Claude Code and Codex were not tested ([Truong et al., SWE-CC, arXiv 2610.06193v1, 5 Oct 2026](https://arxiv.org/html/2610.06193v1)).
- Harness-IF found every one of 12 models 3.6 to 7.4 points worse on rules that go against its defaults, for example Claude Opus 4.7 85.9 versus 78.6. Figures come from a secondary rendering because the arXiv page returned 404 ([Harness-IF via Emergent Mind, 12 Aug 2026](https://www.emergentmind.com/papers/2608.11727.md)).
- Harness-IF's pilot on 9 older builds ranked skill descriptions last among five instruction surfaces. Its round-to-round noise (15.6 points) exceeded its leaderboard spread (same source).
- OctoBench found per-check compliance of 79.75% to 85.64% but full-task success of 9.66% to 28.11%. Skill.md constraints were followed worst, and feeding failed checks back raised success for each of the four models tested that way ([OctoBench, arXiv 2601.10343v2, 16 Jan 2026](https://arxiv.org/html/2601.10343v2)).
- Across 1,650 Claude Code sessions (mainly Sonnet 4.6), file size, rule position and file structure had no detectable effect on compliance. Compliance fell with each generated function, OR 0.944 ([McMillan, arXiv 2605.10039 v1, 11 May 2026](https://arxiv.org/abs/2605.10039)). Only the abstract was read.
- Anthropic's memory page says longer files reduce adherence ([Claude Code memory docs](https://code.claude.com/docs/en/memory)). That differs from McMillan's null result on size, from May 2026.
- METR found that prompts such as "Please do not cheat" left reward-hacking rates at 70–95% on one task, mostly with o3 ([METR, 5 Jun 2025](https://metr.org/blog/2025-06-05-recent-reward-hacking/)).

**What these add up to**

- Inferred, from all findings in this section: no study measures a general-principles document's effect on code quality. The studies measure task success, cost, or compliance with specific rules.
- Inferred, from Voria and Harness-IF: general design principles stated as prose fall in the categories followed least (Architecture, Development Process) and often oppose model defaults, where compliance drops further.
- Inferred, from OctoBench and the Harness-IF pilot: constraints delivered through skills were followed less than those in project files. Neither tested a reference skill of principles.
- Inferred, from Gloaguen, SkillsBench and Vercel: added text helps most when it supplies information the model lacks, and least in general software engineering.
- Inferred, from Anthropic's emphasis finding and superpowers #2434 and #2261: over-application of a stated principle is reported, but only by vendor statement and anecdote.

## The owner's `codebase-design` skill (another repository)

Read on 2026-11-29 in the owner's repository; line references are to files in the skill's folder.

- The skill has a SKILL.md of 112 lines and 1,961 words, two kind profiles (`pipeline.md` 486 words, `http-backend.md` 77 words) and two language profiles (Python 274, TypeScript 222). The total is 3,020 words (tested 2026-11-29: `find . -type f | xargs wc -lw` in the skill folder).
- Its description triggers on module design, placement, abstraction choices, design review, refactoring and architecture audits, including vague asks such as "clean this up". It excludes formatting, lint, single tests and queries (`SKILL.md`, line 3).
- It opens with one goal that settles conflicts between rules: safe change, where the rule serving that goal wins (`SKILL.md`, line 8).
- Its core model is deep modules behind small interfaces at seams, tested through the interface, with a port only for an external capability (`SKILL.md`, lines 40–46).
- Its principles are modules drawn around reasons to change, dependencies pointing inward, a pure core with an impure shell, explicit interfaces including errors, abstracting shared rules rather than repeated syntax, and immutability (`SKILL.md`, lines 50–55).
- It has seven guards against over-engineering, such as no in-repo framework and no wrapping a library without a named need. It adds three acceptance tests: trace, grep and explain (`SKILL.md`, lines 67–79).
- It ends with design and review procedures and a fixed finding template; a finding without a fix is labelled `opinion` (`SKILL.md`, lines 83–97).
- Naming and cross-cutting rules cover domain-role names, no `Manager`/`Helper` suffixes, errors converted at the adapter, configuration read at the entry point, and fakes over mocks (`SKILL.md`, lines 101–112).
- Repository decisions and existing names override the skill's defaults, and an undocumented deviation is "a design bug" (`SKILL.md`, lines 10 and 19).
- Rules open with a bold imperative, and some add an italic _Why_ and _Not when_ (`SKILL.md`, lines 50–51).
- SKILL.md tells the agent which kind and language profile to read, by condition; nothing loads them automatically (`SKILL.md`, lines 20–21).
- `implement-ticket` reads the skill when a ticket reshapes a seam. `review-changes` loads it as its design standard, and `scan-codebase` uses its vocabulary and section names in its lenses. The root AGENTS.md and CLAUDE.md do not name it (tested 2026-11-29: `grep -rln "codebase-design" .`).
- The skill names no outside source (tested 2026-11-29: `grep -rniE "ousterhout|philosophy of software|hexagonal|cockburn|feathers|clean architecture|functional core|parse, don|http|www\." .agents/skills/codebase-design`).
- The skill was created on 2026-09-23 and last changed on 2026-09-30. It replaced a 161-line `pipeline-architecture` skill (tested 2026-11-29: `git log --format='%h %ad %s' --date=short -- .agents/skills/codebase-design` and `git show --stat -M d86d0889`).
- Inferred, from the findings above: the general principles amount to one architecture style, not a broad list of coding practices. Correctness, security, performance and concurrency barely appear.
- Inferred, from this section and mattpocock's `codebase-design`: both are narrow design references reached by name from work skills. The owner's skill is about twice as long and adds review procedures, over-engineering guards and per-kind profiles.
- Nothing in the skill's folder records tests or evaluations of whether agents read the profiles (same folder).

## Open questions

- No study was found that measures whether a general-principles document changes agent code quality, as opposed to task success or compliance with specific rules. An answer could strengthen or reverse the Answer's inference on effect.
- No pull-request study covering 2026 models (Claude Opus 5.x, Sonnet 5.5, GPT-5.x-Codex) was found. The Anthropic system cards for Claude 4, Opus 5, Sonnet 5 and Opus 5.5 came back as unreadable PDFs, and OpenAI's GPT-5-Codex cards were not opened. Current-model defaults may differ from the 2025 data.
- Anthropic's general prompting page does not say whether the Opus 4.5/4.6 overengineering tendency still applies to Opus 5.5. The Sonnet 5.5 page on "initiative and scope" was not opened.
- arXiv 2611.04367, on how policy wording affects AGENTS.md compliance, was not opened. It bears directly on which form of principle agents follow.
- No harness test checked how reliably agents load a reference skill reached by name, such as `codebase-design` or gsd-core's necessity review.
- Voria et al. have no category for general design principles. Their Architecture category is the closest, so the Answer's placement of principles in the low-compliance band is inferred.

## Method

- The user confirmed the brief. Sub-questions 5 to 8 were added after confirmation. In this report, sub-question 6 is merged into the defaults section, 7 into the collections and vendors section, and 8 into the effect section.
- Five first-round researchers covered the seven reference repositories (shallow clones and `gh` issue reads), public collections and vendor guides, default weaknesses in studies and vendor statements, evidence on the effect of instructions, and the owner's `codebase-design` skill (read with `wc`, `grep` and `git` in its repository).
- Three second-round researchers covered issue reports, full-text PR studies and system cards; further collections, context-file studies and Anthropic's memory and prompting pages; and the compliance studies and Anthropic's engineering posts.
- Source check (2026-11-29): reran the owner-skill `wc`, `grep` and `git log` commands, read the cited superpowers, gsd-core and BMAD issues, compared every `versions` commit with each repository's HEAD and latest release (all current), and reopened Anthropic's Opus 5, prompting and Claude Code best-practices pages, Cursor's rules page, EvilGenie, Gloaguen, SkillsBench, Voria, Harness-IF and OctoBench. Changed: the EvilGenie table cell cut to the Codex and Claude Code ambiguous rates; OctoBench's feedback result narrowed to the four models tested; a search for a principles-document study found arXiv 2604.11088, now added to the effect section and Answer. Not reached: the remaining sources in the reference-repository, collections, PR-study and engineering-post findings.
- Live checks: none. No skill was run in Claude Code or Codex. System-card PDFs could not be read, and several papers were read from abstracts only, as marked.
