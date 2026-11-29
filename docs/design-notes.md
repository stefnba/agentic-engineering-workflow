# Design notes

The owner's working draft of the workflow's design: open questions, working assumptions and decided points that have no home yet. Build on nothing in this file without asking the owner, unless its item says **Decided**. An open item moves to [`UNDECIDED.md`](UNDECIDED.md) when work comes to need it, such as shaping the skill it concerns.

Each item starts with its state. **Decided** means the owner confirmed it. **Assumed** means it is good enough to build on and may change. **Open** means it still needs a decision, and the item says what would settle it.

An item leaves this file when it is decided and has a home: [`PROJECT.md`](PROJECT.md), [`ARCHITECTURE.md`](ARCHITECTURE.md), a decision record, or the skill that implements it. A **Decided** item still listed here has no such home yet.

## 1. Earlier drafts

Two drafts were folded into this file on 2026-11-26, then removed. Their arguments about the tracker are in [D-0001](decisions/0001-github-issues-for-work-tracking.md). "The first draft" and "the GitHub draft" in this file refer to them. Git keeps both:

- The first draft: `git show 8d178f3:docs/agentic-workflow-design.md`.
- The GitHub draft: `git show 8168e7a:docs/github-issues-workflow.md`.

The former `BRIEF.md` is now [`experiments/harness-tests.md`](experiments/harness-tests.md). It holds the harness behaviour tested here on 2026-09-30, and what stays untested.

## 2. The loop

The loop end to end, as the items below assume it. The issue state is derived, never stored.

| Step | Trigger | Skill | Result | Issue state |
| --- | --- | --- | --- | --- |
| Set up | once per repository | `setup-workflow` | `docs/workflow/`, `docs/conventions/`, instruction blocks | — |
| Write the knowledge | once, after setup | `describe-project` | `docs/`, first open questions | — |
| Capture | any time | the owner, or `triage` | a feature, bug or task issue | Backlog |
| Choose and shape | the owner picks an item | `interview-me`, `shape` | spec, slice sub-issues | Claimed |
| Review the spec | spec written | `review-spec` | findings; the owner approves the spec | Claimed |
| Build a slice | per slice, in parallel | `implement` | code, tests, the list of choices the spec did not cover | Claimed |
| Review the code | per slice, and per work item | `review-code` | findings | In review |
| Ship | review passed | `ship` | lasting knowledge in `docs/`; merge after the owner's yes | Done when merged |

- **Assumed.** The loop has the skills in the table above. The names and the split are not settled.
- **Assumed.** Most skills wrap existing ones: `docs-init` and `interview` come from Pocock's grilling skills, `shape` from his `to-spec` and `to-tickets`, `implement` from his `tdd`, and `review-spec` from the Elephant Goldfish review. Pocock's skills now use `GLOSSARY.md`, formerly `CONTEXT.md`.
- **Open.** Where the map of the workflow lives. The first draft had a small router skill, so each other skill stated only its own inputs, outputs and next step. Its `capture`, `triage` and `status` skills are not in the table either.
- **Open.** The workflow's name, and step names such as "distill" for moving lasting knowledge into `docs/`.
- **Open.** Whether skill wording draws on the `v2-baseline` tag once the structure is settled. `AGENTS.md` allows reading the tags only when the owner asks.
  - `v1-final` holds the first version. `v2-baseline` holds the skill variants that evolved in three consuming repositories.
  - The `v2-baseline` wording was corrected against real agent failures.
  - `work/v2-skill-inventory.md` at that tag compares the variants and names what to cut.
  - To read it beside this tree: `git worktree add ../aew-baseline v2-baseline`.

## 3. Across all skills

### Goal and references

`PROJECT.md` holds what the product is, its users, its use cases and its constraints.

- **Assumed.** The design joins its two main references, which the README names: Pocock's implement and code review loop, a light form of Elephant Goldfish's fresh-context spec review, and a knowledge layer neither has.

### Scripts and deterministic logic

`PROJECT.md`, section "Non-goals", holds the two decided rules: no scripts that encode the workflow itself, and no hooks. A script is allowed where it clearly helps, and the items below say when.

- **Assumed.** A step starts as prose with a few shell commands. Both main references run their whole workflow this way, with no code at workflow time.
- **Assumed.** A step earns a script only when all four conditions hold. The test is a proposal of this document, drawn from practices reported in `research/0005-scripts-and-deterministic-logic.md`.
  1. It has one right answer per input, and a unit test can check it.
  2. An agent was seen getting it wrong, or working it out again on every run.
  3. It reads state or guards a gate. The agent still makes the edit.
  4. It fits one file in one language and uses no harness variable.
