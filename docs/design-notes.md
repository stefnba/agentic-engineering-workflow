# Design notes

The owner's working draft of the workflow's design: open questions, assumed points and decided points that have no home yet. A point that concerns one skill not written yet sits in that skill's `notes.md` instead, such as `skills/shape/notes.md`. Build on nothing in this file without asking the owner, unless its item says **Decided**. An open or assumed item moves to [`UNDECIDED.md`](UNDECIDED.md) when work comes to need it, such as shaping the skill it concerns.

Each item starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the item says what would settle it.

An item leaves this file in the commit that gives it a home: [`PROJECT.md`](PROJECT.md), [`ARCHITECTURE.md`](ARCHITECTURE.md), a decision record, a skill, or the `notes.md` of the skill it concerns. A **Decided** item still listed here is waiting for that home.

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

D-0006 holds the decided rules: one skill text serves both harnesses.

- **Open.** Whether Codex needs its own plugin manifest, and how it treats the front matter keys `context: fork` and `hooks`. The repositories disagree, so only a test run settles it.

### Skill conventions

- **Decided.** The folders have generic names, `docs/` and not a name of this workflow. Every reference tool uses a folder named after itself, such as `.specify/` or `openspec/`, which ties the repository to that tool.
- **Decided.** Each skill that needs a file in `docs/workflow/` says what to do when it is missing: tell the user to run `setup-workflow`.

### Knowledge and restraint

- **Assumed.** Docs never link to a work item. A work item may link to docs.
- **Assumed.** Undecided is a state. An agent never resolves an open question silently. It stops and asks, or takes the cheapest reversible option and records it as an assumption.
- **Assumed.** A durable decision goes into a short decision record or a code comment, not only into an issue, because closed issues are rarely read.

## 8. Tracker and setup

- **Open.** Whether local files are supported later. D-0001 names the commit that keeps the first draft's design for that option.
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

- **Decided.** Everything in `docs/` is safe to publish: no secrets and no private data. To do when a skill that writes into `docs/` gets its guardrails.
- **Decided.** Docs name a use case or a decision by its ID, such as `UC-3` or `D-0007`, not by its path.
- **Assumed.** `PROJECT.md` shrinks to about half a page as architecture moves to decision records and use case detail into tests. Users, the one-line use case list and non-goals stay. It may become a README section that keeps the `UC-` IDs.

## 10. Still to brainstorm

- **Open.** Drift and learning: keeping `ARCHITECTURE.md` true, where repeated agent mistakes get fixed, and a retro when a work item ships.
- **Open.** Measuring: rework after merge, work item age, growth of untriaged findings, and how often agents hit an open question.
