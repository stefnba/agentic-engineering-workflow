# Undecided

Nothing in this file is settled. Build on a working assumption and say that you did. Ask the owner before building on an open question.

## Open questions

### Shaping

The other open points of shaping sit under "Not settled" in the files of `docs/skill-rationale/`, such as `write-spec.md`.

- **Q-22: What is the shortcut?** It does not depend on whether the work is small or large. Options: a work item that has a spec and a review but is always built as one slice; or no shortcut, as `docs/skill-rationale/write-spec.md` records. Settles it: not given. Blocks: the Shortcut section of `docs/walkthrough.md`, and whether Build may start from a request without a spec.

### Distribution

- **Q-2: How do consuming repositories install the skills?** Options: a plugin for both harnesses, `npx skills add`, or both, with the plugin as the main way, updated through a version bump, and `npx skills add` as the fallback. Settles it: not given. Blocks: distribution, the roadmap's Later theme.
- **Q-3: Do the skill names share a unique prefix?** Options: a unique prefix, or none. Settles it: not given. Blocks: distribution, because renaming a skill after users install it breaks their installs.
- **Q-21: How does a consuming repository's `docs/workflow/` take in a changed template?** A rerun of `setup-workflow` finds missing rows and named lines, and changed command rows and types. It misses other changed text, such as a renamed status in `tracker.md` or a changed `Spec draft` line in `git.md`. Options: a workflow version recorded in `docs/workflow/`, or a rerun that compares all template text. Settles it: not given. Blocks: distribution, the roadmap's Later theme.

### Branches and shipping

- **Q-5: Does the workflow support work landing on `dev`, with releases from `dev` to `main`?** Options: yes, with a temporary dev branch, or a long-lived `dev` that is the default branch or whose release pull request closes the work items; or no, with work landing on the default branch. Settles it: not given. Blocks: the shipping skill.
- **Q-17: Which number and slug name a slice's branch and worktree?** Options: the number and title of the slice's ticket; or the parent work item's number with the slice's own slug. `docs/workflow/git.md` names only "the number of the work item" and "its title", and with both taken from the parent, a slice's worktree path `.worktrees/<number>-<slug>` is the same as its work branch's. With the parent's number, a slice's pull request also counts as the work item's own, so the work item can read as Ready to review while its slices are still being built. Only a work item with more than one slice has slice branches; a work item with one slice is built directly on its work branch, `work/<number>-<slug>` (D-0002). Settles it: not given. Blocks: the implement skill, `docs/workflow/git.md` and its template in `setup-workflow`.

### Tracker and setup

- **Q-7: Are a work item's type and priority GitHub issue fields or labels?** Options: issue types and fields, with GitHub's default fields Priority (Urgent, High, Medium, Low), Effort, Start date and Target date, which every account, personal or organization, has had since 2026-11-11; or the labels `P0` to `P3` that the `setup-workflow` templates write, with type labels when the account has no issue types. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts. Blocks: the tracker templates of `setup-workflow`.
- **Q-8: Does the tracker read GitHub's native issue status?** Options: the native status, in public preview since 2026-11-23, whose fixed set has no Shaping or Ready and which `gh` cannot set yet; or the status derived from the issue and its pull request, as `docs/workflow/tracker.md` does now. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts, in its sections on issue status. Blocks: `docs/workflow/tracker.md`.
- **Q-9: Does `setup-workflow` write issue forms, a pull request template and `.github/labels.yml`?** Options: issue forms for Backlog item, Task and Bug with blank issues disabled, a pull request template holding `Closes #N`, what changed, whether spec sections changed and how it was verified, and a `labels.yml` that an Action syncs; or none of these. Settles it: not given. Blocks: `setup-workflow`.
- **Q-20: How does a row of `docs/workflow/areas.md` record where a shared package keeps its `ARCHITECTURE.md`?** A row has one Docs cell, and D-0017 lets a shared package hold that one file in a docs folder of its own. Options: not given. Settles it: not given. Blocks: `setup-workflow` and `find-area` handling a shared package's `ARCHITECTURE.md`.

### This file and assumptions

- **Q-11: When does an open question go in this file, and when does it become a work item flagged `needs-decision`?** Options: as proposed, the work item when it blocks one work item, and this file when it concerns the foundation and blocks no single item yet; no other option given. Settles it: not given. Blocks: `update-undecided`.
- **Q-13: When is this file deleted?** Options: as proposed, when it is empty, or when the repository leaves greenfield mode. Settles it: not given. Blocks: `update-undecided`.
- **Q-15: How does code mark where it rests on an assumption?** Options: an `ASSUMPTION(A-n)` marker at its site; no other option given. Settles it: not given. Blocks: not given.

### Repository layout

- **Q-19: Does starting a session in any folder of the repository rule out a Claude Code project plugin?** Options: not given. Settles it: not given; an earlier test loaded such a plugin only from the repository root. Blocks: the plugin option of Q-2.

## Working assumptions

- **A-3: A work item's type names the kind of work: `Feature` adds or changes what the product does, `Bug` is something wrong, `Task` is any other work and the ticket of a slice.** Why: the type is set at capture, before slicing knows the number of slices. Stands in for the choice among the earlier options: by number of slices, set or changed at publish; by kind of work, with tickets taking `Task`, which this is; or types for work items only, with tickets untyped. Cost to change: the Type line of `docs/workflow/tracker.md` and of its template in `setup-workflow`, a rerun in each installed repository, and new types on existing issues; untyped tickets also change the ticket command. The filter `no:parent-issue` tells a work item from a ticket without a type (tested with gh 2.106.1 on 2026-12-21).