- **Open.** Whether a static check of the skills runs in CI: front matter parses, no tool names, no harness variables, links resolve.

### One skill text for both harnesses

One skill text serves both harnesses. Five of the seven reference repositories work this way, and the rules below are proposals of this document, drawn from practices reported in `research/0003-cross-harness-support.md`.

- **Assumed.** Front matter relies only on `name` and `description`, in strict YAML.
- **Assumed.** Skill text names the action and never a harness tool. It asks the user in plain chat.
- **Assumed.** A skill asks for a subagent in prose, as "a fresh context window", and ships no agent definition file.
- **Assumed.** Everything a skill reads sits inside its own folder, and no path uses a harness variable.
- **Open.** Whether Codex needs its own plugin manifest, and how it treats unknown front matter keys. The repositories disagree, so only a test run settles it.

### Skill conventions

- **Assumed.** The folders have generic names, `docs/` and not a name of this workflow. Every reference tool uses a folder named after itself, such as `.specify/` or `openspec/`, which ties the repository to that tool.
- **Assumed.** Each skill that needs a file in `docs/workflow/` says what to do when it is missing: tell the user to run `setup-workflow`.

### Knowledge and restraint

- **Assumed.** Docs never link to a work item. A work item may link to docs.
- **Assumed.** Undecided is a state. An agent never resolves an open question silently. It stops and asks, or takes the cheapest reversible option and records it as an assumption.
- **Assumed.** A durable decision goes into a short decision record or a code comment, not only into an issue, because closed issues are rarely read.

## 4. Shape

- **Assumed.** Discussion before shaping happens in the comments of the work item. Agent scratch notes stay in an ignored local file or in pull request comments, never on the target branch.
- **Assumed.** One issue carries a work item from backlog to done. Its number names the branch, the spec folder and the final pull request, and no new issue is created for the final spec. Out of date under A-2: the spec is no longer a folder.
- **Assumed.** A slice is the agent's work order. It names its parent, what to build, the acceptance criteria as a checklist, the likely files, how to verify, and its spec section.
- **Assumed.** Each slice edits only its own section of the spec, so spec conflicts between slices stay rare. Out of date under A-2: the approved spec is the issue body, not a file each slice edits.
- **Assumed.** When shaping shows that a work item is several work items, each extra work item gets a new issue. The original issue links to them, as "split into #140, #141", and stays open or closes.
- **Decided.** The spec gets no pull request of its own. The owner's approval is recorded on the work item's issue.
- **Assumed.** Only work that is starting gets a full spec.
- **Assumed.** Before writing the spec, `shape` checks the work in progress for overlap. It has the owner confirm or change the assumptions in the area, and turns blocking questions into decisions.
- **Open.** What spec approval means. Proposed in the GitHub draft: a comment on the work item's issue, and the slices created. A change to the plan is noted. A change to the intent pauses the work until the owner approves again.
- **Open.** Whether the interview and the shaping are two skills or one.
- **Assumed.** A greenfield repository builds a walking skeleton before any other work item: one thin end-to-end slice, reviewed by hand, because agents copy its patterns.
- **Assumed.** An undecided area gets a throwaway spike on a branch. Only the resulting decision record merges.
- **Open.** Routing by size: whether a trivial fix needs a work item at all, and a path for bugs and hotfixes. The first draft had three tiers: trivial fix, small work item, and large work item.
- **Open.** Greenfield specifics: reversible versus irreversible decisions, spikes, and when a repository leaves greenfield mode.
- **Open.** Parallel work: cutting slices so parallel agents do not collide.

## 5. Implement

The branch model for a large work item, as the GitHub draft drew it. Where the spec lives is A-2 in `docs/UNDECIDED.md`:

```text
main (or dev)
  ▲
  │  final pull request · merge commit · closes the feature issue
  │
feature/123-slug
  ▲
  ├── task/124-slug   pull request · squash   (bottom of a stack, if stacks are used)
  │     ▲
  │     └── task/125-slug                    (stacked on 124)
  │
  └── task/126-slug   pull request · squash   (parallel, merges in any order)
```

