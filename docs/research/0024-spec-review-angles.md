---
question: "Which angles do agent-workflow repositories and published engineering practice use to review a spec or design before code is written, what does each angle check and read, and how are its findings kept useful to the human who rules on them?"
researched: "2026-12-25"
versions: "obra/superpowers 522986d (v7.1.0); mattpocock/skills 688f28b; google/elephant-goldfish-model b60338c; github/spec-kit 571736d; Fission-AI/OpenSpec 4f1cfc7; open-gsd/gsd-core a6e9f25; bmad-code-org/BMAD-METHOD 2047f07; EveryInc/compound-engineering-plugin b48030f; garrytan/gstack 5e799b6"
---

# Review angles for a spec or design before code

Short names: **EGM** is google/elephant-goldfish-model, **GSD** is open-gsd/gsd-core, **BMAD** is bmad-code-org/BMAD-METHOD, and **CE** is EveryInc/compound-engineering-plugin.

## Answer

The same few angles recur across the nine repositories. "Reads" is what the prompt tells the reviewer to open.

| Angle | What it checks | Reads | Used by |
| --- | --- | --- | --- |
| Buildable without guessing | What a builder would still have to ask or invent | The document alone in superpowers and BMAD | superpowers, BMAD; EGM on a detailed plan only |
| Consistency and coverage | Contradictions, ambiguity, drifting terms, requirements nothing covers | Documents | spec-kit, GSD, CE |
| Scope and size | Unneeded features or mechanisms, scope that does not match the goals | The document; also the code in EGM, CE, gstack and GSD's optional review | EGM, GSD, OpenSpec, BMAD, CE, gstack |
| Premise | Right problem, unstated assumptions, alternatives | The document; the code as context in EGM, CE and gstack | EGM, OpenSpec, CE, gstack |
| Fit with today's code | An existing capability that already covers the need, a direction that cannot work, false claims | The document and the code | EGM, CE, gstack; GSD in part |
| Slices | Coverage, end-to-end checks, real prerequisites, collisions | Tickets and their sources | BMAD; mattpocock/skills asks the user |
| Security, UI, developer surface | Concerns that only some documents raise | The document, with the code as context | CE and gstack, mostly on a condition |

