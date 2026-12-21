# Undecided

Nothing in this file is settled. Build on a working assumption and say that you did. Ask the owner before building on an open question.

## Open questions

### Shaping

None here. The open points of the shaping skill sit in `skills/shape/notes.md` until that skill is written.

### Distribution

- **Q-2: How do consuming repositories install the skills?** Options: a plugin for both harnesses, `npx skills add`, or both; the first draft made the plugin primary, with updates through a version bump, and `npx skills add` the fallback. Settles it: not given. Blocks: distribution, the roadmap's Later theme.
- **Q-3: Do the skill names share a unique prefix?** Options: a unique prefix, or none. Settles it: not given. Blocks: distribution, because renaming a skill after users install it breaks their installs.

### Branches and shipping

- **Q-5: Does the workflow support work landing on `dev`, with releases from `dev` to `main`?** Options: yes, with a temporary dev branch, or a long-lived `dev` that is the default branch or whose release pull request closes the work items; or no, with work landing on the default branch. Settles it: not given. Blocks: the shipping skill.
- **Q-17: Which number and slug name a slice's branch and worktree?** Options: the number and title of the slice's ticket; or the parent work item's number with the slice's own slug. `docs/workflow/git.md` names only "the number of the work item" and "its title", and with both taken from the parent, a slice's worktree path `.worktrees/<number>-<slug>` is the same as its work branch's. Only a work item with more than one slice has slice branches; a work item with one slice uses its own branch, `work/<number>-<slug>` (D-0002). Settles it: not given. Blocks: the implement skill, `docs/workflow/git.md` and its template in `setup-workflow`.

### Tracker and setup

- **Q-7: Are a work item's type and priority GitHub issue fields or labels?** Options: issue types and fields, as the GitHub draft used, with GitHub's default fields Priority (Urgent, High, Medium, Low), Effort, Start date and Target date, which every account, personal or organization, has had since 2026-11-11; or the labels `P0` to `P3` that the `setup-workflow` templates write, with type labels when the account has no issue types. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts. Blocks: the tracker templates of `setup-workflow`.
- **Q-8: Does the tracker read GitHub's native issue status?** Options: the native status, in public preview since 2026-11-23, whose fixed set has no Shaping or Ready and which `gh` cannot set yet; or the status derived from the issue and its pull request, as `docs/workflow/tracker.md` does now. Settles it: not given; report `docs/research/0001-github-native-issue-tracking.md` holds the facts, in its sections on issue status. Blocks: `docs/workflow/tracker.md`.
- **Q-9: Does `setup-workflow` write issue forms, a pull request template and `.github/labels.yml`?** Options: issue forms for Backlog item, Task and Bug with blank issues disabled, a pull request template holding `Closes #N`, what changed, whether spec sections changed and how it was verified, and a `labels.yml` that an Action syncs; or none of these. Settles it: not given. Blocks: `setup-workflow`.

### This file and assumptions

- **Q-11: When does an open question go in this file, and when does it become a work item flagged `needs-decision`?** Options: as proposed, the work item when it blocks one work item, and this file when it concerns the foundation and blocks no single item yet; no other option given. Settles it: not given. Blocks: `update-undecided`.
- **Q-13: When is this file deleted?** Options: as proposed, when it is empty, or when the repository leaves greenfield mode. Settles it: not given. Blocks: `update-undecided`.
- **Q-15: How does code mark where it rests on an assumption?** Options: an `ASSUMPTION(A-n)` marker at its site, as the first draft's local-files design used; no other option given. Settles it: not given. Blocks: not given.

### Repository layout

- **Q-19: Does starting a session in any folder of the repository rule out a Claude Code project plugin?** Options: not given. Settles it: not given; an earlier test loaded such a plugin only from the repository root. Blocks: the plugin option of Q-2.

## Working assumptions

None.
