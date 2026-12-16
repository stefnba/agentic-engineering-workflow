---
question: "How do agent-workflow skills and published practice build throwaway prototypes before work is specified, for backend or API code and for frontend UI design, and how does what the human picks reach the document written next?"
researched: "2026-12-16"
versions: "mattpocock/skills v1.3.2 and main 0cf239c; open-gsd/gsd-core v1.25.0 and next ab3c89e; obra/superpowers v7.1.0; bmad-code-org/BMAD-METHOD v7.2.1 and main 466d382; github/spec-kit v1.5.1; Fission-AI/OpenSpec v2.4.1; google/elephant-goldfish-model v0.2.0"
---

# Throwaway prototype, spike and sketch skills, and how the pick reaches the next document

## Answer

- Four of the seven named repositories ship a prototype step before or beside specification; spec-kit core, OpenSpec and elephant-goldfish-model do not. The table compares their steps on the brief's points.

| Skill | Backend or logic prototype | UI prototype and variants | Where the code lives | How the pick reaches the next document |
| --- | --- | --- | --- | --- |
| mattpocock `prototype` (v1.3.2, main 0cf239c) | One HTML page around a pure JS logic module; no variants | 3 structurally different variants by default, capped at 5, switched by `?variant=` on an existing route | Committed to a never-merged `prototype/<name>` branch | Verdict in the issue or a commit; `to-spec` reads the conversation and inlines only logic snippets |
| gsd-core `/gsd:spike` (v1.25.0) | 2–5 Given/When/Then experiments in the project's stack; comparison spikes build several approaches | None | `.planning/spikes/NNN-name/`, committed on the current branch | Wrap-up generates a `spike-findings-<project>` skill that later phases read by path |
| gsd-core `/gsd:sketch` (v1.25.0) | None | One HTML file per design question, 2–3 variants as tabs, never more than 4 | `.planning/sketches/NNN-name/`, all variants kept | `winner:` in frontmatter, then a `sketch-findings-<project>` skill that `ui-phase` treats as locked |
| superpowers `brainstorming` (v7.1.0) | One throwaway spike, no tests; location not stated | Visual companion HTML screens with side-by-side options | `.superpowers/brainstorm/<session>/` or `/tmp` | Pick made in chat, written into the design doc's Approaches part |
| BMAD (v7.2.1) | `prototype-plan` with an optional options table, then one build | 3–6 HTML design directions, then 2–4 key screens | `.working/`; the plan names where code goes | The plan's Outcome section or a lessons note, read when the initiative is written |

- **Backend work: sources agree on one narrow question per prototype and a written verdict, and split on keeping the code.** Hunt and Thomas (2003), a 2026-05-19 practitioner tip and agranado2k's `prototype` throw the code away, and Shore (2008) throws it away or checks it in as documentation. mattpocock (since 2026-07-10) and gsd-core keep it as a record, Willison (2025) quarantines it in a separate repository, and OpenAI's ExecPlan cookbook (undated) keeps it additive. Among the skills found, only gsd-core comparison spikes and Hermes `spike` build backend variants to compare.
- **UI work: most multi-variant mechanisms found are for UI, with counts from 1 to 6.** In mattpocock, gsd-core and superpowers the human compares the variants in a browser. No vendor doc opened describes a throwaway multi-variant step. Anthropic documents building from a pasted mockup and checking the build against it. OpenAI documents an image attached to a new chat.
- **The hand-off takes five forms, and none writes a picked prototype as acceptance criteria.** The forms are a generated skill read by path (gsd-core), a branch link plus verdict (mattpocock), prose in the design doc (superpowers), a plan section (BMAD), and text wireframes signed off inside `spec.md` (spec-kit `wiremark`, after the spec exists); the `wiremark` sign-off is the nearest to requirements. One practitioner post (Hilton, July 2026) follows a throwaway UI prototype with a picked tracer-bullet slice whose acceptance test becomes a task file; the prototype itself does not become the test.
- **The most reported problem is UI decisions lost between the approved prototype and the build.** mattpocock #1306 (2026-10-20) and gsd-core #5864 (2026-11-03) each shipped a screen unlike the approved one. Inferred from both reports: every later check compared the build with prose, not with the prototype. Other reports cover prototype code copied into production (mattpocock #1445), the prototype step skipped or bypassed, variants that look alike, and servers the harness kills. The fixes for these are open or untested on a real run as of 2026-12-16.
- **The evidence on whether prototyping before a spec helps is thin.** Two small studies of student designers found that parallel prototypes beat serial ones (Dow et al. 2010, Murphy et al. 2022), but neither study tests agent-built prototypes. The rest is maintainer docs, issue reports and practitioner opinion.
- **Harness support:** both Claude Code and Codex document worktrees and subagents for parallel work (docs only, not tested). gsd-core's source text is written for Claude Code and rewritten for Codex at install. superpowers' visual companion runs in foreground mode on Codex, which its start script detects itself.

## How mattpocock/skills `prototype` works, and what changed between v1.3.2 and main

**When it runs**

