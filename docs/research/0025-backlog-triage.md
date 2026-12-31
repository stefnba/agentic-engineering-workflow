---
question: "How do skills and tools for coding agents go through a backlog of open issues, and what do they do with the result?"
researched: "2026-12-31"
versions: "mattpocock/skills 558baad, open-gsd/gsd-core ce99051, bmad-code-org/BMAD-METHOD 2047f07, obra/superpowers 522986d, github/spec-kit 571736d, EveryInc/compound-engineering-plugin 0352f7c, google/elephant-goldfish-model 74cb79c, Fission-AI/OpenSpec 44db134, solve-issue 50be0ef, gh-triage 1.1.1 and 1.2.0, Backlog.md 1c05f3e (latest release 2.1.1), githubnext/agentics 139fa09, github/gh-aw 143f3d3, elastic/ai-github-actions 4c5486f, openai/symphony be10a1b, gastownhall/beads 1be6f10, mattpocock/sandcastle 07e7d96, claude-task-master c0c98d3"
---

# How agent skills and tools go through a backlog of open issues

## Answer

The tools do one of two jobs. Some judge raw issues and label, comment on or close them; others pick the next piece of work that is ready to start. The table compares the ones that go through a list of open work or check issues from it.

| Source | Takes items in this order | Checks the item against code | Where the human decides |
| --- | --- | --- | --- |
| mattpocock `triage` | Oldest first; the maintainer picks | Yes, one picked issue at a time | Which issue, then its category and state |
| gsd-core `gsd-inbox` | Least complete issue form first | No step found | By flags, and again before closing |
| gsd-core `gsd-review-backlog` | None stated | No | Promote, keep or remove, per item |
| BMAD `bmad-agent-po` | Hand-set build order, ready items only | When it files or refines a ticket | Start, done and dropped |
| compound-engineering `afg` | Kind of work, then oldest first | Yes, before closing | Policy at setup, then parked items |
| `solve-issue` | The issues a person names | Yes, every claim in the issue | Before any write |
| `gh-triage` 1.2.0 | Fetched order, no rank | Bugs and chores only, in a second step | After labels and files, before a fix |
| Backlog.md | Manual order, then priority, then ID | After a task is claimed | A plan that holds a material decision |
| agentics Repo Assist | Oldest first, from a saved position | Yes, before acting | It never merges, and has no `close-issue` output |
| Elastic stale issues | Least recently updated first | Yes, as one accepted kind of evidence | An objection within 30 days stops the close |
| Next.js `closability` | Weekly recheck of idle issues | Yes, up to reproducing the bug | Reviewed every result at first; some closes now need two agents |