- **Separate or combined angles: the evidence is split.** Human studies of separate perspectives conflict ([Fabbri et al., 2004](https://www.cs.umd.edu/users/basili/publications/technical/T136.pdf)). In a test of models on a financial review task, dividing the checks caught more of some defects and raised more false alarms, with almost no net gain in accuracy ([Liu, arXiv 2610.27488v1, 2026-10-20](https://arxiv.org/abs/2610.27488)). On 47 software design documents with seeded defects, EGM's five-stage persona review took five times as long as one reviewer, and its estimated recall was lower ([Farrag, arXiv 2611.32668v1, 2026-11-24](https://arxiv.org/abs/2611.32668)).
- **In practice, team size follows the stakes.** CE gives a routine plan one combined reviewer, but always gives a requirements document the full selection ([depth.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/depth.md)). BMAD uses one combined pass at its middle depth ([finalize.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/core-tools/bmad-facilitate/references/finalize.md)).
- **Before and after code, the same topic is asked at a different grain.** Before code: does this capability already exist, is this feature or mechanism needed? After code: which helper should this line call, what can be deleted? No repository of the nine has API design as an angle that runs on every spec, and CE has no angle for general best practices.
- **A review that reads only the document misses false claims about code and data.** One user found 3 wrong and 7 partly wrong claims in a spec that had passed self-review ([superpowers issue 2553, 2026-10-19](https://github.com/obra/superpowers/issues/2553)). EGM and GSD check cited code on detailed plans. No shipped check that was read queries stored data.
- **Models are weakest on what a document leaves out and on why it is needed.** Agents met 22.8% of the criteria about omissions, and 11.1% of those about scope, rationale and decisions ([Hamblin et al., arXiv 2605.30314v2, 2026-11-29](https://arxiv.org/abs/2605.30314)). One study's best Claude model missed every "necessity" issue in 100 runs ([Shefa et al., arXiv 2609.03230v1, 2026-09-03, section 4.2.2](https://arxiv.org/abs/2609.03230)).
- **To keep findings useful, tools filter by consequence, sort by who can answer, and remember rejections.** CE has the most evidence, from its own small tests. Its stricter filter also made reviewers drop real security and money defects ([compound-engineering-plugin PR 2013, 2026-11-05](https://github.com/EveryInc/compound-engineering-plugin/pull/2013)).
- **Sources disagree on how to ask.** CE asks one question about everything pending ([compound-engineering-plugin PR 1952, 2026-10-30](https://github.com/EveryInc/compound-engineering-plugin/pull/1952)). gstack's design review forbids batching ([plan-design-review/SKILL.md.tmpl, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-design-review/SKILL.md.tmpl)).
- **More rounds find more and add noise.** In one controlled test a second round raised recall and lowered F1 ([arXiv 2603.16244v1, 2026-03](https://arxiv.org/html/2603.16244v1)). The tools range from a single pass to loops with a cap or a stall rule.
- **Overall strength: thin.** Repository findings show what prompts instruct, not what reviewers do. The human studies are old and mostly on students. The model studies are preprints, mostly on small or synthetic samples. No source links spec review to fewer defects in the later code.

## Which angles do the first seven repositories use, and which topics do they check before or after code?

### Angles, inputs and overlap

- **superpowers** sends one fresh subagent the path of a design. It returns only the questions where a wrong guess would matter, and skips what the builder may decide ([builder-check-prompt.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/brainstorming/builder-check-prompt.md)). A small change skips this check ([brainstorming/SKILL.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/brainstorming/SKILL.md)).
- **superpowers** has the plan's author check spec coverage, steps, type consistency, review focus and proportion, with no subagent ([writing-plans/SKILL.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/writing-plans/SKILL.md)).
- **mattpocock/skills** has no spec reviewer. `to-tickets` asks the user about granularity, blocking edges, and merging or splitting slices ([to-tickets/SKILL.md, 688f28b](https://github.com/mattpocock/skills/blob/688f28b/skills/engineering/to-tickets/SKILL.md)).
- **EGM** runs its personas in stages: zoom out, comprehension, critic, zoom out again, then implementation readiness. A preset for feature specs stops before the last stage ([egm-review/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-review/SKILL.md)).
  - `zoom_out` checks unneeded features, reuse, the root problem and wrong altitude, and must search the code when a design proposes a new component ([zoom_out.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/zoom_out.md)).
  - `comprehension` paraphrases the document and flags undefined terms, from the document alone ([comprehension.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/comprehension.md)).
  - `design_critic` checks unanswered core questions, faulty assumptions and unmitigated risks ([design_critic.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/design_critic.md)).
  - `implementation_readiness` flags choices left to the implementer, on the detailed plan only ([implementation_readiness.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/implementation_readiness.md)).
- **EGM's `egm-lite`** uses one reviewer for scope, unverified contracts, edge cases and a runnable test plan ([egm-lite/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-lite/SKILL.md)).
- **spec-kit** runs six passes in the session agent: duplicate requirements, ambiguity, underspecification, constitution alignment, coverage gaps and inconsistency. It loads the planning documents; its step list names no source code ([analyze.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/analyze.md)).
- **OpenSpec** gives a human reader one question per file, on intent, the definition of done and sane tasks. A wrong intent ends the review early ([reviewing-changes.md, 4f1cfc7](https://github.com/Fission-AI/OpenSpec/blob/4f1cfc7/docs/reviewing-changes.md)).
- **GSD** uses one plan checker with 18 dimensions, including requirement coverage, dependencies, scope and architectural tier. It reads planning documents and is told not to check that code exists ([gsd-plan-checker.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/agents/gsd-plan-checker.md)).
- **GSD's** optional review by other vendors' models gives each the same broad prompt. It covers edge cases, over-engineering, security and performance, and orders them to read the source ([review.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/gsd-core/workflows/review.md)).
- **BMAD** checks slices for coverage of every requirement and failure path, end-to-end verification, real prerequisites, and collisions between unordered items ([validate-checks.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/validate-checks.md)).
- **BMAD** reviews other documents with a rubric walker and a fresh reader who gets only the document and its companions. Quick depth uses no separate reviewer, Standard one combined pass, Thorough parallel reviewers ([finalize.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/core-tools/bmad-facilitate/references/finalize.md)).
- **BMAD's** planning rubric asks whether a document is decision-ready, earned, testable, honest about scope and usable downstream ([rubric-planning.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmod-method/doc-templates/rubric-planning.md)).
- Inferred: the clearest divisions follow what a reviewer is given, not only what it is asked. EGM's comprehension reviewer and BMAD's fresh reader get the document alone, while others get a standard or the code.
- Inferred: angles that need file names or mechanisms, such as EGM's readiness and most GSD dimensions, have little to read in a spec without them. EGM's feature-spec preset draws the same line.

### Topics before and after code

- **Reuse, before code, by a reviewer:** only EGM's `zoom_out` must search for an existing component, when a design proposes a new one. GSD's checker tests plans against patterns that an optional mapper found, which is copying a pattern rather than calling a helper ([gsd-pattern-mapper.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/agents/gsd-pattern-mapper.md)).
- **Reuse, before code, by the author:** BMAD's quick spec searches for existing helpers while drafting ([spec.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-dev/references/spec.md)). mattpocock/skills prefers existing test seams ([to-spec/SKILL.md, 688f28b](https://github.com/mattpocock/skills/blob/688f28b/skills/engineering/to-spec/SKILL.md)).
- **Reuse, after code:** BMAD searches the whole repository ([review-high-protocol.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-code-review/references/review-high-protocol.md)). superpowers' task reviewer is told not to crawl the wider codebase ([task-reviewer-prompt.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/subagent-driven-development/task-reviewer-prompt.md)). mattpocock/skills looks for duplication within the change ([code-review/SKILL.md, 688f28b](https://github.com/mattpocock/skills/blob/688f28b/skills/engineering/code-review/SKILL.md)).
- **Reuse, not found:** spec-kit has no instruction for it, only a template example (tested 2026-12-25: `grep -niE 'reuse|existing code|simplic|complexity|architect|over-?engineer|duplicat|contract|codebase' templates/commands/*.md templates/*.md`, at 571736d).
- **API design:** spec-kit's author writes interface contracts during planning ([plan.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/plan.md)). GSD's checker compares data contracts across plans ([gsd-plan-checker.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/agents/gsd-plan-checker.md)). No default spec angle on naming, versioning or error shape was found in the seven.
- **Architecture:** BMAD reviews an architecture document against a rubric that reads the project and warns against over-engineering ([rubric-architecture.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmod-method/doc-templates/rubric-architecture.md)). After code, superpowers' whole-branch reviewer asks about design decisions and integration ([code-reviewer.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/requesting-code-review/code-reviewer.md)).
- Inferred: where architecture is reviewed before code, some document states it. spec-kit's checklist even rejects implementation details in a spec ([specify.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/specify.md)).
- **Simplification:** EGM checks it on both sides, and its `egm-lite` diff check looks for deletable methods and abstractions ([egm-lite/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-lite/SKILL.md)). BMAD adds a simplify step after code ([simplify.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-dev/references/simplify.md)). GSD's code reviewer checks duplication and necessity ([gsd-code-reviewer.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/agents/gsd-code-reviewer.md)).
- **General best practices:** spec-kit researches them per technology while planning ([plan.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/plan.md)). mattpocock/skills checks code against standards files after the change ([code-review/SKILL.md, 688f28b](https://github.com/mattpocock/skills/blob/688f28b/skills/engineering/code-review/SKILL.md)). OpenSpec checks code patterns after the change, as suggestions only ([verify-change.ts, 4f1cfc7](https://github.com/Fission-AI/OpenSpec/blob/4f1cfc7/src/core/templates/workflows/verify-change.ts)).

### Changes since 2026-11-28

- The angles are almost unchanged. superpowers' builder check has no diff (tested 2026-12-25: `git diff --stat 22f0b46 HEAD -- skills`), and neither does OpenSpec's guide (tested 2026-12-25: `git diff --stat dff0188 HEAD -- docs/reviewing-changes.md`).
- EGM's full flow now requires each Blocker or Major to carry a checkable citation or be marked unverified ([commit ce340e5, 2026-12-08](https://github.com/google/elephant-goldfish-model/commit/ce340e5)).
- GSD now lets only the user close an open question ([commit 01b3f012, 2026-12-20](https://github.com/open-gsd/gsd-core/commit/01b3f012)).
- BMAD's separate architecture gate, present at `e435a22`, is gone at `2047f07`; the removing commit is dated 2026-11-23 on its branch ([commit 6c51411b](https://github.com/bmad-code-org/BMAD-METHOD/commit/6c51411b)).

## Which angles do compound-engineering-plugin and gstack use, and why did they change?

### CE's lenses

A full review always runs coherence and feasibility. The other lenses run on a condition ([persona-selection.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/persona-selection.md)).

| Lens | Checks | Runs when |
| --- | --- | --- |
| coherence | Contradictions, term drift, broken references, ambiguity | Always |
| feasibility | Whether the approach works with the project's real capabilities | Always |
| scope-guardian | Existing solutions, fit of scope to goals, unneeded abstractions | Every plan; other documents on signals such as more than 8 requirements |
| product | Right problem, cost of doing nothing, cheaper alternatives | The product position is unsettled or strategic |
| design | Interaction states, flows, accessibility | The document describes UI |
| security | Attack surface, access, data exposure, third-party trust | Auth, exposed endpoints, sensitive data or trust boundaries |
| adversarial | Tries to falsify premises, assumptions and decisions | For example 2 or more challengeable claims in a requirements document, high stakes, or a changed public contract |

- The checks come from the persona files: [coherence-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/coherence-reviewer.md), [feasibility-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/feasibility-reviewer.md), [scope-guardian-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/scope-guardian-reviewer.md), [product-lens-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/product-lens-reviewer.md), [design-lens-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/design-lens-reviewer.md), [security-lens-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/security-lens-reviewer.md), [adversarial-document-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/adversarial-document-reviewer.md).
- Every lens reads the document and may search the code and `git log`. Each finding needs a direct quote from the document ([subagent-template.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/subagent-template.md)).
- On a requirements document, feasibility keeps four checks: architecture conflicts, blocking assumptions about the environment, performance targets that conflict with the approach, and an existing capability that covers the need. It does not report missing implementation detail ([feasibility-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/feasibility-reviewer.md)).
- On a requirements document, the security lens asks only whether the stance is stated ([security-lens-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/security-lens-reviewer.md)).
- Each persona names what belongs to another lens. A contradiction about scope, for example, belongs to coherence ([scope-guardian-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/scope-guardian-reviewer.md)).

### gstack's reviews

- The CEO review covers premise, reuse, alternatives and scope mode, then sections such as architecture, security and tests. It reads git history, TODO markers and architecture docs ([plan-ceo-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-ceo-review/sections/review-sections.md.tmpl)).
- The engineering review opens with a scope challenge, then covers architecture, code quality, tests and performance. It checks proposed paths against existing interfaces ([plan-eng-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-eng-review/sections/review-sections.md.tmpl)).
- The design review exits when a plan has no UI ([plan-design-review/SKILL.md.tmpl, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-design-review/SKILL.md.tmpl)). The developer-experience review, which covers API, CLI and SDK design, exits when a plan has no such surface ([plan-devex-review/SKILL.md.tmpl, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-devex-review/SKILL.md.tmpl)).
- `/autoplan` has the author apply these viewpoints in one pass, then one model of another family reads the plan once ([autoplan/SKILL.md.tmpl, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/autoplan/SKILL.md.tmpl)).
- Inferred: gstack's engineering review assumes a plan with files and classes, so its file counts have nothing to work on in a spec without them.

### Reasons given for changing the set

- **Split, 2026-03-23:** CE replaced one generalist with separate personas because it caught surface issues and missed role-specific ones. It merged a separate skeptic into scope-guardian because both judged size ([2026-03-23-plan-review-personas-requirements.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/brainstorms/2026-03-23-plan-review-personas-requirements.md)).
- **Narrowed, 2026-05-05:** CE's reviewers were re-arguing on the plan what the brainstorm had settled ([compound-engineering-plugin PR 780, 2026-05-05](https://github.com/EveryInc/compound-engineering-plugin/pull/780)).
- **Trigger narrowed, 2026-08-23:** the product lens ran on almost every plan, because "alternatives exist" is true of any plan with a decision in it ([compound-engineering-plugin PR 1517, 2026-08-23](https://github.com/EveryInc/compound-engineering-plugin/pull/1517)).
- **Merged for routine plans, 2026-11-05:** one reviewer now applies coherence, feasibility and scope. Six scenarios, with 3 trials per host, reached the expected depth ([compound-engineering-plugin PR 2003, merged 2026-11-05](https://github.com/EveryInc/compound-engineering-plugin/pull/2003)). The reviewer passes to the full team on a consequence for money, access, sensitive data or a public contract ([depth.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/depth.md)).
- **Removed, then one reader, 2026-12-23:** gstack stopped starting reviewers on a normal `/autoplan`, arguing that a plan mistake can nearly always be fixed later ([gstack PR 5757, 2026-12-23](https://github.com/garrytan/gstack/pull/5757)). Later that day it added one outside reader, because no second opinion was left ([gstack PR 5815, merged 2026-12-23](https://github.com/garrytan/gstack/pull/5815)).

### Topics before and after code

- **Reuse:** CE's scope-guardian first asks whether existing code already solves part of the problem ([scope-guardian-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/scope-guardian-reviewer.md)). After code, a reviewer searches for equivalent helpers and names the symbol to use ([code-reuse-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-simplify-code/references/personas/code-reuse-reviewer.md)).
- **Reuse:** gstack's CEO review maps sub-problems to existing code and asks why any rebuild beats refactoring ([plan-ceo-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-ceo-review/sections/review-sections.md.tmpl)).
- **API design:** CE has a conditional code reviewer for externally used boundaries, covering breaking changes, versioning and error shapes ([persona-catalog.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-code-review/references/persona-catalog.md)). gstack rates the planned interface before code ([plan-devex-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-devex-review/sections/review-sections.md.tmpl)).
- **Architecture:** CE's feasibility lens raises it only when a consequential choice is open or actions conflict ([feasibility-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/personas/feasibility-reviewer.md)). gstack asks for a second, structurally different shape when a plan adds a module, service or boundary ([plan-eng-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-eng-review/sections/review-sections.md.tmpl)).
- **Simplification:** CE checks unneeded mechanisms before code, and runs a simplify step between implementation and code review ([ce-simplify-code/SKILL.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-simplify-code/SKILL.md)). gstack's code review excludes unrelated refactoring ([review/SKILL.md, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/review/SKILL.md)).
- **General best practices:** CE's code standards reviewer must cite a written project rule and may not apply generic ones ([project-standards-reviewer.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-code-review/references/personas/project-standards-reviewer.md)). CE researches outside practice while writing the plan ([deepening-workflow.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-plan/references/deepening-workflow.md)).

## What do published guides and human studies say about angles?

What studies measure about models is in the section on language models below.

### Guides

- An account of design docs at Google lists security, privacy and observability as concerns, and leaves the list to each team. Security and privacy get dedicated reviews there. It is a personal site, not an official guide ([Design Docs at Google, undated](https://www.industrialempathy.com/posts/design-docs-at-google/)).
- The USENIX SRE checklist opens with purpose, who is affected, whether a security or privacy review is needed, and alternatives. It asks whether a new system is right and whether owners of similar ones were consulted. Reviewers skip the sub-checklists that do not apply ([SRE Design Review Checklist, July 2019](https://usenix.org/sites/default/files/fall19_sre_checklist.pdf)).
- OWASP gives security its own checklist, which the product team fills in during design. Only designs that trip a trigger, such as new external exposure or sensitive data, go to specialists ([OWASP Secure by Design Framework, incubator project, read 2026-12-25](https://owasp.org/projects/secure-by-design-framework?tab=checklist)).
- Inferred: these guides make security a separate or conditional step, not one equal angle on every document.

### Separate perspectives against a checklist

- Perspective-based reading gives each reader a role: designer, tester or user. The original experiment found individuals significantly more effective with it, as reported by its replication ([Fabbri et al., 2004](https://www.cs.umd.edu/users/basili/publications/technical/T136.pdf)).
- Two student replications did not confirm the team effect (p = 0.33 and 0.14). They still found that perspectives and checklist each uncovered defects the other did not ([Fabbri et al., 2004](https://www.cs.umd.edu/users/basili/publications/technical/T136.pdf)).
- A later experiment on requirements, with over a hundred students, contradicts the original result ([Evaluating Defect Detection Techniques for Software Requirements Inspections, 2000, abstract only](https://api.openalex.org/works?search=perspective-based%20reading%20requirements%20inspection&per-page=15)).
- On UML design documents, 59 students did about equally well alone with either method, and three-person virtual teams did better with a checklist ([An experimental comparison of checklist-based reading and perspective-based reading, 2003, abstract only](https://doi.org/10.1109/isese.2002.1166934)).
- Inferred: "separate perspectives find more" is not settled. "Different readers find partly different defects" has more support, from Fabbri et al.

## How do the tools sort, filter and settle findings, and what problems are reported?

### Filtering and grading

| Tool | How a finding is graded or sorted | Overlap |
| --- | --- | --- |
| CE | Consequence test, then severity and a five-step confidence scale | Merged when one fix resolves both |
| superpowers | Already answered, minor, or the human's to answer | One reviewer |
| EGM | Blocker, Major or Nit; Nits do not block | A synthesizer deduplicates |
| spec-kit | CRITICAL to LOW, at most 50 in the table | One report |
| gstack engineering review | Severity and confidence 1–10; 3–4 goes to an appendix | Not stated in what was read |
| BMAD `bmad-review` | No ranking | Kept and noted as signal |

- CE admits a finding only when the document would cause a wrong outcome or avoidable work. It drops confidence 0 and 25, shows 50 as an observation and acts on 75 and 100. Agreement raises confidence by one step at most, never importance ([synthesis-and-presentation.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/synthesis-and-presentation.md)).
- superpowers asks the human only what they alone can answer and what changes the build ([brainstorming/SKILL.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/brainstorming/SKILL.md)).
- EGM's grades are in [egm-review-loop/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-review-loop/SKILL.md), its merging in [synthesizer.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/synthesizer.md). spec-kit's are in [analyze.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/analyze.md), and gstack's in [plan-eng-review sections, generated, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-eng-review/sections/review-sections.md).
- BMAD's review skill ranks nothing and treats overlap as signal ([bmad-review/SKILL.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/core-tools/bmad-review/SKILL.md)).
- **Empty results are disputed.** CE accepts zero findings ([synthesis-and-presentation.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/synthesis-and-presentation.md)). BMAD's adversarial lens demands at least ten ([lens-adversarial.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/core-tools/bmad-review/references/lens-adversarial.md)). Its evidence is a pilot on one code commit, and an agent triages the list afterwards ([BMAD-METHOD PR 2675, merged 2026-08-03](https://github.com/bmad-code-org/BMAD-METHOD/pull/2675)).

### Presenting and applying

- CE shows applied corrections, proposed fixes for one approval, and decisions only the user can make. Proposed fixes and decisions lead with a recommendation and the consequence of no change ([synthesis-and-presentation.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/synthesis-and-presentation.md)).
- CE requires each finding to be readable without opening the code ([ce-doc-review.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/guides/ce-doc-review.md)).
- gstack's engineering review finishes one choice before the next ([plan-eng-review sections, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/plan-eng-review/sections/review-sections.md.tmpl)).
- The main session edits, never the reviewer. By default, CE applies without asking only a proven correction that carries out a decision already in the document ([synthesis-and-presentation.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/synthesis-and-presentation.md)). EGM waits for the human before any edit ([egm-resolve/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-resolve/SKILL.md)). spec-kit's analysis never edits ([analyze.md, 571736d](https://github.com/github/spec-kit/blob/571736d/templates/commands/analyze.md)).

### Further rounds

| Tool | Rule |
| --- | --- |
| superpowers design | One check and one round of questions |
| gstack `/autoplan` | One read by an outside model, no second read |
| gstack CEO plan review | As many rounds as it takes, never on unchanged text |
| GSD plan checker | At most 3 revisions; escalates when the issue count does not fall |
| EGM review loop | Stops after two clean rounds in a row; asks the user at round 5 |
| CE | The user starts each round; only lenses whose area changed rerun, and coherence after any edit |

- Sources in table order: [brainstorming/SKILL.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/brainstorming/SKILL.md), [autoplan/SKILL.md.tmpl, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/autoplan/SKILL.md.tmpl), [spec-review.ts, 5e799b6](https://github.com/garrytan/gstack/blob/5e799b6/scripts/resolvers/spec-review.ts), [revision-loop.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/gsd-core/references/revision-loop.md), [egm-review-loop/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-review-loop/SKILL.md), [later-round-synthesis.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/later-round-synthesis.md) with [persona-selection.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/persona-selection.md).
- superpowers removed an earlier review loop of up to 3 rounds. Across 5 versions with 5 trials each, quality scores were the same with and without it, and it took about 25 minutes ([RELEASE-NOTES.md, 522986d, v5.0.6, 2026-03-24](https://github.com/obra/superpowers/blob/522986d/RELEASE-NOTES.md)). v7.0.0 brought back one fresh reader with a different job ([RELEASE-NOTES.md, 522986d, v7.0.0, 2026-10-09](https://github.com/obra/superpowers/blob/522986d/RELEASE-NOTES.md)).

### Reported problems

These are reports by single users or maintainers.

- **Growth:** one CE review changed 27 things in round 1 and proposed 20 more in round 2 ([compound-engineering-plugin PR 1953, merged 2026-10-30](https://github.com/EveryInc/compound-engineering-plugin/pull/1953)).
- **Partial reading:** GSD's checker passed 11 plans while saying it had not fully read 5. A re-read found 1 blocker and 5 warnings in those ([gsd-core issue 6280, 2026-11-17, open](https://github.com/open-gsd/gsd-core/issues/6280)).
- **Plan drift:** plan text that departed from its spec passed five task reviews, which compare code with the plan only ([superpowers issue 2688, 2026-11-12, open](https://github.com/obra/superpowers/issues/2688)).
- **Over-correction:** in GSD, 4 actionable findings in 4 plans led to all 30 plans being rewritten ([gsd-core issue 5125, 2026-09-29, open](https://github.com/open-gsd/gsd-core/issues/5125)).

## What do studies measure about language models reviewing requirements or designs?

### Misses and false alarms

- On real design proposals with maintainer reviews, the best of 23 agents scored 0.447 out of 1. Omissions were 58.0% of the deficiencies, and agents met 22.8% of those criteria ([Hamblin et al., arXiv 2605.30314v2, 2026-11-29](https://arxiv.org/abs/2605.30314)).
- Agents did best on local engineering checks such as interface contracts. They did worst on scope, rationale and decisions, at 11.1% ([Hamblin et al., arXiv 2605.30314v2, 2026-11-29](https://arxiv.org/abs/2605.30314)).
- On 13 requirements from a NASA challenge, Claude Opus 4.7 found a median 33% of the labelled issues, with a precision of 0.48. Recall ran from 0.13 to 0.50 over 100 runs of the same prompt ([Shefa et al., arXiv 2609.03230v1, 2026-09-03, section 4.1](https://arxiv.org/abs/2609.03230)). The abstract gives 47%, which the results attribute to GPT-5.
- In the same study every necessity issue was missed in all 100 runs, and the median miss rate for correctness was 0.89 ([Shefa et al., arXiv 2609.03230v1, 2026-09-03, section 4.2.2](https://arxiv.org/abs/2609.03230)).
- On seeded inconsistencies in short design documents, gpt-4o reached precision 0.99 and recall 0.96 with tables in Markdown. Recall fell to 0.33 at 6,000 to 7,000 Japanese characters ([Fukuda et al., arXiv 2509.09975v1, 2025-09-12, Tables II and V](https://arxiv.org/abs/2509.09975)).
- Inferred: models do better on literal mismatches than on judging purpose, from these three studies.

### One check at a time or all at once

- Anthropic advises a separate call per consideration ([Building effective agents, 2024](https://www.anthropic.com/engineering/building-effective-agents)). Liu notes that the guide offers no data for this ([Liu, arXiv 2610.27488v1, 2026-10-20](https://arxiv.org/abs/2610.27488)).
- On 47 public software design documents with nine seeded defects each, EGM's five-stage review took a mean of 9.03 minutes against 1.81 for one reviewer. Its recall was 6.4 adjusted points lower under one judging procedure, and not distinguishably lower under the other. Both saw the document only ([Farrag, arXiv 2611.32668v1, 2026-11-24](https://arxiv.org/abs/2611.32668)).
- Three agents with two checks each caught 0.08 to 0.10 more of the self-explaining defects than one agent with six, on three of four models. They raised more false alarms on all four and used 2.2 to 2.4 times the tokens. Balanced accuracy moved by 0.02 or less ([Liu, arXiv 2610.27488v1, 2026-10-20](https://arxiv.org/abs/2610.27488)).
- Telling each agent what the others judge cut added false alarms on the two Claude models, significantly on one ([Liu, arXiv 2610.27488v1, 2026-10-20, section 4.2](https://arxiv.org/abs/2610.27488)).
- Three draws of the undivided agent, keeping any flag, caught more than the team on all four models. This comparison was exploratory ([Liu, arXiv 2610.27488v1, 2026-10-20, section 4.3](https://arxiv.org/abs/2610.27488)).
- Limits: the material is short synthetic credit memos, and omissions and matters of judgement are not tested ([Liu, arXiv 2610.27488v1, 2026-10-20, sections 3.2 and 5](https://arxiv.org/abs/2610.27488)).
- On financial documents, asking for one error type per query raised average recall from 28.49% to 36.71% and cut precision from 36.89% to 15.83%. The models were small (8B and 14B), and results reversed when the document was split into chunks ([He et al., arXiv 2608.12342v1, 2026-06-03, Table 6](https://arxiv.org/abs/2608.12342)).

### The human reviewer

- In a crossover experiment, 34 students inspected requirements with and without ChatGPT. They scored about 8% higher without it, and saved no time with it. The credibility intervals overlap ([Broccia et al., arXiv 2608.21298v1, 2026-08-21, section 4](https://arxiv.org/abs/2608.21298)). The authors advise using a model after the person's own inspection ([Broccia et al., arXiv 2608.21298v1, 2026-08-21, section 5.2](https://arxiv.org/abs/2608.21298)).
- In a 2024 study, a model's precision against human judges rose from 0.13 to 0.32 on one project and from 0.50 to 0.88 on another. The judges had by then seen its verdict and explanation ([Lubos et al., arXiv 2408.10886, 2024-08-20, Table VI](https://arxiv.org/pdf/2408.10886)).
- Inferred: that rise may be persuasion as well as correction. The study does not separate the two.

### Repeated rounds

- With injected errors in 30 artifacts, 10 of them technical documents, a second round raised recall from 0.529 to 0.607. It cut precision from 0.297 to 0.204, and F1 fell from 0.376 to 0.303. One model was tested, with no human baseline ([arXiv 2603.16244v1, 2026-03, Table 1](https://arxiv.org/html/2603.16244v1)).
- On the same material a majority vote over three independent passes scored F1 0.393, against 0.376 for one pass ([arXiv 2603.16244v1, 2026-03](https://arxiv.org/html/2603.16244v1)).

## What did compound-engineering-plugin measure about its document reviewers?

All of these are the maintainers' own tests, mostly one run per scenario and host.

### What the tests found

- **Fewer questions is not success.** In a replay of one real review, user decisions fell from 10 to 4 on Claude and from 2 to 0 on Codex. Both were still graded failed for keeping unneeded findings ([2026-09-07-doc-review-remedy-ownership-eval-report.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-09-07-doc-review-remedy-ownership-eval-report.md)).
- **Silent edits can be noise too.** One Claude run made 17 corrections and asked nothing. The independent grader rejected it for an arbitrary threshold and duplicated rules ([2026-09-09-review-autonomy-live-eval-report.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-09-09-review-autonomy-live-eval-report.md)).
- **Naming the open question helped.** On one large review, decisions fell from 8 to 2 once each had to name the question only the user can settle ([2026-09-09-review-autonomy-live-eval-report.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-09-09-review-autonomy-live-eval-report.md)).
- **Filtering can go too far.** On one plan the Codex security reviewer returned nothing in 2 of 2 runs, having seen the defects and dropped them under the noise rules. A finding that traces a path to lost money, a breach or corrupted data is now always kept. Final lists naming both seeded bugs went from 4 of 6 to 6 of 6 runs ([compound-engineering-plugin PR 2013, 2026-11-05](https://github.com/EveryInc/compound-engineering-plugin/pull/2013)).

### Calibration

- CE replaced a 0.0–1.0 confidence score with fixed steps because models cluster on round numbers ([2026-04-21-001-refactor-ce-doc-review-anchored-confidence-scoring-plan.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-04-21-001-refactor-ce-doc-review-anchored-confidence-scoring-plan.md)).
- Requiring a named consequence for step 75 moved one plan from 21 decisions and 4 observations to 10 and 23. The scale rests on four documents and was never checked against outcomes ([confidence-anchored-scoring.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/solutions/skill-design/confidence-anchored-scoring.md)).
- CE withdrew its view that surplus findings are cheap to dismiss, after a review of 34 findings. It later added that batching still leaves the reader judging every item ([confidence-anchored-scoring.md, b48030f, corrections of 2026-08-13 and 2026-09-09](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/solutions/skill-design/confidence-anchored-scoring.md)).
- One unchanged document gave 14, 19, 6, 12, 8 and 6 user decisions across runs. CE advises at least 3 runs and a control with nothing to find ([ce-doc-review-calibration-patterns.md, b48030f, 2026-04-19](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/solutions/skill-design/ce-doc-review-calibration-patterns.md)).

### Who decides

- In one review of 27 findings, 8 of 16 distinct issues were already answered elsewhere in the document. Letting the agent apply fixes with "no real alternative" made it settle real product choices. Telling it to ask when unsure had no effect ([2026-08-12-003-fix-doc-review-decision-clustering-plan.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-08-12-003-fix-doc-review-decision-clustering-plan.md)).
- Both duplicate pairs sampled in that plan came from one persona working in another's angle. CE answered with a "not yours" list per angle ([2026-08-12-003-fix-doc-review-decision-clustering-plan.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/docs/plans/2026-08-12-003-fix-doc-review-decision-clustering-plan.md)).
- An audit of about 76 runs found that users picked the recommended "Apply all" on 6 of 6 batch questions. CE then cut three questions per round to one ([compound-engineering-plugin PR 1952, 2026-10-30](https://github.com/EveryInc/compound-engineering-plugin/pull/1952)).
- A proposed addition must now show that the work goes wrong without it or that adding it later is expensive, and a proposed cut always goes to the user ([compound-engineering-plugin PR 1953, merged 2026-10-30](https://github.com/EveryInc/compound-engineering-plugin/pull/1953)).

## How are claims about today's code and data checked, and how do findings stay settled?

### Claims about code and data

- In superpowers issue 2553, two specs had passed self-review. A check of the first against the code found 3 wrong and 7 partly wrong claims, and its new rule would have broken 216 of 241 real artifacts. The reporter proposed marking each claim CONFIRMED, WRONG or PARTIAL with evidence, before the user's review ([superpowers issue 2553, 2026-10-19](https://github.com/obra/superpowers/issues/2553)). The reporter closed it on 2026-11-04 as not planned (tested 2026-12-25: `gh api --method GET repos/obra/superpowers/issues/2553` and `.../timeline`).
- A second report covers stored data: a validator that 4 real records would fail, a field whose meaning had changed, and a list field that held a string. It proposes the smallest query on real data that would refute the assumption ([superpowers issue 2653, 2026-11-01, open](https://github.com/obra/superpowers/issues/2653)).
- An earlier proposal asked for a cited file behind each claim about the current system, or an "assumption" label ([superpowers PR 1891, 2026-07-02](https://github.com/obra/superpowers/pull/1891)). It was closed unmerged as stale; the maintainer called the failure real ([closing comment, 2026-09-26](https://github.com/obra/superpowers/pull/1891#issuecomment-5850601724)).
- Another issue notes that a claim-by-claim audit cannot see what a spec never mentions, such as a collision with something that exists ([superpowers issue 2066, 2026-08-01](https://github.com/obra/superpowers/issues/2066)).
- superpowers' current builder check asks for no comparison with code or data ([builder-check-prompt.md, 522986d](https://github.com/obra/superpowers/blob/522986d/skills/brainstorming/builder-check-prompt.md)).
- GSD searches live source for each symbol a plan cites, by default. A missing symbol needs the author's acknowledgement and does not block. Symbols the plan will create are listed apart, and so is what could not be checked ([22-plan-drift-guard.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/docs/adr/22-plan-drift-guard.md)). That it shipped rests on the record's own note.
- EGM's `codebase_details` reports a false description of current code as a Blocker, and does not flag files the plan proposes ([codebase_details.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/agents/codebase_details.md)). It runs only on the detailed implementation part ([review.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/docs/designs/review.md)).

### Reasons for the reviewers

- EGM uses fresh reviewers because an author model shows confirmation bias. It runs the simplicity check again after the critic, to remove defensive additions the reviews caused ([review.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/docs/designs/review.md)).
- EGM puts a synthesizer between reviewers and main session because 6 to 12 parallel reviewers flood it with duplicates ([synthesizer.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/docs/designs/synthesizer.md)).
- GSD uses separate agents to give each a fresh context window, and names coordination and model spend as costs ([multi-agent-orchestration.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/docs/explanation/multi-agent-orchestration.md)).
- EGM records a failed reviewer as "not run", never as zero findings ([egm-review-loop/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-review-loop/SKILL.md)).

### Keeping a finding settled

- EGM labels each finding propose, contest, escalate or decline. A contest must cite evidence the reviewer could have read ([egm-resolve/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-resolve/SKILL.md)). Escalated findings depend on facts outside the document and are listed first for the user ([commit 75d562c, 2026-10-25](https://github.com/google/elephant-goldfish-model/commit/75d562c)).
- EGM does not reopen a contested or recorded finding, but reopens a fixed one that returns. It does not wait for zero findings, because fresh reviewers sample differently each round ([egm-review-loop/SKILL.md, b60338c](https://github.com/google/elephant-goldfish-model/blob/b60338c/skills/egm-review-loop/SKILL.md)).
- GSD records each finding in the plan as adopted, deferred or rejected with a reason, in an append-only section. Later rounds add rows and never edit earlier ones ([3806-review-dispositions-ledger.md, a6e9f25](https://github.com/open-gsd/gsd-core/blob/a6e9f25/docs/adr/3806-review-dispositions-ledger.md)).
- CE suppresses a rejected finding only while the evidence behind the rejection is current, and names what it suppressed ([later-round-synthesis.md, b48030f](https://github.com/EveryInc/compound-engineering-plugin/blob/b48030f/skills/ce-doc-review/references/later-round-synthesis.md)).

## Open questions

- **Separate reviewers against one, on a software spec.** One study found compares EGM's staged personas with one reviewer, on the document alone and with seeded defects ([Farrag, arXiv 2611.32668v1, 2026-11-24](https://arxiv.org/abs/2611.32668)). No study found compares them when the reviewers can read the code. CE has no such evaluation on a large set of documents.
- **What each angle contributes.** No repository or study read measures what is lost by removing one angle.
- **Best number of reviewers for a spec.** The reviewer-count studies found concern code inspection. No source read gives evidence for a number on specs.
- **How findings affect the person ruling on them.** No study found measures their number, order or wording.
- **Repeated rounds with fixes in between, on a real spec.** No measurement was found in the studies or in the EGM, GSD and gstack files read.
- **Effect on the later code.** No source found links spec-review findings to defects after implementation.

## Method

- The user confirmed the brief. The last three sub-questions were added after confirmation.
- Researcher 1 covered the first seven repositories; researcher 2 compound-engineering-plugin and gstack.
- Researcher 3 covered published guides and human studies; researcher 4 the handling of findings, rounds and reported problems.
- Researcher 5 covered studies of language models; researcher 6 compound-engineering-plugin's evaluation reports and plans; researcher 7 claims about code and data, and the design reasons in GSD and EGM.
- Repositories were read at the listed commits and trackers read-only. No review prompt was run.
- Shefa et al. and He et al. were read in part. Figures from arXiv 2603.16244 were read through a page-extraction tool.
- A separate check on 2026-12-25 compared the notes' quotes with the nine repositories at the listed commits, opened the cited issues and pull requests and the main papers for their key figures, and repeated the searches behind the Answer's "nothing found" claims. It narrowed eight claims, replaced the claim that no study tests separate reviewers on a software spec, and added that study. It did not check the human-study abstracts, the published guides, or every quote from an issue or a paper.