- The skill is model-invoked as well as typed as `/prototype`. Its description triggers on wanting to "sanity-check whether a state model or logic feels right, or explore what a UI should look like" ([SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/prototype/SKILL.md)).
- The docs page places it where grilling cannot settle a question: "Stop grilling, build the throwaway version, look at it, then answer in one line" ([docs/engineering/prototype.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/docs/engineering/prototype.md)).
- `wayfinder` calls it for a `prototype` ticket, and `ask-matt` routes to it as a detour bridged by `/handoff` ([wayfinder/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/wayfinder/SKILL.md); [ask-matt/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/ask-matt/SKILL.md)).

**LOGIC and UI branches**

- The LOGIC branch covers "business logic, state transitions, or data shape", including "I want to feel out what the API should look like before writing it" ([LOGIC.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/prototype/LOGIC.md)).
- LOGIC builds "One file, plain HTML/CSS/JS: no framework, no bundler, no server". Inside it, a pure module "could be lifted out and dropped into the real codebase later" (same file).
- The page shows a state panel, free-play buttons and one guided scenario per tab. LOGIC.md states no variant count (same file).
- The logic branch built a terminal app until commit 6bcbcb0 (2026-07-17); the docs page says a terminal app needs the repo cloned and a runtime installed (tested 2026-12-16 by the researcher: `gh api --method GET "repos/mattpocock/skills/commits?path=skills/engineering/prototype"`).
- The UI branch says: "Default to **3 variants**. More than 5 stops being radically different and starts being noise, so cap there." Variants must differ in layout, information hierarchy or primary affordance ([UI.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/prototype/UI.md)).
- UI variants preferably mount on an existing route behind `?variant=`, with a floating switcher bar. A new throwaway route such as `/prototype/<name>` is the last resort. The human flips between variants in the browser (same file).
- Inferred: the skill builds no runnable service for backend or API questions; it models them in JS inside HTML, whatever the project's language. This rests on the LOGIC.md form and portable-module findings.

**Where the code lives and how it is discarded**

- Rule 6 says to fold the validated decision into the real code, then "commit it to a throwaway branch, out of main, and leave a context pointer to that branch on the implementation issue" ([SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/prototype/SKILL.md)). The docs page names the branch `prototype/<name>` and says "never merge it".
- The rule changed from deleting the prototype to keeping it on a branch in PR #488, merged 2026-07-10 ([PR #488](https://github.com/mattpocock/skills/pull/488)).
- The UI switcher is gated on `process.env.NODE_ENV !== 'production'` "so a stray prototype merge can't ship the bar to users". UI.md calls promoting the prototype straight to production an anti-pattern ([UI.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/prototype/UI.md)).

**Where the verdict goes**

- SKILL.md rule 6: "Capture the answer too (the verdict and the question it settled) in the issue or a commit." The docs page adds an ADR as a third home.
- Under wayfinder, the answer becomes a resolution comment on the closed ticket plus a pointer under the map's `## Decisions so far` heading ([wayfinder/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/wayfinder/SKILL.md)).
- `to-spec` "takes the current conversation context and codebase understanding". It may inline a prototype snippet only when it "encodes a decision more precisely than prose can (state machine, reducer, schema, type shape)" ([to-spec/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/to-spec/SKILL.md)). `to-tickets` has the same exception.

**Changes between v1.3.2 and main**

