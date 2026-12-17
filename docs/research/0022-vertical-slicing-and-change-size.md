---
question: "How do published sources define a vertical slice and decide where to cut a piece of work into slices, and what evidence exists on how the size of a change under review affects review quality, for human and for agent reviewers?"
researched: "2026-12-17"
versions: "none"
---

# Vertical slicing and the size of a change under review

## Answer

- **Definition.** The sources agree on the shape of a slice and not on its size. A vertical slice is a work item that delivers a valuable change in behaviour by cutting through every layer it needs (Wake 2003; Humanizing Work). The walking skeleton (Cockburn) and tracer code (Hunt and Thomas) name the first such slice: tiny, end to end, permanent, and kept working by every later slice. Classic sizes are human time relative to an iteration, such as 6 to 10 stories per sprint or carpaccio slices of 15 minutes to a day. No source measures them.
- **Where to cut.** The shared order is to check that an item is valuable and testable first, then split it only when it is too big, using named patterns (INVEST, Humanizing Work's nine patterns, Cohn's SPIDR). Classic sources still allow a slice that cannot ship alone (Cohn; Thoughtworks). Agent-era practitioner posts keep the same shape and add three rules: no hidden dependencies between slices, a refactor kept apart from a behaviour change, and a size that fits one context window. None of them measures anything, and none gives an evidence-based size limit for an agent slice.
- **Human review.** Larger changes wait longer for first feedback and get a smaller share of useful comments (Google 2018; Microsoft 2015). Size relates only weakly to total time to merge (GitHub, MSR 2022). The often-quoted limits are a judgement and a vendor figure, not measured optima: Google's guide calls 100 lines "usually reasonable", and SmartBear gives 200–400 lines per review from its own Cisco case study.
- **Agents building.** Agent success falls steeply with patch size in mid-2025 data: under 10% once a patch spans three files or 100 lines (SWE-bench-Live). METR's measured time horizons have since doubled about every 3.6 months (METR, November 2026), so those thresholds are dated. OpenAI gives the only vendor number, about an hour of work or a few hundred lines per task, and expects it to grow.
- **Agents reviewing.** One 2026 preprint reports LLM review F1 falling from about 0.66 below 10 lines to 0.04 above 150 lines. That result covers one model, and size is confounded with synthetic versus real samples. No second study isolates diff size for LLM review.
- **Split or one.** No source compares the same work delivered as one change and as a split series. Stacked changes carry measured coordination costs (ESEM 2026). In 2026 teams split on the response: Rootly dropped small, stacked PRs for risk labels and feature flags, while others advise 100-line vertical PRs and GitHub ships stacked PRs.

The evidence by kind:

| Claim | Strongest source | Kind of evidence | Strength |
| --- | --- | --- | --- |
| Larger changes wait longer for first feedback | Google, 9 million changes, data to 2016 | Observational, one company | Strong for latency |
| More files mean a smaller share of useful comments | Microsoft, 1.5 million comments, 2015 | Observational, one company | Moderate |
| Size barely predicts time to merge | GitHub, 613,007 PRs, 2022 | Observational, open source | Moderate |
| 200–400 lines per review finds 70–90% of defects | SmartBear on Cisco, undated | Vendor case study, sample not seen | Weak |
| Agent success falls with patch size | SWE-bench-Live, 2025 models | Benchmark | Moderate, dated |
| LLM review degrades with diff size | arXiv 2606.15689, 2026 | 150 samples, one model, confounded | Weak |
| Larger agent PRs merge less often | 33,596 agent PRs, 2026 | Observational, small effect | Moderate |
| Stacked changes merge slower than solo changes of equal size | Gerrit, 401,256 changes, ESEM 2026 | Observational, merge time only | Moderate |
| A split series reviews better than one large change | none found | none | none |

Inferred: the evidence supports smaller changes for review attention and for agent success, but gives no measured size limit for an agent-built slice, and none for split versus one. This rests on the review, agent and stacking findings below.

Sources and method: listed in Method. Nothing was run.

## Definitions and splitting criteria

### Definitions