- **They agree on filtering before sorting.** Tools that pick work drop blocked or claimed items first ([Symphony, be10a1b](https://github.com/openai/symphony/blob/be10a1b79df723d6d7612b5651c8522704dafb2e/SPEC.md), [wayfinder, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/wayfinder/SKILL.md)). Inferred: none of the skills read in the eight named repositories ranks single issues by value or urgency, from the findings under the first two sub-questions.
- **They agree that closing needs evidence, but not on who closes.** `triage` and `solve-issue` wait for a person ([triage, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/SKILL.md), [solve-issue, 50be0ef](https://github.com/LivinTribunal/solve-issue-skill/blob/50be0ef/SKILL.md)). `afg` closes alone when its saved policy allows it ([afg, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/landing.md)).
- **They disagree on closing for age.** `afg` never does ([0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/landing.md)), and Next.js found that its timer from January 2025 had closed reports worth keeping ([Next.js, figures as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)). The repositories of spec-kit and gsd-core still run such timers ([spec-kit, 571736d](https://github.com/github/spec-kit/blob/571736d/.github/workflows/stale.yml), [gsd-core, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/.github/workflows/stale.yml)).
- **They disagree on bugs first.** Sandcastle's `simple-loop` puts bug fixes first ([07e7d96](https://github.com/mattpocock/sandcastle/blob/07e7d9626187d0c9deb73b7ad4a053057716d583/src/templates/simple-loop/prompt.md)). Shape Up gives bugs no automatic precedence ([chapter 8, undated](https://basecamp.com/shapeup/2.2-chapter-08)).
- **A check against code finds much finished work in old backlogs.** Next.js reports that 37% of 1,462 closed issues were already fixed ([as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)). A FlowHunt author's sweep closed 37 of 368 open issues as already implemented ([2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).
- **Users report "ready" items that cannot start, partial coverage that looks complete, and labels or text that go stale** ([mattpocock/skills #139, 2026-05-06](https://github.com/mattpocock/skills/issues/139), [gsd-core #6128, 2026-11-11](https://github.com/open-gsd/gsd-core/issues/6128), [mattpocock/skills #1399, 2026-11-08](https://github.com/mattpocock/skills/issues/1399)). Wrong closures are reported for an unattended duplicate bot on a large tracker ([claude-code #19267, 2026-01-19](https://github.com/anthropics/claude-code/issues/19267)).
- **The evidence is strong on what the files say and thin on how well it works.** The behaviour comes from skill files and code, and no skill was run. The success figures are self-reported, FlowHunt's by a vendor. Most problem reports come from one user each. One team measured wrong verdicts: at least one in five of about 90 high-confidence close proposals from the VS Code team's agent was wrong before a second review ([VS Code, 2026-12-10](https://code.visualstudio.com/blogs/2026/12/10/vscode-sweeper)). No comparison of orderings turned up, and no dedicated search was made for one.

## Which of the eight repositories ship one, and how does it work

mattpocock/skills, gsd-core, BMAD-METHOD and compound-engineering-plugin ship at least one. The order each uses and its check against code are under the next two sub-questions.

**mattpocock/skills `triage`** ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/SKILL.md) for each bullet without its own source)

- Only the user can start it: its header sets `disable-model-invocation: true`.
- It first lists unlabeled issues, `needs-triage` issues, and `needs-info` issues with new reporter activity, with a one-line summary each. The maintainer picks.
- For the picked issue it reads the body, comments, code, glossary, decision records and earlier rejections.
- It recommends one category (`bug`, `enhancement`) and one state (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), then waits for direction.
- It may change labels, comment, close as `wontfix`, and record a rejected enhancement in `.out-of-scope/`.
- Its docs limit it to issues the user did not create ([triage.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/docs/engineering/triage.md)).

**mattpocock/skills `wayfinder`** picks the next ticket, but only among the decision tickets under one map issue. It assigns the ticket to itself before any work ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/wayfinder/SKILL.md)).

**gsd-core `gsd-inbox`** ([inbox.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/gsd-core/workflows/inbox.md))

- It reads up to 100 open GitHub issues with body and labels, but not comments.
- It returns a report with a completeness score, missing fields, suggested labels and a list of items idle for over 30 days.
- It changes nothing by default. `--label` adds labels, and `--close-incomplete` may close issues that score below 50%, after the user confirms.
- Its field lists include GSD's own fields, such as "GSD Version", so they fit GSD's issue forms.

**gsd-core `gsd-review-backlog`** reads the project's own `999.x` items in `ROADMAP.md`, not GitHub. The user chooses promote, keep or remove for each, and it moves or deletes folders and commits ([review-backlog.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/commands/gsd/review-backlog.md)).

**BMAD-METHOD `bmad-agent-po`**

- The user or the agent can start it, for example with "what's ready" ([SKILL.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/SKILL.md)).
- It reads a local ticket tree, and syncs first when a tracker is set up ([board.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/board.md)).
- It names one next step without starting it ([workflow.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/workflow.md)).
- It may change and commit ticket files, but never pushes. It sets done, dropped or an assignee only when the user says so ([board.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/board.md)).

**compound-engineering-plugin `afg`**

- The user or a schedule starts it by name ([SKILL.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/SKILL.md)).
- It reads the saved policy, the health of the main branch, open pull requests and issues, and parked items ([run.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/run.md)).
- Every backlog item must end landed, fixed, closed with evidence, or parked with a recommendation ([motions.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/motions.md)).
- It returns a digest that puts what needs the owner first ([run.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/run.md)).
- The owner picks a profile at setup. The cautious one never closes items, and at every profile a person lands changes such as permissions, secrets or data deletion ([welcome.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/welcome.md)).
- It is new: it first appeared on 2026-12-03 and had 39 commits by 2026-12-30 (tested 2026-12-31: `gh api --method GET "repos/EveryInc/compound-engineering-plugin/commits?path=skills/afg&per_page=100"`).

**compound-engineering-plugin, many issues into one document**

- `ce-sweep` folds issues updated since its last run into one rolling plan ([SKILL.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/ce-sweep/SKILL.md)). On GitHub it may only add a configured label ([github-issues.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/ce-sweep/references/sources/github-issues.md)).
- `ce-ideate` can read the tracker and returns ranked themes, not tickets ([issue-intelligence-analyst.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/ce-ideate/references/agents/issue-intelligence-analyst.md)).

**Repositories that ship none**

- superpowers has no backlog skill (tested 2026-12-31 at 522986d: `git grep -nIE '[bB]acklog|[tT]riage|[pP]rioriti[sz]|gh issue|open issues|next (issue|ticket)' -- skills README.md AGENTS.md`). The hits concern review findings and reports about superpowers itself.
- spec-kit's core commands do not read a backlog (tested 2026-12-31 at 571736d: `ls templates/commands`). Its catalog lists the third-party `gh-triage` ([catalog.community.json, 571736d](https://github.com/github/spec-kit/blob/571736d/extensions/catalog.community.json)).
- elephant-goldfish-model has none among its skills (tested 2026-12-31 at 74cb79c: `ls skills`).
- OpenSpec offers changes already begun, most recently modified first, and no open issues ([continue-change.ts, 44db134](https://github.com/Fission-AI/OpenSpec/blob/44db134/src/core/templates/workflows/continue-change.ts)).

## How do they order open work and choose what comes next

**By age**

- `triage` lists each of its three groups oldest first and has no priority role ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/SKILL.md)).
- `afg` finishes work in flight, then takes kinds of work in this order: `main-red`, `bugs`, `security`, `backlog`, `stack`, `climb`, `create` ([SKILL.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/SKILL.md)). Within `backlog` it goes oldest first ([motions.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/motions.md)).

**By an order a person wrote down**

- `bmad-agent-po` offers the first ready ticket in the build order of `tickets.toml` ([board.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/board.md)). It flags a build order that contradicts the dependencies ([ticket-tree.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/docs/reference/ticket-tree.md)).
- `wayfinder` takes the ticket the user named, else the first open, unblocked and unassigned one in map order ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/wayfinder/SKILL.md)).

**By completeness**

- `gsd-inbox` sorts by how much of the issue form is filled in, lowest first ([inbox.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/gsd-core/workflows/inbox.md)).

**By priority, then a tie-breaker**

- Symphony filters on state, claims and required labels, then sorts by priority, age and identifier. Items without a priority go last ([SPEC.md section 8.2, be10a1b, 2026-09-15](https://github.com/openai/symphony/blob/be10a1b79df723d6d7612b5651c8522704dafb2e/SPEC.md)).
- Task Master first offers ready subtasks of a task in progress. Otherwise it takes tasks whose dependencies are done, by priority, then fewest dependencies, then ID. A missing priority counts as medium ([find-next-task.js, c0c98d3](https://github.com/eyaltoledano/claude-task-master/blob/c0c98d367c55296bfe69e65680625b6db437af02/scripts/modules/task-manager/find-next-task.js)).
- Beads `bd ready` sorts by priority unless told otherwise ([ready.go, 1be6f10](https://github.com/gastownhall/beads/blob/1be6f10b5bcd869690f1d200e9ce961d7cc69eff/cmd/bd/ready.go)). It describes its `oldest` policy as the one for clearing a backlog ([types.go, 1be6f10](https://github.com/gastownhall/beads/blob/1be6f10b5bcd869690f1d200e9ce961d7cc69eff/internal/types/types.go)).

**By the agent's judgement of the kind of work**

- Sandcastle's `simple-loop` prompt orders unblocked issues as bug fixes, tracer bullets, polish, refactors ([prompt.md, 07e7d96](https://github.com/mattpocock/sandcastle/blob/07e7d9626187d0c9deb73b7ad4a053057716d583/src/templates/simple-loop/prompt.md)).

**Published practice**

- Shape Up argues against keeping a central backlog; people choose among a few shaped pitches ([Ryan Singer, chapter 7, undated](https://basecamp.com/shapeup/2.1-chapter-07)).
- It also says that being a bug does not make an item more important ([Ryan Singer, chapter 8, undated](https://basecamp.com/shapeup/2.2-chapter-08)).

Inferred: age is the main order where the goal is to clear a list, and a tie-breaker where the goal is to choose what to build, from the `triage`, `afg`, Beads and Symphony findings.

## How do they check an open issue against the current code, and what happens to one already built, outdated or a duplicate

**The check**

- `triage` searches the code for an existing implementation by domain concept, and reports where it looked. It does this after the maintainer picks the issue, not in the list step ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/SKILL.md)).
- `afg` must read the code or the other item before closing; a claim inside the issue is not evidence ([landing.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/landing.md)).
- BMAD validates a bug on `HEAD` before it files the ticket. It reads the code a ticket touches when it refines that ticket ([ticket.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/ticket.md)).
- `gsd-review-backlog` has no step that reads code ([review-backlog.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/commands/gsd/review-backlog.md)). A keyword search of `gsd-inbox` showed none either ([inbox.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/gsd-core/workflows/inbox.md)).
- Next.js researches one issue per sandbox: the thread, related issues, pull requests, commits and releases. When needed it reproduces the bug, and a failed reproduction alone is not enough to recommend closing ([Next.js, as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)).
- The VS Code team's agent proposes a close only with named evidence, such as the duplicate issue or the fixing commit. A different model then reviews duplicate and already-fixed proposals ([VS Code, 2026-12-10](https://code.visualstudio.com/blogs/2026/12/10/vscode-sweeper)).
- In a manual check of about 90 of its most confident proposals, at least one in five was wrong. A typical mistake cited a real commit that fixed only part of the request (same source).

**Already built**

- `triage` recommends, waits, then closes as `wontfix` with a comment that points to the implementation ([SKILL.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/SKILL.md)).
- `afg` closes with a comment and a commit, pull request or issue as evidence ([landing.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/landing.md)). Its script requires that the commit or pull request is in the default branch ([autonomous.py, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/scripts/autonomous.py)).
- Inferred: that gate proves the change is merged, not that it fixes the issue, from the `autonomous.py` finding.
- Next.js closed 1,462 issues, some of them outside the agent's review: 543 already fixed, 278 duplicates and 66 unsupported or obsolete, among other reasons. A closed eligible issue gets 14 days for a reopen request, and 3 were reopened ([Next.js, as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)).
- Next.js maintainers first reviewed every result. It has since started to close up to 25 issues a week without a maintainer, when a second agent that argues for keeping the issue also agrees ([Next.js, as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)).
- The FlowHunt author's sweep commented on 79 of 368 open issues. It closed 37 as already implemented and cut 42 down to the missing part ([FlowHunt, 2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).
- The VS Code team's bot has closed about 670 issues that passed the second review. The team knows of one wrong close among them, and says that known wrong closes are not the error rate ([VS Code, 2026-12-10](https://code.visualstudio.com/blogs/2026/12/10/vscode-sweeper)).

**Outdated**

- `afg` never closes for age ([landing.md, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/references/landing.md)).
- BMAD drops a ticket only when the user says so, with the reason in its notes ([board.md, 2047f07](https://github.com/bmad-code-org/BMAD-METHOD/blob/2047f07/skills/method/bmad-agent-po/references/board.md)).
- `gsd-review-backlog` deletes a removed item, and its steps ask for no reason ([review-backlog.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/commands/gsd/review-backlog.md)).
- Next.js rechecks up to 100 open issues each Monday that have been idle for 30 days or more ([Next.js, as of 2026-09-04](https://nextjs.org/blog/how-we-closed-1500-github-issues)).
- Timers close idle issues in spec-kit's own repository after 30 plus 30 days ([stale.yml, 571736d](https://github.com/github/spec-kit/blob/571736d/.github/workflows/stale.yml)). In gsd-core's it takes 28 plus 14 days, and confirmed bugs are exempt ([stale.yml, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/.github/workflows/stale.yml)).
- mattpocock/skills limits its timer to `needs-info` issues, after 14 days without a reply ([needs-info.yml, 558baad](https://github.com/mattpocock/skills/blob/558baad/.github/workflows/needs-info.yml)). The FlowHunt author also accepts timers only for issues that wait on the reporter ([FlowHunt, 2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).

**Duplicate**

- `afg` accepts only an older issue as evidence, and refuses one that was itself closed as duplicate or not planned ([autonomous.py, 0352f7c](https://github.com/EveryInc/compound-engineering-plugin/blob/0352f7c/skills/afg/scripts/autonomous.py)).
- `triage` covers repeats of a rejected request, and names no outcome for a duplicate of another open issue ([OUT-OF-SCOPE.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/triage/OUT-OF-SCOPE.md)).
- gsd-core's own repository closes a suspected duplicate after 24 hours unless someone objects ([triage-labels.md, ce99051](https://github.com/open-gsd/gsd-core/blob/ce99051/docs/agents/triage-labels.md)).
- elephant-goldfish-model forbids agents to close an issue because it looks like a duplicate ([AGENTS.md, 74cb79c](https://github.com/google/elephant-goldfish-model/blob/74cb79c/AGENTS.md)).

## What problems do users and maintainers report

**Picked work cannot start**

- A specified issue that depends on another open one still gets `ready-for-agent`, and a run is wasted. The maintainer agreed; the issue is open ([mattpocock/skills #139, 2026-05-06](https://github.com/mattpocock/skills/issues/139)).
- Work that waits for a trigger fits no triage state. The reporter hit this on six issues in one session; the issue is open ([mattpocock/skills #297, 2026-06-02](https://github.com/mattpocock/skills/issues/297)).
- In bd 1.0.3, `bd list --ready` returned blocked items although `bd ready` left them out. A contributor reports it fixed by a pull request merged on 2026-04-27; the issue is still open ([beads #3478, bd 1.0.3, 2026-04-25](https://github.com/gastownhall/beads/issues/3478)).

**The run misses items without saying so**

- `gsd-inbox` reads the newest 100 open issues, so the oldest are never triaged, and it keeps no record of what it reviewed. A collaborator filed this; it is open ([gsd-core #6128, 2026-11-11](https://github.com/open-gsd/gsd-core/issues/6128)).
- A BMAD ticket with an unknown type disappears from `status` and `next` without an error; open, no maintainer reply ([BMAD-METHOD #3497, v7.3.0, 2026-12-29](https://github.com/bmad-code-org/BMAD-METHOD/issues/3497)).
- `triage`'s docs warn about bulk passes, because the list step leaves out comments. Three issues already marked as fixed got new briefs ([triage.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/docs/engineering/triage.md)). The repository's GitHub setup file contradicts this: its list command does fetch comments ([issue-tracker-github.md, 558baad](https://github.com/mattpocock/skills/blob/558baad/skills/engineering/setup-matt-pocock-skills/issue-tracker-github.md)).

**Labels and text go stale**

- Finished tickets keep `ready-for-agent`, on 19 closed issues in one repository; open, no reply ([mattpocock/skills #1399, 2026-11-08](https://github.com/mattpocock/skills/issues/1399)).
- After one decision removed a concept, four other open tickets still described the old design. An AI-written maintainer reply accepts it; open ([mattpocock/skills #828, 2026-08-10](https://github.com/mattpocock/skills/issues/828)).

**Output is hard to use**

- Non-developer reporters find the `needs-info` questions long, technical and partly unnecessary. An AI-written maintainer reply accepts it; open ([mattpocock/skills #863, 2026-08-14](https://github.com/mattpocock/skills/issues/863)).
- An unattended `gsd-inbox` run cannot finish cleanly, because it asks before closing and prints its findings only as prose; open ([gsd-core #6129, 2026-11-11](https://github.com/open-gsd/gsd-core/issues/6129)).

**Wrong verdicts and unsafe steps**

- Claude Code's unattended duplicate bot is reported to close different problems as duplicates, and to close both issues of a pair; open ([claude-code #19267, 2026-01-19](https://github.com/anthropics/claude-code/issues/19267)).
- The Pi maintainer reports that agents accept a wrong diagnosis written in an issue, and that prompting against it is not fully effective ([lucumr.pocoo.org, 2026-05-24](https://lucumr.pocoo.org/2026/5/24/pi-oss.md)).
- `triage` runs a reporter's reproduction steps in the maintainer's own shell. This comes from reading the skill, not from an incident; open ([mattpocock/skills #1618, 2026-12-16](https://github.com/mattpocock/skills/issues/1618)).

## What do solve-issue, gh-triage and Backlog.md do

**FlowHunt's `solve-issue`** ([SKILL.md, 50be0ef, 2026-12-18](https://github.com/LivinTribunal/solve-issue-skill/blob/50be0ef/SKILL.md) for each bullet without its own source)

- A person names one or several issues; it does not work through a queue ([FlowHunt, 2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).
- It splits the issue into claims and reads each against the base branch, without running the app. It also searches related issues and pull requests.
- It returns one of these verdicts: stale, false positive, worth pursuing, real but not worth it, can't tell from the code, partly. A verdict needs a root cause with `file:line`.
- It changes nothing until the user says "go". "Go" then posts the drafted comment and closes the issue, or builds the fix and opens a pull request.
- It comments on whether the priority label still fits, but never changes it.
- Its record is five verdicts, none of them stale or false positive. The August sweep's figures do not come from this skill ([FlowHunt, 2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).
- The author names misreading as a limit, since the check runs no code ([FlowHunt, 2026-12-07](https://www.flowhunt.io/blog/stale-github-issues/)).

**Spec Kit's community `gh-triage`** ([triage command, 1.2.0, 2026-10-07](https://github.com/arrrrny/speckit-extensions/blob/a932413/gh-triage/commands/speckit.gh-triage.triage.md) for each bullet without its own source)

- By default it takes all open issues, which its engine caps at 1,000. It does not fetch comments or dates ([gh-triage.sh, 1.2.0](https://github.com/arrrrny/speckit-extensions/blob/a932413/gh-triage/scripts/bash/gh-triage.sh)).
- An existing label decides the class, otherwise keywords do. It prints issues in fetched order with a severity, and does not rank them ([gh-triage.sh, 1.2.0](https://github.com/arrrrny/speckit-extensions/blob/a932413/gh-triage/scripts/bash/gh-triage.sh)).
- Bugs and chores then get an assessment against the codebase ([bug assess, head on 2026-12-31](https://github.com/arrrrny/speckit-extensions/blob/master/bug/commands/speckit.bug.assess.md), [chore assess, head on 2026-12-31](https://github.com/arrrrny/speckit-extensions/blob/master/chore/commands/speckit.chore.assess.md)). Features get a spec without one ([changelog, 1.2.0](https://github.com/arrrrny/speckit-extensions/blob/a932413/gh-triage/CHANGELOG.md)).
- It adds existing labels by default and never closes issues. It stops for a human after assessment, unless `auto_fix` or `auto_implement` is on.
- Version 1.2.0 also pushes its files to the default branch by default ([changelog, 1.2.0](https://github.com/arrrrny/speckit-extensions/blob/a932413/gh-triage/CHANGELOG.md)). The catalog still lists 1.1.1, marked unverified ([catalog.community.json, 571736d](https://github.com/github/spec-kit/blob/571736d/extensions/catalog.community.json)).
- No public record of use was found: the repository had 0 stars and 0 open issues (tested 2026-12-31: `gh api --method GET repos/arrrrny/speckit-extensions`).

**Backlog.md**

- It tracks its own Markdown task files ([MANIFESTO.md, 1c05f3e](https://github.com/MrLesk/Backlog.md/blob/1c05f3e/MANIFESTO.md)).
- A task is ready when it is in the first status and all its dependencies are complete. The default list order is manual order, then priority, then ID ([CLI-INSTRUCTIONS.md, 1c05f3e](https://github.com/MrLesk/Backlog.md/blob/1c05f3e/CLI-INSTRUCTIONS.md)).
- An agent may claim a task itself, and inspects the code after that. It waits for approval when the plan holds a material product, architecture or workflow decision ([task-execution guide, 1c05f3e](https://github.com/MrLesk/Backlog.md/blob/1c05f3e/src/guidelines/cli-instructions/task-execution.md)).
- A user asked for a command that finds tasks the code has outdated. It was closed on 2026-04-25 in favour of an internal task for automatic detection ([issue #556](https://github.com/MrLesk/Backlog.md/issues/556)).

## What do the workflows in agentics, gh-aw, Elastic and spec-kit do, and what fails

**Repo Assist, githubnext/agentics** ([repo-assist.md, 139fa09, 2026-10-24](https://github.com/githubnext/agentics/blob/139fa09/workflows/repo-assist.md) for each bullet without its own source)

- It runs every 12 hours or on a comment. It goes through issues oldest first, from a position kept in a memory file.
- It must read the issue, comments, code and tests before acting, and expects to act on one to three issues per run.
- Without a human it may comment, label, open issues and open draft pull requests, each up to a limit per run. It never merges, and its allowed outputs hold no `close-issue`. Its prompt does tell it to close its own activity issue from a previous month.
- One report shows the saved position moving backwards while the agent called it advanced ([agentics #413, 2026-11-08](https://github.com/githubnext/agentics/issues/413)).
- Of 13 manual runs reviewed, 12 succeeded, and 11 made no substantive external change ([agentics #412, 2026-11-08](https://github.com/githubnext/agentics/issues/412)).

**Issue triage, githubnext/agentics**

- `daily-issue-triage` takes up to 100 issues without type or labels per run, oldest first. It may close up to 50, limited by its prompt to spam, gibberish, bot or test issues ([daily-issue-triage.md, 139fa09](https://github.com/githubnext/agentics/blob/139fa09/workflows/daily-issue-triage.md)).
- `issue-triage` runs only when an issue is opened or reopened ([issue-triage.md, 139fa09](https://github.com/githubnext/agentics/blob/139fa09/workflows/issue-triage.md)). On a public repository it skips outside contributors' issues by default ([agentics #404, 2026-10-15](https://github.com/githubnext/agentics/issues/404)).

**Issue Arborist, githubnext/agentics**, links up to 100 open issues without a parent into parent and sub-issues. Its prompt asks for no code check ([issue-arborist.md, 139fa09](https://github.com/githubnext/agentics/blob/139fa09/workflows/issue-arborist.md)).

**Auto-Triage Issues, github/gh-aw**

- Every six hours, and when an issue is opened or edited, it labels up to 10 issues by keyword rules on title and body, with a rationale and a confidence. Unclear ones get `needs-triage`, and it cannot close ([auto-triage-issues.md, 143f3d3, 2026-12-30](https://github.com/github/gh-aw/blob/143f3d3/.github/workflows/auto-triage-issues.md)).
- A run did not start because the daily AI credit budget was used up ([gh-aw #94818, 2026-12-30](https://github.com/github/gh-aw/issues/94818)). An issue with that title had been filed 24 times (tested 2026-12-31: `gh api --method GET search/issues -f q='repo:github/gh-aw is:issue in:title "Auto-Triage Issues: exceeded daily AI credits budget"'`).

**Stale issues, elastic/ai-github-actions**

- The investigator starts from the least recently updated issues and stops at about 10 candidates. It flags one only on a merged pull request that names it, the current code, or agreement in the thread ([investigator, 4c5486f, 2026-12-08](https://github.com/elastic/ai-github-actions/blob/4c5486f/.github/workflows/gh-aw-stale-issues-investigator.md)).
- It may add a stale label to 10 issues and file one report, and it cannot close (same source).
- A separate remediator removes the label when a comment objects, and closes issues whose label is 30 days old ([remediator, 4c5486f, 2026-12-08](https://github.com/elastic/ai-github-actions/blob/4c5486f/.github/workflows/gh-aw-stale-issues-remediator.md)).
- Coverage per run is small: one report analysed 10 of 288 open issues and flagged 1 ([ai-github-actions #2237, 2026-10-02](https://github.com/elastic/ai-github-actions/issues/2237)).

**`bug-assess`, github/spec-kit**

- A maintainer's label starts it on one issue. It searches the code, then posts one comment and up to two labels, and cannot close ([bug-assess.md, 571736d](https://github.com/github/spec-kit/blob/571736d/.github/workflows/bug-assess.md)).
- It labelled one report `invalid` although its own assessment says the crash was real and since fixed ([spec-kit #5080, assessed 2026-10-29](https://github.com/github/spec-kit/issues/5080)).

No report of a wrong closure turned up in the agentics, gh-aw or Elastic trackers. The searches there used a few narrow terms, such as "stale false positive" and "not stale".

## Open questions

- How often agent triage is wrong in general: the one measurement found covers VS Code's close proposals before a second review. None was found for next-item selection.
- Whether one order gives better results than another: no measurement was found, and no dedicated search was made.
- Whether the skills in the eight repositories have closed valid issues: no report was found, but only mattpocock/skills, gsd-core and BMAD-METHOD were searched beyond titles. GitHub Discussions were not searched.
- Whether Backlog.md now detects outdated tasks: the status of its internal task was not checked. A text search of its instructions found no command for it.
- What the imported prompt fragments of the Elastic and gh-aw workflows add: they were not opened, and may hold further evidence rules.
- Which step of `triage` leaves out comments in practice: its docs and its GitHub setup file contradict each other, and the skill was not run.

## Method

- The user confirmed the brief. The sub-questions on `solve-issue`, `gh-triage` and Backlog.md, and on the agentics, gh-aw, Elastic and spec-kit workflows, were added after that.
- Researcher 1 covered the skills of the eight repositories, researcher 2 ordering, researcher 3 the check against code, and researcher 4 reported problems.
- Researcher 5 covered `solve-issue`, `gh-triage` and Backlog.md, and researcher 6 the issue workflows of agentics, gh-aw, Elastic and spec-kit.
- All sources were read on 2026-12-31, the repositories at the commits in the front matter. A "tested" finding is a read-only search or query.
- No skill, tool or workflow was run. The verdict that a repository ships none rests on file listings and word searches.
- Maintainer replies marked "AI-written" open with a note that AI generated them during triage.
- A separate checker opened the cited sources and compared the named versions with the latest releases; none was newer. It reran the read-only queries, except the `superpowers` word search, and the searches for wrong closures.
- The checker replaced the claim that no error rate was found. It narrowed the claims on Repo Assist, BMAD tracker sync, Task Master, the Next.js total, beads #3478 and the gh-aw schedule. It did not search again for a comparison of orderings.