- Main is 66 commits ahead of v1.3.2. In the prototype folder only SKILL.md changed; LOGIC.md, UI.md and the docs page are identical (tested 2026-12-16: `gh api --method GET "repos/mattpocock/skills/compare/v1.3.2...0cf239c"`).
- Commit 328fd0e (PR #1545, 2026-12-04) cut the one-line branch summaries, so "the agent now has to read the file for its branch". Commit e007eb3 (PR #1549, same day) made wayfinder's prototype tickets follow the skill ([.changeset/prototype-read-branch-file.md](https://github.com/mattpocock/skills/blob/0cf239c/.changeset/prototype-read-branch-file.md); [.changeset/wayfinder-prototype-tickets.md](https://github.com/mattpocock/skills/blob/0cf239c/.changeset/wayfinder-prototype-tickets.md)).
- These changes are unreleased; the latest release is still v1.3.2 (tested 2026-12-16: `gh api --method GET repos/mattpocock/skills/releases/latest`).

**Harness reliance**

- The skill text uses plain files, a branch and an issue comment. Each skill ships an `agents/openai.yaml` with Codex display metadata (tested 2026-12-16: `gh api --method GET "repos/mattpocock/skills/contents/skills/engineering/prototype/agents/openai.yaml?ref=0cf239c"`).
- `wayfinder` invokes it with "Call the Skill tool with "prototype"", which names a Claude Code tool ([wayfinder/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/wayfinder/SKILL.md)).

## How gsd-core `/gsd:spike` and `/gsd:sketch` work

**When they run**

- The how-to recommends spike, wrap-up, sketch, wrap-up, then discuss-phase and plan-phase "when you are uncertain about both technical feasibility and visual direction" ([docs/how-to/spike-and-sketch.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/docs/how-to/spike-and-sketch.md)).
- Spike "Does not require prior new-project setup" ([commands/gsd/spike.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/commands/gsd/spike.md)). `/gsd:explore` offers sketch when "Design direction unclear" ([explore workflow, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/explore.md)).

**What spike builds**

- Spike breaks the idea into "2-5 independent questions", each framed as Given/When/Then, ordered so the one "most likely to kill the idea runs first" ([workflows/spike.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/spike.md)).
- A "comparison" spike answers one question with several approaches, built back to back and then compared head to head (same file).
- Spikes use "the project's language/framework by default" and hardcode everything. The default output is "something the user can interact with"; stdout is for facts and benchmarks (same file).
- "Never declare VALIDATED after a single happy-path test." Verdicts are VALIDATED, INVALIDATED or PARTIAL (same file).

**What sketch builds**

- Sketch breaks the idea into "2-5 design questions" and builds an `index.html` per question "with 2-3 variants": dramatic differences first, refinements after ([workflows/sketch.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/sketch.md)).
- Variants are "**Never more than 4**", shown as tabs by default, with "Synthesis" tabs when the user cherry-picks ([references/sketch-variant-patterns.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/references/sketch-variant-patterns.md)).
- Sketches are plain HTML with inline CSS and JS, and "Every interactive element in a sketch must respond to interaction", with a faked backend ([references/sketch-interactivity.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/references/sketch-interactivity.md)).
- The human opens the file and is asked "Which variant feels right? Or cherry-pick elements across variants." (workflows/sketch.md).

**Where the code lives**

- Code lives in `.planning/spikes/NNN-name/` and `.planning/sketches/NNN-name/` and is committed on the current branch, because `commit_docs` defaults to true (workflows/spike.md).
- Sketch keeps all variants: "winner marked, not others deleted" (workflows/sketch.md). Neither workflow creates a branch or worktree.
- Spike wrap-up copies source into the findings skill and writes reference files as "an **implementation blueprint**" with "key code snippets extracted from the spike source" ([workflows/spike-wrap-up.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/spike-wrap-up.md)).
- Inferred: spike code can reach production through the blueprint snippets, and only the `.planning/` folder separates it. This rests on the copy and blueprint findings and the absence of any guard in the workflows read.

**Where the verdict goes**

- Each spike README carries `verdict:` in its frontmatter, a row in `.planning/spikes/MANIFEST.md`, and a commit subject. Preferences the user voices become per-idea "Requirements", "Non-negotiable for the real build" (workflows/spike.md).
- Each sketch records `winner: "B"` in README frontmatter, a star on the winning tab, and a MANIFEST "Winner" column (workflows/sketch.md).
- Files read did not change between v1.25.0 and next ab3c89e (tested 2026-12-16 by the researcher: `git diff --stat v1.25.0 origin/next` over the 13 spike and sketch files, empty output).

**Harness reliance**

- The source text uses Claude Code's `AskUserQuestion`, `.claude/skills/`, `CLAUDE.md` and `Skill(...)` ([workflows/spike-wrap-up.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/spike-wrap-up.md)).
- The installer rewrites this for Codex: `AskUserQuestion` becomes `request_user_input` with a `--text` fallback, and `.claude` becomes `.codex` ([bin/install.js, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/bin/install.js)).
- The sketch viewing step uses `open`, a macOS command (workflows/sketch.md).

## Other prototype, spike and sketch steps in the named repositories

**superpowers v7.1.0**

- No separate prototype skill exists; the spike and the visual companion live inside `brainstorming` (tested 2026-12-16: `gh api --method GET "repos/obra/superpowers/git/trees/v7.1.0?recursive=1"`).
- "Spikes get no tests or minimal ones, aren't bulletproof, and skip the plan, implementation, and review process." A kept spike "stays labeled throwaway, and keeping what it produced is a new request that comes back through this gate" ([brainstorming/SKILL.md, v7.1.0](https://github.com/obra/superpowers/blob/v7.1.0/skills/brainstorming/SKILL.md)).
- The visual companion serves "mockups to react to, side-by-side options, and throwaway prototypes they can click" (same file).
- Screens are HTML under `.superpowers/brainstorm/<session>/` with `--project-dir`, else in `/tmp`, and the user is told to gitignore `.superpowers/` ([visual-companion.md, v7.1.0](https://github.com/obra/superpowers/blob/v7.1.0/skills/brainstorming/visual-companion.md)).
- On Codex the start script detects `CODEX_CI` and switches to foreground mode itself, because "Codex reaps background processes"; no extra flags are needed (same file).

**BMAD-METHOD v7.2.1**

- The help topic offers five routes, including "John (`prototype-plan`) → `bmad-build`" and Sally's HTML mockups. It warns: "Never let a throwaway prototype accidentally become production code with no spec" ([help/prototyping.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/skills/method/bmod-method/help/prototyping.md)).
- The `prototype-plan` template (v1.3.0) sets a kill criterion "written before anything is built". It has an optional "Options to compare" table and a "Where to build" section ([template-prototype-plan.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/skills/method/bmod-method/doc-templates/template-prototype-plan.md)).
- Its Outcome section holds "The verdict first (proven, disproven or conditional)" and "the decision to keep, throw away or drop" (same file).
- A BMAD scenario carries the lessons into a note such as `floor-plan-notes.md`, from which the product owner writes the initiative ([docs/scenarios/turn-a-prototype-into-a-product.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/docs/scenarios/turn-a-prototype-into-a-product.md)).
- Sally produces "3–6 distinct visual directions at `.working/direction-{name}.html`" ([assets/design-directions.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/skills/method/bmad-agent-ux-designer/assets/design-directions.md)). She then builds interactive key screens "for the 2–4 load-bearing surfaces" ([assets/key-screens.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/skills/method/bmad-agent-ux-designer/assets/key-screens.md)).
- At Finalize, lasting artifacts are promoted to `mockups/`, and throwaways stay in `.working/` ([references/creative-tools.md, main 466d382](https://github.com/bmad-code-org/BMAD-METHOD/blob/466d3822ba28eeff215d08a52500b2aa4df06cf3/skills/method/bmad-agent-ux-designer/references/creative-tools.md)). Mockups show in a native host artifact tool when one exists, else open with `open`, `xdg-open` or `start` (same file).
- Tag v7.2.1 holds these files with blob SHAs identical to main 466d382; main differs only in `README.md` (tested 2026-12-16: `gh api --method GET repos/bmad-code-org/BMAD-METHOD/compare/v7.2.1...466d382`).

**spec-kit v1.5.1, OpenSpec v2.4.1, elephant-goldfish-model v0.2.0**

- spec-kit core has no prototype, spike, sketch, mockup or wireframe path (tested 2026-12-16: tree grep of `github/spec-kit` at v1.5.1).
- The spec-kit community catalog lists UI extensions such as `wireframe` v0.1.1 and `wiremark` v0.1.0. Both run after `/speckit.specify` (tested 2026-12-16: `gh api --method GET repos/github/spec-kit/contents/extensions/catalog.community.json`; [wireframe README](https://github.com/TortoiseWolfe/spec-kit-extension-wireframe)).
- OpenSpec's explore skill says "Never implement code in Explore". It may "Suggest spikes or investigations" and uses ASCII diagrams ([openspec-explore/SKILL.md, v2.4.1](https://github.com/Fission-AI/OpenSpec/blob/v2.4.1/skills/openspec-explore/SKILL.md)).
- No elephant-goldfish-model skill contains `prototyp|spike|sketch|mockup|wirefram|throwaway` (tested 2026-12-16: `gh api --method GET repos/google/elephant-goldfish-model/contents/skills/<name>/SKILL.md?ref=v0.2.0`, 0 matches per skill).

## Published advice on backend and API prototypes with coding agents

**Vendors**

- Claude Code's best-practices page has no prototype or spike step. It advises "Interview me until you could write the spec, then write it to SPEC.md", then building in a fresh session ([Claude Code docs, Best practices, fetched 2026-12-16](https://code.claude.com/docs/en/best-practices)).
- OpenAI's ExecPlan cookbook puts prototyping inside the plan: "use milestones to implement proof of concepts" and "Clearly label the scope as "prototyping"" ([OpenAI Cookbook, "Using PLANS.md", undated](https://developers.openai.com/cookbook/articles/codex_exec_plans)).
- The cookbook records findings in the plan's `Surprises & Discoveries` and `Decision Log` sections. It says "Keep prototypes additive and testable" and to "retire one safely with tests" (same page).
- OpenAI's use case recommends a prototype for "Early product ideas where a working prototype will answer more than a written plan", with a "1h" time horizon ([OpenAI, "Get from idea to proof of concept", undated](https://learn.chatgpt.com/use-cases/idea-to-proof-of-concept)).

**Practitioners**

- Willison defines research tasks as answering questions "without making modifications to a project that you plan to keep" ([Simon Willison, 2025-10-05](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/)). He runs them in "a separate, dedicated repository", one folder with a report per project, in both Claude Code and Codex ([Simon Willison, 2025-11-06](https://simonwillison.net/2025/Nov/6/async-code-research/)).
- Kjetil J.D. advises: "timebox a spike, extract what you learned, then `git stash` and build for real in a fresh session" ([Tip #35, 2026-05-19](https://kjetiljd.github.io/ai-for-coding/tips/035-spike-first-build-second/)).
- Harper Reed's workflow has no prototype step; it goes from idea honing to `spec.md` to a plan ([harper.blog, 2025-02-16](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/)).

**Classic practice**

- Shore and Warden: "stop working on the spike as soon as it answers that question". The code is thrown away, checked in as documentation, or shared ([The Art of Agile Development, 1st ed., 2008](https://www.jamesshore.com/v2/books/aoad1/spike_solutions)).
- Hunt and Thomas: "Prototypes are designed to be thrown away". A tracer bullet is a thin end-to-end path that is kept and grown ([Artima interview, 2003-04-21](https://www.artima.com/articles/tracer-bullets-and-prototypes)).

**Where they agree and disagree**

- Inferred: the sources agree on a narrow question and a written result, and differ on the code. Hunt and Thomas and J.D. discard it, Shore discards it or checks it in as documentation; Willison quarantines it by repository; the OpenAI cookbook keeps it additive. This rests on the findings above.
- No source opened gives a token budget, a mechanical check that keeps prototype code out of production, or advice to build backend variants in parallel and compare them.

## Published advice on frontend UI prototypes with agents and AI design tools

- Claude Code advises pasting a screenshot of the design into the prompt and checking the result with "A browser screenshot next to the mockup" and `/verify` ([Claude Code docs, Best practices, fetched 2026-12-16](https://code.claude.com/docs/en/best-practices)).
- Anthropic's `frontend-design` skill compares layout ideas as "one-sentence prose descriptions and ASCII wireframes" before writing code ([claude-plugins-official, frontend-design SKILL.md, main, fetched 2026-12-16](https://raw.githubusercontent.com/anthropics/claude-plugins-official/main/plugins/frontend-design/skills/frontend-design/SKILL.md)).
- OpenAI's use case generates "visual concepts, UI mockups, asset directions, and variants with `gpt-image-2`" with no count. The hand-off is to "start a new chat, and attach the final image you want to implement" and to verify with Playwright ([OpenAI, idea to proof of concept, undated](https://learn.chatgpt.com/use-cases/idea-to-proof-of-concept)).
- NN/G tested ten AI prototyping tools and found them "best suited for ideation, concept exploration, and early-phase prototype testing". It also found "The higher the fidelity of the attached file, the more accurately the design was translated" ([NN/G, 2025-10-24, reviewed 2026-08-19](https://www.nngroup.com/articles/ai-prototyping/)).
- NN/G says vague prompts "may be fine for exploring diverse ideas in the early design phase" but fail for precise work ([NN/G, 2025-12-05](https://www.nngroup.com/articles/vague-prototyping/)).
- Inferred: no vendor or tool doc opened states how a picked image or mockup becomes spec text. This rests on the Anthropic, OpenAI and NN/G findings above and the Stitch and v0 findings under the evidence section.

## Problems users report

**mattpocock/skills**

- #1306 (open, 2026-10-20): four UI prototype rounds went through `to-spec`, `to-tickets` and `implement-spec` to 27 green tickets. The result "looked nothing like the approved prototype, with 16 problems". The causes given are that rule 6 records only the verdict, that `to-spec` admits only logic snippets, and that "Nobody looked" at the built page ([issue #1306](https://github.com/mattpocock/skills/issues/1306)).
- #1445 (open, 2026-11-18, by the maintainer): "An implementer subagent ... copied the prototype branch's code almost verbatim" ([issue #1445](https://github.com/mattpocock/skills/issues/1445)).
- #1541 (closed 2026-12-04): "Over three `/prototype` runs on a UI question, none read `UI.md` in full" ([issue #1541](https://github.com/mattpocock/skills/issues/1541)).
- #540 (closed 2026-12-04): wayfinder closed a prototype ticket "with prose" ([issue #540](https://github.com/mattpocock/skills/issues/540)).
- #1020 (open, 2026-09-03): referenced prototype branches "can never be deleted without breaking those links" ([issue #1020](https://github.com/mattpocock/skills/issues/1020)).
- #1019 (closed 2026-10-07): a reporter saw a hidden built-in Claude Code `prototype` skill in 2.1.221 that breaks the short name `/prototype` ([issue #1019](https://github.com/mattpocock/skills/issues/1019)).
- The merged fixes PR #1545 and PR #1549 both say "Not yet tried on a real run" ([PR #1545](https://github.com/mattpocock/skills/pull/1545); [PR #1549](https://github.com/mattpocock/skills/pull/1549)).

**open-gsd/gsd-core**

- #5864 (closed not planned 2026-11-16): sketch wrap-up turns the approved sketch into prose, "No agent opens the sketch or an image of it", and the shipped screen was "nowhere near" it. Triage said the workflows "have no screenshot or headless-browser capability today" ([issue #5864](https://github.com/open-gsd/gsd-core/issues/5864)).
- #6599 (open, 2026-11-24): flow variants all opened on the same first screen, so the options "aren't changing anything on the screen" ([issue #6599](https://github.com/open-gsd/gsd-core/issues/6599)).
- #6603 (open, 2026-11-24): CONTEXT.md asked for "2–3 mockup directions before any code", but `ui-phase` went on without a sketch ([issue #6603](https://github.com/open-gsd/gsd-core/issues/6603)).
- #6605 (open, 2026-11-24): wrap-up asked again about sketches whose winners were recorded, and sent "21 open questions" back to the user ([issue #6605](https://github.com/open-gsd/gsd-core/issues/6605)).
- #6607 (open, 2026-11-24): the user wanted to compare variants rather than choose between described styles ([issue #6607](https://github.com/open-gsd/gsd-core/issues/6607)).
- #7219 (open, 2026-12-16): the CLAUDE.md routing line to the findings skill can land in a generated section and be dropped ([issue #7219](https://github.com/open-gsd/gsd-core/issues/7219)).
- The four approved sketch enhancements (#6599, #6603, #6605, #6607) were all still open on 2026-12-16, after v1.25.0 shipped on 2026-12-12 (tested 2026-12-16: `gh api --method GET repos/open-gsd/gsd-core/releases`).

**Other repositories**

- superpowers #2725 (open, 2026-11-21): companion choice events "never reach the events file the agent reads" ([issue #2725](https://github.com/obra/superpowers/issues/2725)).
- superpowers #2734 (open, 2026-11-24): on Antigravity CLI the companion server "is automatically terminated (reaped) by the runner" ([issue #2734](https://github.com/obra/superpowers/issues/2734)).
- BMAD #3053 (closed 2026-11-27): `bmad-ux` rendered mockups "with invented visuals" on projects with no visual identity. v7 made mockups on demand ([issue #3053](https://github.com/bmad-code-org/BMAD-METHOD/issues/3053)).
- spec-kit #1418 (closed stale 2026-10-12) asks how to give UI designs to a tool that "only accepts textual input" ([issue #1418](https://github.com/github/spec-kit/issues/1418)).
- Inferred: the two shipped-mismatch reports (#1306, #5864) share a mechanism. The human approves a visual artifact by using it, a later step turns it into prose, and later checks compare the build with that prose. This rests on #1306 and #5864.
- Inferred: independent evidence is narrower than the issue count, because one reporter filed the five gsd-core approved asks (from the author fields the researcher read on #6599, #6603, #6605, #6607 and #6611).

## How each prototype step hands the pick to the next document

**gsd-core v1.25.0**

- Sketch wrap-up asks per sketch "Include / Exclude / Partial / Let me look at it", copies the winning HTML into `sources/`, and writes `references/<area>.md` with "what was chosen, why it won over alternatives" ([workflows/sketch-wrap-up.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/sketch-wrap-up.md)).
- Spike wrap-up's `auto_include` step takes every unprocessed spike without asking: "Include all unprocessed spikes automatically." ([workflows/spike-wrap-up.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/spike-wrap-up.md)).
- `ui-phase` tells the researcher that sketch decisions "should be treated as locked — not re-asked" and passes the skill path ([workflows/ui-phase.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/ui-phase.md)). The UI checker's file list names UI-SPEC.md and CONTEXT.md but not the sketch findings (same file).
- The UI-SPEC.md template has no field naming a sketch or a source (tested 2026-12-16: `gh api --method GET "repos/open-gsd/gsd-core/contents/gsd-core/templates/UI-SPEC.md?ref=v1.25.0"` grepped for `source|sketch`).
- `discuss-phase` loads both findings skills into `<prior_decisions>` and marks matching gray areas pre-answered ([workflows/discuss-phase.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/discuss-phase.md)).
- `plan-phase` passes both skills to the planner, and its coverage check traces only CONTEXT.md `<decisions>` D-IDs ([workflows/plan-phase.md, v1.25.0](https://github.com/open-gsd/gsd-core/blob/v1.25.0/gsd-core/workflows/plan-phase.md)).
- Inferred: in gsd-core the pick is a locked decision held by reference, not restated in UI-SPEC.md and not written as acceptance criteria. This rests on the ui-phase, UI-SPEC template and plan-phase findings.

**superpowers v7.1.0**

- The spike's whole hand-back rule is "Bring what the spike taught you back into the conversation." ([brainstorming/SKILL.md, v7.1.0](https://github.com/obra/superpowers/blob/v7.1.0/skills/brainstorming/SKILL.md)).
- The design doc at `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md` has an Approaches part with "which one they picked, and why. They pick in the conversation, before you write the doc." (same file).
- Click events land in `state_dir/events`, which "is cleared automatically when you push a new screen". "The terminal message is the primary feedback" ([visual-companion.md, v7.1.0](https://github.com/obra/superpowers/blob/v7.1.0/skills/brainstorming/visual-companion.md)).

**mattpocock/skills 0cf239c and PR #1481**

- `handoff` tells the agent to "Reference them by path or URL instead" of copying other artifacts ([handoff/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/productivity/handoff/SKILL.md)).
- `implement-spec` communicates "through **context pointers**: to the spec, tickets, research notes, and previous commits" and names no prototype ([implement-spec/SKILL.md, 0cf239c](https://github.com/mattpocock/skills/blob/0cf239c/skills/engineering/implement-spec/SKILL.md)).
- Open PR #1481 (2026-11-25) makes implementers treat "any prototype branch as a behaviour reference only". It also adds a `PROTOTYPE-SHORTCUT` comment tag (tested 2026-12-16: `gh pr diff 1481 --repo mattpocock/skills`). Its body says "Neither verified by a live run yet." ([PR #1481](https://github.com/mattpocock/skills/pull/1481)).
- Inferred: PR #1481 adds no step that writes the verdict or the settled UI details into the spec or tickets, so it does not address #1306. This rests on the PR diff and #1306.

**spec-kit extensions**

- `wiremark` adds a `## Wireframes` section to `spec.md` between "User Scenarios & Testing" and "Requirements", tagging each screen with user stories and FR-IDs ([wiremark-spec-kit commands/generate.md, main](https://github.com/Blackburn-Labs/wiremark-spec-kit/blob/main/commands/generate.md)).
- Its sign-off line reads "The screens, fields, actions and navigation below are requirements; layout details are illustrative." ([commands/review.md, main](https://github.com/Blackburn-Labs/wiremark-spec-kit/blob/main/commands/review.md)). It runs after specify, so it derives wireframes from the spec rather than carrying a pick in ([extension.yml, main](https://github.com/Blackburn-Labs/wiremark-spec-kit/blob/main/extension.yml)).
- `wiremark` entered the catalog on 2026-12-14 with 0 downloads (tested 2026-12-16: catalog read).
- `intake` keeps HTML and screenshot evidence under `specs/<feature>/intake/`. It "must not convert source evidence directly into downstream-owned requirement IDs" ([spec-kit-intake README, main](https://github.com/bigsmartben/spec-kit-intake/blob/main/README.md)).

## Prototype and spike skills outside the seven repositories

- Hermes Agent `spike` is "Adapted from the GSD (Get Shit Done) project's `/gsd-spike` workflow". It writes a README per spike in `spikes/NNN-name/` ending in a VALIDATED, PARTIAL or INVALIDATED verdict, with lettered comparison variants ([Hermes spike SKILL.md, main, last changed 2026-08-30](https://raw.githubusercontent.com/NousResearch/hermes-agent/main/skills/software-development/spike/SKILL.md)). It calls Hermes tools by name, such as `delegate_task`.
- agranado2k `prototype` says "The output is an **answer**, not code". It builds in "the session scratchpad directory (or `$TMPDIR`), never a path under the project", then deletes the spike dir ([SKILL.md, HEAD, 2026-12-15](https://github.com/agranado2k/agentic-sdlc/blob/HEAD/.agents/skills/prototype/SKILL.md)). The result goes to `docs/diary.md` or an ADR draft, and production work "starts fresh" (same file).
- stark-ai-de `prototype-spike` (v0.1.0, incubator) builds one bounded prototype and ends in a chat report. It names no document the result goes to ([SKILL.md, HEAD](https://github.com/stark-ai-de/agent-skills/blob/HEAD/incubator/skills/engineering-workflows/prototype-spike/SKILL.md)).
- stitch-skills `generate-design` calls `generate_variants` with "`variantCount` 1–5" and downloads HTML to `.stitch/designs/`. The text read has no step for the human to pick a variant ([generate-design SKILL.md, main](https://github.com/google-labs-code/stitch-skills/blob/main/plugins/stitch-design/skills/generate-design/SKILL.md)). It needs Google's hosted Stitch MCP server, set up for both Claude Code and Codex ([stitch-skills README, main](https://raw.githubusercontent.com/google-labs-code/stitch-skills/main/README.md)).
- simota `forge` (110 stars) prototypes both UI and backend, time-boxed to "≤ 4 hours", with "3+ moodboard variants". It ends in "one explicit decision: ADOPT, ITERATE, or DISCARD" ([forge/SKILL.md, HEAD](https://github.com/simota/agent-skills/blob/HEAD/forge/SKILL.md)).
- Claude Code's commands and skills docs name no `/prototype`, and Codex's developer-commands page names no prototype, spike or mockup command ([Commands](https://code.claude.com/docs/en/commands); [Skills](https://code.claude.com/docs/en/skills); [Developer commands](https://learn.chatgpt.com/docs/developer-commands?surface=cli), all fetched 2026-12-16). The hidden built-in reported in mattpocock #1019 rests on that report alone.
- BMAD v7.2.1 ships the prototype files found on main; see the BMAD findings above.

## Evidence on parallel prototypes, design-to-spec hand-off, and harness support

**Parallel versus serial prototypes**

- Dow et al. had 33 non-professional participants make 5 prototypes and 1 final banner ad. Parallel participants got feedback on 3, then on 2 more; serial participants got feedback after each ([Dow et al., Stanford, 2010, submitted version](https://hci.stanford.edu/publications/2010/parallel-prototyping/ParallelPrototyping2010-submitted.pdf)).
- Parallel ads drew 445.0 clicks per million impressions against 397.9 (p<0.05). Expert ratings were 24.4 against 21.7 on a 50-point scale (p<0.05). Raters judged parallel ads less alike (same paper).
- Murphy et al. had 46 first-year engineering students build two prototypes and one final launcher. 9 of the 12 who scored any points were in the parallel group (χ2=4.059, p=0.044) ([Murphy et al., Research in Engineering Design, 2022](https://edrl.engr.wisc.edu/wp-content/uploads/sites/142/2022/02/Murphy2022_Article_ComparingParallelAndIterativeP.pdf)).
- Murphy et al. report that "participants clearly believe the iterative condition to be more effective". The paper also writes "12 participants of 26" in one place against n=46 elsewhere (same paper).
- Neither study tests agent-built prototypes, a pick written down, or backend design (both papers, as read by the researcher).

**Design to spec**

- stitch-skills writes a `DESIGN.md` of design-system rules and tokens that agents read, and converts screens to React ([stitch-skills README, main](https://raw.githubusercontent.com/google-labs-code/stitch-skills/main/README.md)).
- The v0 docs pages read say nothing about variants, picking one, specs or acceptance criteria ([v0 docs](https://v0.app/docs); [llms.txt, first 100,000 characters](https://v0.app/docs/llms.txt)).
- Hilton had Codex build a UI mockup framed as "prototype code which will be thrown away". He then picked a tracer-bullet slice from the AI's proposals and had GPT draft an acceptance test, which became a task file ([Jon Hilton, Telerik blog, 2026-07-20, updated 2026-07-28](https://www.telerik.com/blogs/using-ai-build-blazor-app-3-prototypes-tracer-bullets)).
- Inferred: `DESIGN.md` carries a picked look, not intent, scope or acceptance criteria. This rests on the stitch-skills README.

**Parallel attempts in Claude Code and Codex (docs only, not tested)**

- Claude Code documents `--worktree`/`-w`, and `isolation: worktree` for subagents "so parallel edits don't conflict" ([Claude Code docs, Worktrees, read 2026-12-16](https://code.claude.com/docs/en/worktrees)).
- Codex documents managed worktrees under `$CODEX_HOME/worktrees` in the ChatGPT desktop app ([Codex docs, Worktrees, undated](https://learn.chatgpt.com/docs/environments/git-worktrees)). It also documents subagents, with the warning "Be more careful with parallel write-heavy workflows" ([Codex Manual, read 2026-12-16](https://learn.chatgpt.com/docs/codex-manual.md)).
- The official Codex Manual has no passage on best-of-N attempts in Codex cloud; every "attempt" hit concerns Codex Security retries (tested 2026-12-16 by the researcher: `grep -a -n -i "attempt"` on the saved fetch).
- Neither harness's docs describe a step for comparing or picking variants (both pages above).

## Open questions

- Whether Claude Code now ships the hidden `prototype` skill reported in 2.1.221. A skill with that name could collide with it. Running `/prototype` in a current build or reading the changelog would settle it.
- Whether Codex loads a skill from `./.claude/skills/` or reads a CLAUDE.md routing line under gsd-core, and whether the Codex CLI creates worktrees. A Codex run would settle both.
- Whether `discuss-phase` writes pre-answered spike or sketch items into CONTEXT.md `<decisions>`. If it does, the gsd-core pick is traced into PLAN.md after all. Its CONTEXT.md write step was not read in full.
- Whether open mattpocock PR #1481 and issue #1306, or the four approved gsd-core sketch issues, land. Each would change how the pick reaches the spec.
- v0, Lovable, Bolt, Figma Make and Stitch's own docs were not read, so tool support for picking a variant and exporting it as a spec is unknown.
- The superpowers and spec-kit trackers were searched only by title, eight results per term, so hand-off failures in them may be missed.

## Method

- The user confirmed the brief. Sub-questions 7, 8 and 9 were added after confirmation.
- Notes 1 covered mattpocock/skills `prototype`, and notes 2 covered gsd-core spike and sketch, both with read-only `gh api` live checks.
- Notes 3 covered superpowers, BMAD, spec-kit, OpenSpec, elephant-goldfish-model and a GitHub repository search.
- Notes 4 covered published backend practice, and notes 5 frontend UI practice; neither ran live checks.
- Notes 6 covered issue and pull request reports in the seven repositories.
- Notes 7 covered the hand-off steps in gsd-core, superpowers, mattpocock and two spec-kit extensions.
- Notes 8 covered skills outside the seven repositories, a Claude Code built-in, BMAD v7.2.1 and a code search.
- Notes 9 covered Dow 2010 and Murphy 2022, UI tool docs, design-to-spec practice and harness parallel support; it ran no live checks.
- The writer ran nothing and wrote the report from the notes only.
- A checker on 2026-12-16 compared the latest release of all seven repositories with `versions` (all current) and reread with `gh` the cited mattpocock, gsd-core, superpowers, BMAD, spec-kit issues and pull requests, and the mattpocock, gsd-core, BMAD, superpowers and wiremark source passages. The checker also read Shore, Hunt and Thomas, Hilton, Claude Code best practices and Dow and Murphy; the two papers came from text extracted earlier, not reextracted, and Dow's expert-rating figures were not found in it. The checker reran a tracker search for prototype acceptance criteria. It narrowed the Answer on Shore, Hilton, the Anthropic mockup, the study claim and the superpowers Codex launch, and the Codex finding, and cut "every multi-variant mechanism is for UI", which the gsd-core comparison spike and Hermes findings contradict. It did not reach the OpenAI, Willison, J.D., NN/G, Hermes, agranado2k, stitch, forge, intake, OpenSpec, elephant-goldfish-model and Codex docs sources.