- **Assumed.** The work branch has its own worktree too.
- **Assumed.** A worktree is made and removed by two `git worktree` commands written in the skill. The branch naming rule sits in `docs/workflow/git.md`.
- **Assumed.** A slice branch never nests under its work branch, as `feature/123/124` would. Git cannot hold both refs.
- **Open.** Whether dependent slices use stacked pull requests (`gh stack`), with the bottom of the stack on the work branch. Its availability is not verified.
- **Assumed.** The work branch takes in the target before each new slice starts. A work item older than about two weeks is split.
- **Open.** Whether one orchestrator session per work item holds the context and hands each slice to a fresh subagent, as the GitHub draft proposed. The orchestrator would hold spec, plan and dependencies, integrate the work and record progress on GitHub. A subagent would return a pull request or a review.
- **Open.** What `implement` reads. The first draft gave it `docs/` and its bundle. The GitHub draft gave it only its slice, its spec section and its branch.
- **Assumed.** `implement` and `review-code` read the row for the area of their work item.
- **Assumed.** Code is not precedent. An agent follows a pattern only if a decision record or the reviewed walking skeleton backs it.
- **Assumed.** Every agent hand-back lists the choices it made that the spec did not cover, sorted by how hard they are to reverse. The owner marks each one accepted, assumed or rejected.
- **Assumed.** Code built on an assumption is not extended or copied without asking.
- **Open.** Verification: which fast checks every agent runs, and where non-functional requirements live.

## 6. Review

- **Decided.** The spec gets a review and the code gets a review. They are separate skills.
- **Decided.** A review skill stops when the harness has no subagents, because UC-7 needs a reviewer that sees only the artifact.
- **Open.** Which angles each review covers. The candidate below is a proposal of this document, drawn from the practices reported in `research/0006-review-angles.md`. The owner has not reviewed it. The first draft kept each reviewer persona as a file in the review skill's `references/`.
  - Spec review, reviewer with the spec only: can it restate the spec, and where must a builder guess.
  - Spec review, reviewer with the spec and the repository: scope and simplicity, risks and failure modes, fit with the existing code and test coverage of each requirement.
  - Code review: spec compliance, correctness of the diff, tests that prove the behaviour, repository rules, simplicity.
  - Code review, only when the change touches them: security and operations that cannot be undone.
  - Slice pull request: one fresh reviewer with two separate verdicts, spec first, then quality.
  - Final pull request: one reviewer with the spec, and one blind reviewer with only the diff and the repository.
- **Open.** When small work may skip the spec review. The candidate rule below is a proposal of this document and untested. Every line must hold:
  - It fits one slice and one pull request.
  - It changes no public interface, data schema or stored format.
  - It touches no authentication, payment, secret or destructive operation, and a revert undoes it.
  - It adds no concurrency.
  - It rests on no unverified assumption about an external system.
  - Its intended behaviour and its check fit in two sentences. The code reviewer treats those sentences as the spec.
- **Open.** The number of review rounds, who sorts the findings, and the severity scale.
- **Open.** The definition of done. Proposed and not yet discussed: tests written first and passing, the repository's checks passing, no open finding of the top two severities, acceptance criteria met, docs updated, human approval.
- **Open.** Human gates: a budget for how much review the owner reads.

## 7. Ship

- **Assumed.** A slice squashes into the work branch. The work item lands with a merge commit, which keeps one commit per slice.
- **Open.** Whether the owner approves every slice pull request or only the final one. The GitHub draft had every merge wait for the owner.
- **Open.** Whether `ship` deletes the spec after moving lasting knowledge into `docs/`, or archives it as OpenSpec does. The first draft chose deletion.
  - None of the reference repositories deletes work files. OpenSpec moves a change to `changes/archive/` and updates its living specs, and GSD archives each phase.
  - The Elephant Goldfish Model keeps approved specs and checks them for drift. Spec Kit lets the team choose, and BMAD documents no archive step.
  - Spec drift after implementation is a common complaint.
- **Assumed.** `ship` hands each term that the diff renames or redefines to `update-glossary`. `docs/GLOSSARY.md` is rarely in the diff that makes it wrong, as v1's decision 0014 recorded, and v1 kept it true with this check in every pull request. To do when `ship` is written.

## 8. Tracker and setup

- **Open.** Whether local files are supported later. Section 11 keeps that option's design.
- **Assumed.** A value that can hold only one thing at a time is an issue type or an issue field. Things that can overlap are labels.
- **Assumed.** Issue types and issue fields are defined on the account, personal or organization, under Settings → Planning. Labels are defined per repository. Field visibility matters only in public repositories. [`research/0001-github-native-issue-tracking.md`](research/0001-github-native-issue-tracking.md) holds the facts about each GitHub feature, researched on 2026-11-27.
- **Open.** Whether the classification grows. The GitHub draft proposed:
  - the types Spike (time-boxed research ending in a decision) and Chore (maintenance with no user-facing change);
  - the fields Effort (S, M, L, where L means split it), Agent mode (Autonomous, Assisted, Human only) and an optional Target date;
  - an agent works only on an item whose Agent mode is Autonomous, or Assisted with the owner present;
  - each field pinned only to the types where it matters, such as Effort, Priority and Agent mode on a Task;
  - the flag `needs-info`, and the risk labels `breaking-change`, `security`, `tech-debt` and `performance` for extra review attention.
