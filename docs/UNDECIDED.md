# Undecided

Nothing in this file is settled. Ask the owner before building on any of it.

## Open questions

### Shaping

- **Q-1: What is the document that shaping writes for a large work item called, and how does it scale with the size of the work?** Options: "spec", the working name, or another name. Settles it: report `docs/research/0016-shaping-document.md` holds the evidence; the owner chooses. Blocks: the shaping skill.
- **Q-6: Does a small work item get a spec?** Options: none, with its intent in the tracker entry, as mattpocock/skills and v1's direct route do; a short spec that the user still approves, as superpowers and BMAD's oneshot spec do; or a choice per work item from questions on uncertainty and impact, as v1 made. Settles it: the owner's choice; report `docs/research/0016-shaping-document.md` holds the evidence. Blocks: the shaping skill and UC-6.

### Distribution

- **Q-2: How do consuming repositories install the skills?** Options: a plugin for both harnesses, `npx skills add`, or both; the first draft made the plugin primary, with updates through a version bump, and `npx skills add` the fallback. Settles it: not given. Blocks: distribution, the roadmap's Later theme.
- **Q-3: Do the skill names share a unique prefix?** Options: a unique prefix, or none. Settles it: not given. Blocks: distribution, because renaming a skill after users install it breaks their installs.

### Branches and shipping

- **Q-5: Does the workflow support work landing on `dev`, with releases from `dev` to `main`?** Options: yes, with a temporary dev branch, or a long-lived `dev` that is the default branch or whose release pull request closes the work items; or no, with work landing on the default branch. Settles it: not given. Blocks: the shipping skill.
- **Q-17: Which number and slug name a slice's branch and worktree?** Options: the slice's own sub-issue number and title; or the parent work item's number with the slice's own slug. `docs/workflow/git.md` names only "the number of the work item" and "its title", and with both taken from the parent, a slice's worktree path `.worktrees/<number>-<slug>` is the same as its work branch's. Settles it: not given. Blocks: the implement skill, `docs/workflow/git.md` and its template in `setup-workflow`.

### Tracker and setup

- **Q-7: Are a work item's type and priority GitHub issue fields or labels?** Options: issue types and fields, as the GitHub draft used, with GitHub's default fields Priority (Urgent, High, Medium, Low), Effort, Start date and Target date, which every account, personal or organization, has had since 2026-11-11; or the labels `P0` to `P3` that the `setup-workflow` templates write, with type labels when the account has no issue types. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts. Blocks: the tracker templates of `setup-workflow`.
- **Q-8: Does the tracker read GitHub's native issue status?** Options: the native status, in public preview since 2026-11-23, whose fixed set has no Shaping or Ready and which `gh` cannot set yet; or the status derived from the issue and its pull request, as `docs/workflow/tracker.md` does now. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts, in its sections on issue status. Blocks: `docs/workflow/tracker.md`.
- **Q-9: Does `setup-workflow` write issue forms, a pull request template and `.github/labels.yml`?** Options: issue forms for Backlog item, Task and Bug with blank issues disabled, a pull request template holding `Closes #N`, what changed, whether spec sections changed and how it was verified, and a `labels.yml` that an Action syncs; or none of these. Settles it: not given. Blocks: `setup-workflow`.
- **Q-10: Does the workflow block in `AGENTS.md` also carry the rules that hold when no skill runs?** Options: a section of rules, which the first draft gave about 15 lines; or no rules, with the important ones in CI, because agents ignore long rule files, as reported for Spec Kit's constitution. Settles it: not given. Blocks: `skills/setup-workflow/templates/agents-block.md`.

### This file and assumptions

- **Q-11: When does an open question go in this file, and when does it become a work item flagged `needs-decision`?** Options: as proposed, the work item when it blocks one work item, and this file when it concerns the foundation and blocks no single item yet; no other option given. Settles it: not given. Blocks: `update-undecided`.
- **Q-12: Where does a working assumption live?** Options: in this file; or only in the file of the skill that records it, since `update-project` and `record-decision` already write an "Assumed:" line, which a line here would repeat. Settles it: not given. Blocks: `update-undecided`.
- **Q-13: When is this file deleted?** Options: as proposed, when it is empty, or when the repository leaves greenfield mode. Settles it: not given. Blocks: `update-undecided`.
- **Q-14: Does one ID series serve both questions and assumptions?** Options: one series; or two, `Q-n` and `A-n` as now, where a question that becomes an assumption gets a new ID. Settles it: not given. Blocks: `update-undecided`.
- **Q-15: How does code mark where it rests on an assumption?** Options: an `ASSUMPTION(A-n)` marker at its site, as the first draft's local-files design used; no other option given. Settles it: not given. Blocks: not given.

### Repository layout

- **Q-16: How does the workflow lay out its files in a monorepo?** Options: as the owner's earlier design assumed, with no monorepo logic in any skill: one tracker for the whole repository, one `area:*` label per app, and a work item that spans apps as one issue whose slices carry different labels; the project docs and decision records at the root only, and the glossary at the root unless two apps use one word differently; a root architecture overview, with an app's own architecture doc only when it has its own shape; and the skills copied into the repository, because Claude Code loads a project plugin only from the repository root, per `docs/experiments/harness-tests.md`. No other option given. Settles it: not given; report `docs/research/0015-monorepo-handling.md` holds the evidence. Blocks: UC-11.

## Working assumptions

- **A-1: The spec of a large work item holds intent, non-goals, acceptance criteria, slices and open questions.** Why: the owner set it on 2026-11-28 as a starting point, to settle when the shaping skill is written. Cost to change: not given. Was part of Q-1.
- **A-2: Shaping iterates the spec of a large work item, slices included, in a local file until the owner approves it.** At approval the spec goes to the body of the work item's issue, and each slice becomes a sub-issue of it. The sub-issues follow the build order in the parent's list, with blocked-by links where a slice needs another first. Each sub-issue copies its slice's acceptance criteria word for word and points to the spec for the rest. Why: the spec gets git diffs while it changes most, and one place everyone sees once approved (D-0001); an issue keeps every edit as a full snapshot, not a git diff. Cost to change: the shaping skill only, which does not exist yet. Closing a parent leaves its sub-issues open, and an issue body holds at most 262,144 bytes, per report `docs/research/0001-github-native-issue-tracking.md`. Was Q-4.