- A vertical slice is "a work item that delivers a valuable change in system behavior", usually across several layers ([Humanizing Work, "Guide to Splitting User Stories", undated](https://www.humanizingwork.com/the-humanizing-work-guide-to-splitting-user-stories/)).
- The image comes from Bill Wake's INVEST post: a system is a layer cake, and a split story should "slice vertically through the layers", because a database layer alone has little customer value ([Bill Wake, "INVEST in Good Stories, and SMART Tasks", 2003-08-17](https://xp123.com/invest-in-good-stories-and-smart-tasks/)).
- Tracer code is a skeleton application where "one thin line of execution goes end to end", from the UI to the database. It grows "fatter and fatter over time". Hunt and Thomas set it apart from prototypes, which "are designed to be thrown away" ([Artima interview with Andy Hunt and Dave Thomas, 2003-04-21](https://www.artima.com/intv/tracer.html)).
- The walking skeleton's primary sources are under "Walking-skeleton primary sources and slicing for agents".

### Splitting criteria and size

- INVEST: Independent, Negotiable, Valuable, Estimable, Small, Testable. Stories are "at most a few person-weeks worth of work" ([Wake, 2003-08-17](https://xp123.com/invest-in-good-stories-and-smart-tasks/)).
- Humanizing Work checks INVEST first. A story that is not valuable is combined with others, and a story that is too big is split. Small means "you should be able to fit 6 to 10 into a sprint", which "is a ratio, so it scales with things like sprint length, team size, and velocity" ([Richard Lawrence and Peter Green, Humanizing Work, undated](https://www.humanizingwork.com/splitting-user-stories/)).
- Its patterns are Workflow Steps, Operations, Business Rule Variations, Variations in Data, Data Entry Methods, Major Effort, Simple/Complex, Defer Performance and Break Out a Spike, under a meta-pattern "Find the Complexity & Reduce the Variations" (same source). Among candidate splits: "Go with the split that lets you throw away the low-value stuff", and prefer equal-sized pieces ([Humanizing Work](https://www.humanizingwork.com/the-humanizing-work-guide-to-splitting-user-stories/)). Its support is coaching experience, not outcome data ([Humanizing Work](https://www.humanizingwork.com/splitting-user-stories/)).
- Cohn's SPIDR (Spike, Path, Interfaces, Data, Rules) sizes stories to "fit within an iteration". It allows building a split in order even when "you probably can't release the simpler version" ([Mike Cohn, Mountain Goat Software, updated 2026-08-06](https://www.mountaingoatsoftware.com/blog/five-simple-but-powerful-ways-to-split-user-stories)).

### Where sources disagree

- Layer splits "may satisfy small, but it fails at independent and valuable" ([Humanizing Work](https://www.humanizingwork.com/the-humanizing-work-guide-to-splitting-user-stories/)). Thoughtworks lists the costs of horizontal work but allows that "sometimes it's better to deliver each flow steps at a time with no individual value" ([Luis Mizutani, Thoughtworks, 2017-09-27](https://www.thoughtworks.com/en-au/insights/blog/slicing-your-development-work-multi-layer-cake)).
- On what comes first, CODE Magazine builds "bottom-up (no-dependency slices first)" ([John Miller, CODE Magazine, 2026-03-31](https://codemag.com/Blog/AIPractitioner/AIAGSD6)), while the walking skeleton and tracer code start with one thin end-to-end path ([Cockburn](http://web.archive.org/web/20150213112042/http://alistair.cockburn.us/Walking+skeleton); [Artima, 2003](https://www.artima.com/intv/tracer.html)).

## Change size and human code review

- At Google, developers wait a median of "under an hour for small changes and about 5 hours for very large changes" for first feedback. The median change modifies 24 lines ([Sadowski et al., "Modern Code Review: A Case Study at Google", ICSE-SEIP 2018](https://sback.it/publications/icse2018seip.pdf)).
- In the same study, comments per change rise with size up to a peak of 12.5 at about 1,250 lines. The data covers about 9 million changes from January 2014 to July 2016, and the authors say results "may not generalize".
- At Microsoft, "the more files that are in a change, the lower the proportion of comments" that are useful, across 1.5 million comments from five projects ([Bosu, Greiler and Bird, MSR 2015](https://www.microsoft.com/en-us/research/publication/characteristics-of-useful-code-reviews-an-empirical-study-at-microsoft/)).
- On GitHub, PR size correlates only weakly with time to merge (Spearman r_s = 0.26, 613,007 PRs in 100 repositories). Splitting "may help with increasing the chances of acceptance" but "does not decrease the overall time it takes to review or merge them" ([Kudrjavets, Nagappan and Rastogi, MSR 2022](https://ar5iv.arxiv.org/html/2203.05045)).
- Google's latency figure measures time to first feedback and Kudrjavets measures time to merge, so the two may not conflict ([Sadowski et al., 2018](https://sback.it/publications/icse2018seip.pdf); [Kudrjavets et al., 2022](https://ar5iv.arxiv.org/html/2203.05045)).
- Google's guide: "100 lines is usually a reasonable size for a CL, and 1000 lines is usually too large", and 200 lines across 50 files "would usually be too large". It defines small as "one self-contained change", cites no measurement, and advises doing refactorings "in a separate CL from feature changes" ([Google Engineering Practices, "Small CLs", undated](https://google.github.io/eng-practices/review/developer/small-cls.html)).
- SmartBear advises "no more than 200 to 400 lines of code (LOC) at a time", over 60–90 minutes, which "should yield 70-90% defect discovery". It bases this on "A SmartBear study of a Cisco Systems programming team", with no sample size or date, and sells the review tool the page promotes ([SmartBear, "Best Practices for Code Review", undated, opened 2026-12-17](https://smartbear.com/learn/code-review/best-practices-for-peer-code-review/)).
- Inferred: the case for small changes rests on first-response latency and comment usefulness more than on end-to-end speed, and no threshold is a measured optimum. From the Google, Microsoft, Kudrjavets and SmartBear findings.

## Change size and coding agents

- In SWE-bench-Live, "a single-file patch that changes fewer than five lines is solved almost one time in two (48%)". Once a patch edits three or more files or spans more than 100 lines, "the success rate falls below ten per-cent", and patches touching seven or more files "are never solved". The analysis used OpenHands with Claude 3.7 Sonnet ([SWE-bench Goes Live!, arXiv 2505.23419v2, 2025-06-01](https://arxiv.org/html/2505.23419v2)).
- METR measures task size in human working time. Frontier time horizons are "doubling roughly every 3.61 months", with 50% horizons of up to 27 hours on its verifiable suite. METR warns its evals "could overestimate real-world capabilities". Controlling for task length, models score 2.9 times worse in time horizon on its higher lifecycle-cost subset, though METR calls the link between lifecycle cost and realism "very unclear" ([METR, Q4 2026 capability update, 2026-11-20](https://metr.org/blog/2026-11-20-q4-2026-capability-update/)).
- Inferred: the SWE-bench-Live thresholds come from mid-2025 models and are likely out of date by 2026-12, given METR's doubling time. From the two findings above.
- OpenAI advises Codex tasks "that would take you or a teammate about an hour to complete", or a few hundred lines, and adds "expect the size of the tasks it can take on to increase" ([OpenAI, How OpenAI uses Codex, 2026-01-14](https://openai.com/business/guides-and-resources/how-openai-uses-codex/)). Its best-practices page advises "one chat per coherent unit of work" ([OpenAI Codex best practices, undated, read 2026-12-17](https://learn.chatgpt.com/guides/best-practices)).
- GitHub advises "clear, well-scoped tasks" for its Copilot coding agent and gives no size limit ([GitHub Docs, Copilot coding agent, undated, read 2026-12-17](https://docs.github.com/en/copilot/tutorials/coding-agent/get-the-best-results)).
- Anthropic advises writing a spec, then building it in a fresh session. It lists "manage [the context window] aggressively" as retired advice, because most current models have a 1M-token window. Its `/batch` splits "one big mechanical change across many files" into 5 to 30 units, each with its own worktree and PR ([Claude Code docs, Best practices, undated, read 2026-12-17](https://code.claude.com/docs/en/best-practices)).
- None of the vendor pages cites a measurement for its size advice (OpenAI, GitHub and Anthropic pages above).

## Diff size and LLM review, and agent PR size

- "Bigger Isn't Always Better" reports Claude Haiku 4.5's F1 by diff size: about 0.657 under 10 lines (n=92), 0.80 at 10–50 (n=10), 0.07 at 50–150 (n=34), and 0.043 at 150–600 (n=14). It calls diff size "the dominant predictor". No size buckets are given for the other four models, and no per-bucket precision or recall ([arXiv 2606.15689 HTML, v1, dated 2026-04-09](https://arxiv.org/html/2606.15689)).
- In the same paper, synthetic samples have at most 40 lines and real PRs a median of 117. The best model scores F1 0.066 on real PRs against 0.847 on synthetic ones. Claude Opus judged all models, and labels on real PRs were auto-extracted.
- Inferred: the small buckets are mostly synthetic and the large ones all real, so the paper cannot separate diff size from sample type. The 10–50-line peak rests on 10 samples. From the two findings above.
- A Copilot Reviewer field study (about 974,654 PRs in 3,937 Python repositories) finds reviewed PRs merge faster at mean size, but the advantage "becomes weaker as the amount of submitted code increases". It measures merge speed, not accuracy ([arXiv 2611.22793v1, 2026-11-17](https://arxiv.org/html/2611.22793)).
- CodeRabbit reports 10.83 issues per AI-co-authored PR against 6.45 per human PR (470 PRs) without normalising by size. It infers authorship and sells AI review ([CodeRabbit blog, 2025-12-17](https://www.coderabbit.ai/blog/state-of-ai-vs-human-code-generation-report)).
- Anthropic warns that "A reviewer that's asked to find problems will always find _something_" and advises reviewing against a spec ([Claude Code docs, Best practices](https://code.claude.com/docs/en/best-practices)).
- Among 33,596 agent PRs, unmerged ones touch more lines and files than merged ones, with Cliff's δ −0.17 for lines and −0.10 for files. Failed CI checks have a larger effect (δ −0.24), and reviewer abandonment is the top hand-coded rejection cause. Maintainers ask for PRs "small, focused, and limited to a single coherent change" ([Ehsani et al., arXiv 2601.15195v1, 2026-01-21](https://arxiv.org/html/2601.15195)).
- The paper's own wording, "decreases the odds of a merge by approximately 1%" per line, does not match its coefficient of −2.8e-06 per line, which gives far less (same source). An earlier reading repeated the 1% figure from the abstract; the full-text reading above supersedes it.
- Agent against human size depends on the sample. Claude Code PRs added a median 48 lines against 24 for humans across 567 pairs ([Watanabe et al., arXiv 2509.14745 v3, 2026-02-09](https://arxiv.org/html/2509.14745)). Five agents pooled changed a median 90 lines against 88, which is not significant ([Pham and Ghaleb, MSR '26, arXiv 2601.17627](https://arxiv.org/html/2601.17627)). Pham and Ghaleb state this disagrees with Watanabe et al.
- 77.51% of merged agent PRs were merged by their own submitter, against 57.63% for humans ([Yoshioka, Monno et al., arXiv 2601.18749 v1, 2026-01-26](https://arxiv.org/html/2601.18749)).
- Inferred: size explains little of agent PR outcomes next to CI failures and abandonment, and merge is a weak proxy for review quality. From the Ehsani and Yoshioka findings.

## Stacked or split pull requests against one large pull request

- Gerrit chain members "take a median of 2.6× longer to merge than size-matched solo changes". They go through 1.5 times more revision rounds and drive five to twenty times more CI activity under strict gating. Chain use ranges from 5% to 49% of changes and is rising. The authors measure effort, not review quality, and report associations ([Belhouchette et al., ESEM 2026, LIPIcs vol. 394](https://drops.dagstuhl.de/storage/00lipics/lipics-vol394-esem2026/LIPIcs.ESEM.2026.26/LIPIcs.ESEM.2026.26.pdf)).
- Inferred: this compares a chain member with a solo change of equal size, not a stack with the one change it replaced, and later chain members wait on their bases by construction. It shows stacking has coordination costs, not that one large change reviews better. From the finding above.
- GitHub's docs say "Smaller pull requests are faster to review, less likely to be skimmed, and less likely to go stale". The same page warns "Reviewing a single change out of context from the rest of the stack can reduce review quality" ([GitHub Docs, "About stacked pull requests", opened 2026-12-17](https://docs.github.com/en/enterprise-cloud@latest/pull-requests/get-started/about-stacked-prs)).
- Rootly dropped its small, stacked PR rule because it "was optimized for human writing speed". In agent-made stacks, "Review comments on PR #2 often depended on decisions made in PR #4". The replacements are risk labels, an AI reviewer, feature flags with staged rollout and a required rollback plan: "The size of the diff stopped being the useful signal. The blast radius is." The post gives no outcome metrics ([Quentin Rousseau, Rootly, 2026-05-20, updated 2026-06-23](https://rootly.com/blog/why-we-got-rid-of-our-small-pr-rule)); InfoQ confirms none are given ([InfoQ, 2026-08-07](https://infoq.com/news/2026/08/rootly-small-pr-agentic-ai/)).
- At Salesforce, PRs "regularly expanded beyond 20 files and 1,000 lines of change". Review time on the largest PRs plateaued or fell, read as reviewers no longer engaging. Salesforce answered with review tooling, not splitting, and gives no before-and-after numbers ([Salesforce Engineering, "Scaling Code Reviews", Jan 29, page © 2026](https://engineering.salesforce.com/scaling-code-reviews-adapting-to-a-surge-in-ai-generated-code/)).
- CircleCI's Webster says "the volume that is produced is way too much" and calls sizing "a far-from-solved problem for us". He recommends automated validation and routing by risk ([InfoQ presentation, QCon AI, 2026-06-26](https://www.infoq.com/presentations/ai-sdlc-pull-request/)).
- LinearB vendor data across 8.1 million PRs finds AI-assisted PRs about 2.6 times larger than unassisted ones, with agentic PRs about 290 lines ([LinearB blog, 2026-05-04](https://linearb.io/blog/8-million-prs-engineering-productivity)). AI PRs "wait 4.6x longer before review" but are "reviewed 2x faster once picked up" ([LinearB, 2026 Benchmarks Report page](https://linearb.io/resources/engineering-benchmarks-report)). Their acceptance rate is 32.7%, against 84.4% for manual PRs on the report's landing page and about 84.5% on the blog ([LinearB landing page](https://linearb.io/resources/software-engineering-benchmarks-report); [LinearB blog](https://linearb.io/blog/8-million-prs-engineering-productivity)).
- Inferred: Rootly and GitHub describe the same stack failure from two sides, and the teams that dropped size limits moved the gate to risk, automated checks and rollout. From the Rootly, GitHub and Webster findings.

## Walking-skeleton primary sources and slicing for agents

### Walking skeleton

- Cockburn: "A Walking Skeleton is a tiny implementation of the system that performs a small end-to-end function." It "need not use the final architecture, but it should link together the main architectural components" ([Alistair Cockburn, "Walking skeleton", page dated 1996, Wayback snapshot 2015-02-13](http://web.archive.org/web/20150213112042/http://alistair.cockburn.us/Walking+skeleton)).
- In the same source, the skeleton is "permanent code, built with production coding habits, regression tests", unlike a spike, which "is thrown away afterward". Once built, the subsystems "will stay hooked together from this point on". Cockburn names tracer bullets as a similar idea.
- What counts as a skeleton depends on the system: "a single screen-to-database-and-back capability" for client-server, or "a single and simple business transaction" for a business process (same source, quoting Crystal Clear, 2004).
- Patton calls the top row of a story map the "smallest possible system you could build that would give you end to end functionality", names it Cockburn's walking skeleton, and writes "I always try to build this first" ([Jeff Patton, "The New User Story Backlog is a Map", 2008-10-08](https://www.jpattonassociates.com/the-new-backlog/)).
- An article on Fowler's site uses the term for a multi-iteration swarm build of "the entire MVP user journey", with stubbed APIs and mocked data ([Luiza Nunes and James Lewis, martinfowler.com, 2020-01-23](https://martinfowler.com/articles/programs-in-product-mode.html)).
- Cockburn's carpaccio slice is "incremental end-user-visible functionality that takes anywhere from 15 minutes to a few hours or a day to implement". He pairs thin slices with "1-2-page use cases to describe the size and shape of the elephant" ([Cockburn, "Elephant carpaccio", Wayback snapshot 2015-06-26](http://web.archive.org/web/20150626070640/http://alistair.cockburn.us/Elephant+carpaccio)). His claim of success carries no data ([Cockburn, "Elephant Carpaccio exercise", Wayback snapshot 2015-02-20](http://web.archive.org/web/20150220065851/http://alistair.cockburn.us/Elephant+Carpaccio+exercise)).
- Inferred: tracer bullet and walking skeleton name the same first end-to-end slice, while vertical slice is the repeating unit. The term "walking skeleton" alone does not fix a size, since it ranges from one function (Cockburn, Patton) to a whole MVP journey (Nunes and Lewis). From the findings above and the tracer-code finding under the first section.

### Slicing for coding agents

- Atomic Object wants each slice "a thin, end-to-end, mergeable change". It warns that "Merging out of order only works if these slices of work don't secretly depend on each other", and gives each slice spec a note on what it assumes already exists. It gives no size limit and no metric ([Sam Tahiri, Atomic Object, 2026-08-07](https://spin.atomicobject.com/slice-redesign-agentic/)).
- Contieri advises a plan of small PRs where "Each slice cuts vertically through the feature so it compiles, tests, and deploys on its own". His rules are "Never mix a refactor with a functional change", an example cap of 100 lines as "a guideline, not a law", and no forced splits of tightly coupled features ([Maxi Contieri, DEV Community, "AI Coding Tip 023", 2026-06-09](https://dev.to/mcsee/ai-coding-tip-023-shrink-your-ais-pull-request-4lnb)).
- CODE Magazine defines a slice as a "narrow, end-to-end feature that delivers user value" that "can be built, tested, and deployed independently". Its example slice "can ship in 2-3 days", and it reports no measured data ([John Miller, CODE Magazine, 2026-03-31](https://codemag.com/Blog/AIPractitioner/AIAGSD6)).
- Bogard argues for vertical slices as "a change that fits in one context window, a blast radius that stops at the slice boundary", without data. His "vertical slice" is Vertical Slice Architecture, a way of organising code by feature, not a cut of work ([Jimmy Bogard, Sessionize abstract, undated](https://sessionize.com/s/jimmy-bogard/vertical-slice-architecture-effective-guardrails-f/185766)).
- Inferred: no source gives an evidence-based size limit for an agent slice; a limit of one session, one context window or a line count rests on practitioner argument. From the four findings above.

## Open questions

- No study compares review quality, defects or reverts for the same work delivered as one change and as a split series. Such a study would settle the split-or-one row of the Answer.
- No study measures LLM review quality by diff size without the synthetic-versus-real confound, or with a spec in the reviewer's hands. Either could confirm or remove the agent-review bullet.
- No 2026 study repeats the SWE-bench-Live lines-and-files breakdown on the same benchmark with current models. A 2026 iOS benchmark reports a similar fall: 20% success for patches under 50 lines against 3% above 200 lines, and 18% for 1–2 files against 2% for 7 or more ([SWE-Bench Mobile, arXiv 2602.09540](https://arxiv.org/html/2602.09540)); its models and domain differ, so whether the 100-line and three-file thresholds still hold is unknown.
- A search surfaced a controlled experiment with 28 developers reviewing one tangled change against the same change split in two, likely Di Biase et al., PeerJ Computer Science 2019. Its page did not open, so its result is unread; it may bear on the split-or-one question above.
- The primary text of the Cisco study was not reached: the article copies redirect to the StickyMinds home page. Its sample would settle how much weight the 200–400-line figure bears.
- The ESEM 2026 paper's methods section was read in one round and not in another. How it matched sizes, and whether it separates waiting on a base, is unconfirmed.
- No team report gives measured defect, incident or revert rates after dropping a small-PR rule.

## Method

- The user confirmed the brief. Sub-questions 4–6 were added after confirmation, in a second round.
- Notes 1 covered definitions, splitting criteria and disagreements; notes 2 human review and size; notes 3 agent success and vendor advice. These answer sub-questions 1–3.
- Notes 4 read the full text of arXiv 2606.15689 and arXiv 2601.15195, and the agent-against-human PR size studies; where it differs from notes 3, notes 4 is used. Notes 5 covered stacked PRs, GitHub's docs, agent-era team reports and the Cisco study. Notes 6 read Cockburn's pages from Wayback snapshots, Patton, Lawrence and the agent-slicing posts. These answer sub-questions 4–6.
- Nothing was run. Freeman and Pryce's walking-skeleton chapter could not be opened, so it is not cited.
- A checker reopened the sources behind the Answer: Google 2018, Microsoft 2015, Kudrjavets 2022, Google's Small CLs guide, SmartBear, SWE-bench-Live, METR, OpenAI's Codex guide, arXiv 2606.15689, Ehsani et al., ESEM 2026, Rootly, GitHub's stacked-PR docs, Claude Code best practices, Wake, both Humanizing Work pages, Cohn, Thoughtworks, CODE Magazine, Contieri and Atomic Object, and reran the three not-found searches. It narrowed the METR finding and the Answer's METR wording, dated Contieri, and added SWE-Bench Mobile and the tangled-change experiment to Open questions. Cockburn's Wayback pages returned HTTP 429 and were not rechecked; Artima, Patton, Nunes and Lewis, the Copilot Reviewer study, CodeRabbit, Watanabe, Pham and Ghaleb, Yoshioka, Salesforce, CircleCI, LinearB, InfoQ, GitHub's Copilot agent docs and OpenAI's best-practices page were not reached. `versions` is none, so no release was checked.