- **Assumed.** No blocked status and no won't-do status. Order between slices uses blocked-by links, an outside blocker gets the `blocked` label, and dropped work closes as _not planned_ or _duplicate_.
- **Assumed.** Milestones only for releases or real deadlines.
- **Open.** Whether "spec in progress" and "ready for work" need a label, a Project board, or nothing.
  - The GitHub draft proposed a Project Status field: Backlog, Shaping, Ready, In progress, In review, Done. It would store status a second time.
  - Project workflows would then set Backlog when an issue is added, In review when a pull request links, and Done on close.
  - Another proposal: the work item's issue body says "Spec in progress on `feature/123-<slug>`" during shaping.
- **Open.** Which GitHub account agents use. For now it is the owner's. Revisit when a team joins, or when GitHub itself should enforce approvals.
- **Open.** Whether rulesets protect the target and `feature/*`: a pull request, green checks, and one approval for the final pull request.
- **Open.** How an agent records a side finding. Proposed and not yet discussed: a new work item labelled `triage`, at most two per work item. Only the owner's triage moves it into the backlog, linked to a use case. GSD's capture step, which writes todos to local files, is a precedent. The first draft added these limits:
  - A side issue inside the files being touched is fixed or dropped, not recorded.
  - A follow-up for the same use case becomes a slice of the current work item.
  - Only a bug, a risk, or something that needs real effort is recorded.
  - Triage deletes by default, and an untriaged finding expires after a set number of days.
- **Open.** How `setup-workflow` migrates a repository after the workflow changes. No prose-driven setup among the references does. Migration needs a recorded workflow version, and no file in `docs/workflow/` holds one yet.
- **Open.** Updates: how a consuming repository takes in a new version of the workflow.
- **Open.** Cadence and limits: when triage happens, when an old work item in the backlog expires, and a limit on work items in progress. The first draft capped work in progress at about 5, with an age check in CI.

## 9. Existing knowledge skills

- **Assumed.** Everything in `docs/` is safe to publish: no secrets and no private data. To do when a skill that writes into `docs/` gets its guardrails.
- **Assumed.** Docs name a use case or a decision by its ID, such as `UC-3` or `D-0007`, not by its path.
- **Assumed.** `PROJECT.md` shrinks to about half a page as architecture moves to decision records and use case detail into tests. Users, the one-line use case list and non-goals stay. It may become a README section that keeps the `UC-` IDs.
- **Assumed.** A choice of name or term is a glossary entry, not a decision record, unless the term encodes a contested trade-off. v1's `glossary` skill said so. To do: name `docs/GLOSSARY.md` in `record-decision` where it sends a choice that fails the bar.

## 10. Still to brainstorm

- **Open.** Drift and learning: keeping `ARCHITECTURE.md` true, where repeated agent mistakes get fixed, and a retro when a work item ships.
- **Open.** Measuring: rework after merge, work item age, growth of untriaged findings, and how often agents hit an open question.

## 11. Local-files option

- **Open.** Whether local files are supported later. This section keeps the first draft's design for that case. It is not built, and nothing below is decided.

The skills that exist would keep working, since they say "the work item" and read `docs/workflow/tracker.md` for the commands. The option would add the `capture`, `triage` and `status` skills and the claim commit.

What support would add:

- `tracker.md` would describe the file operations for create, list, claim and close.
- `setup-workflow` would write `work/` and the `.gitattributes` entries, and the CI check for IDs and bundle limits.
- The claim commit and the `status` skill would make bundles visible to other developers.

### Principles of this option

- **Knowledge and work state are separate.** `docs/` says what the project is. `work/` says what is undecided and what is next.
- **References go one way.** Work state may reference docs. Docs never reference work state. Nothing outside a bundle references into it.
- **Agents capture, humans commit.** Agents may append to the inbox. Only triage puts something in the backlog.

### The `work/` folder (not planned for now)

```text
work/                      work state: churns constantly
  BACKLOG.md               Next and Later
  INBOX.md                 raw one-line notes from agents
  OPEN_QUESTIONS.md        open questions (Q-n) and working assumptions (A-n)
  bundles/<id>-<slug>/     one folder per piece of work in progress
    SPEC.md                problem, acceptance criteria, out of scope
    tickets/               vertical slices of the spec
```

Each file evolves in its own way:

| Artifact | How it evolves |
| --- | --- |
| `OPEN_QUESTIONS.md` | A question or assumption leaves when you decide it. It becomes a decision record if it passes the bar for one, and is removed otherwise. |
| `BACKLOG.md` | Later: one line each, uncapped. Next: a paragraph each, at most about 10. |
| `INBOX.md` | Empty after every triage. |
| `bundles/` | Exists only while the work is in progress. At most about 5 at once. |

"Now" is not a list. It is whatever folders exist in `work/bundles/`, so there is no shared index to keep in sync. A monorepo has one `work/` at the root.

Each assumption gets an `ASSUMPTION(A-n)` marker at its site in code. A new bundle that touches an area with assumptions makes you confirm or change them first.

### Steps of this option

The option adds these steps around the loop:

| Step | Trigger | What happens | Output |
| --- | --- | --- | --- |
| capture | any time, by agents | Append one line about a side issue. No fixing outside scope, no slice. | line in `INBOX.md` |
| triage | regularly, by you | Each inbox line is deleted (the default), moved to Later or Next with a UC link, or turned into an open question. | empty inbox |
| kickoff | when a Next item starts | Claim the bundle, then shape it as this file describes. | bundle, decision records |
| close | in the merging PR | Distill lasting knowledge into `docs/`. Delete the bundle, or archive it if section 7, "Ship", decides so. Run the ID check. | updated docs, no bundle |

### Visibility for several developers

A bundle that exists only on your machine or your branch is invisible to everyone else, unlike a GitHub issue. The proposed solution is to announce first, then work:

1. **Claim commit.** The first act of kickoff is a small commit pushed straight to `main`, the one exception to work items touching the target only when complete, or an auto-merged PR if the branch is protected. It contains only `work/bundles/<id>-<slug>/SPEC.md` as a stub with front matter: `owner`, `started`, `uc`, `status: claimed`.
2. **Draft PR.** The work branch opens a draft PR at once. The spec evolves on the branch, so the PR shows its latest state, and the PR list is the live board.
3. **Status check.** A `status` skill runs `git fetch` and lists the bundles on `origin/main` with owner and age. Kickoff runs it first and stops if a new bundle overlaps an active one.
4. **Collision-free IDs.** Use `YYMMDD-slug` or owner initials, not sequential numbers, since two developers would pick the same next number.
5. **Fewer merge conflicts.** `INBOX.md` and `BACKLOG.md` are line-based and use `merge=union` in `.gitattributes`.
6. **Removal.** The final PR deletes the bundle, including the stub on `main`, when it merges.

The trade-off: `main` shows that a bundle exists and who owns it, but the current spec is on the branch. That is acceptable for one to a few developers. An earlier idea, one thin issue per bundle holding only title, owner and bundle ID, remains if the PR list proves too weak as a board.

Checks in CI:

- every `UC-`, `Q-`, `A-` and `D-` ID that is referenced exists, including the `ASSUMPTION(A-n)` markers;
- nothing in `docs/` links into `work/`;
- no more than about 5 bundles, and none older than an agreed age.

### Terms of this option

A fresh-context subagent reviewed the terms. Its verdicts on the terms only this option uses:

| Term | Verdict | Recommendation | Status |
| --- | --- | --- | --- |
| `work/` | keep | keep | settled |
| `bundles/` | change to `active/`, call the unit an "item" | keep `bundles/`: distinctive, easy to search, and it collides with nothing in GitHub or Claude Code | **open** |
| `BACKLOG.md`, `INBOX.md`, `OPEN_QUESTIONS.md` | keep | keep | settled |
| Now / Next / Later | keep | keep, with Now derived from bundles | settled |
| promote (Next to Now) | change to `kickoff` | adopt, or `refine` if you prefer the Scrum word | **open** |
| capture, triage, close | keep | keep | settled |
| "temporary docs", "horizon" | change to "work state", "backlog section" | adopt | settled |

It also found two collisions: "bundle" versus build bundles, and "Now item" versus "bundle" as two names for one thing.

### Open questions of this option

1. `bundles/`, `active/` or `changes/`, the OpenSpec term.
2. Claim commit straight to `main`, or always through an auto-merged PR.
3. The bundle ID format.
