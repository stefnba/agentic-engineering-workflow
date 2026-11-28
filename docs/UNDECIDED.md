# Undecided

Nothing in this file is settled. Ask the owner before building on any of it.

## Open questions

- **Q-1: What is the document that shaping writes for a large work item called, and how does it scale with the size of the work?** Options: "spec", the working name, or another name. Settles it: report `docs/research/0016-shaping-document.md` holds the evidence; the owner chooses. Blocks: the shaping skill.
- **Q-2: How do consuming repositories install the skills?** Options: a plugin for both harnesses, `npx skills add`, or both; the first draft made the plugin primary, with updates through a version bump, and `npx skills add` the fallback. Settles it: not given. Blocks: distribution, the roadmap's Later theme.
- **Q-3: Do the skill names share a unique prefix?** Options: a unique prefix, or none. Settles it: not given. Blocks: distribution, because renaming a skill after users install it breaks their installs.
- **Q-5: Does the workflow support work landing on `dev`, with releases from `dev` to `main`?** Options: yes, with a temporary dev branch, or a long-lived `dev` that is the default branch or whose release pull request closes the work items; or no, with work landing on the default branch. Settles it: not given. Blocks: the shipping skill.
- **Q-6: Does a small work item get a spec?** Options: none, with its intent in the tracker entry, as mattpocock/skills and v1's direct route do; a short spec that the user still approves, as superpowers and BMAD's oneshot spec do; or a choice per work item from questions on uncertainty and impact, as v1 made. Settles it: the owner's choice; report `docs/research/0016-shaping-document.md` holds the evidence. Blocks: the shaping skill and UC-6.

## Working assumptions

- **A-1: The spec of a large work item holds intent, non-goals, acceptance criteria, slices and open questions.** Why: the owner set it on 2026-11-28 as a starting point, to settle when the shaping skill is written. Cost to change: not given. Was part of Q-1.
- **A-2: Shaping iterates the spec of a large work item, slices included, in a local file until the owner approves it.** At approval the spec goes to the body of the work item's issue, and each slice becomes a sub-issue of it. The sub-issues follow the build order in the parent's list, with blocked-by links where a slice needs another first. Each sub-issue copies its slice's acceptance criteria word for word and points to the spec for the rest. Why: the spec gets git diffs while it changes most, and one place everyone sees once approved (D-0001); an issue keeps every edit as a full snapshot, not a git diff. Cost to change: the shaping skill only, which does not exist yet. Closing a parent leaves its sub-issues open, and an issue body holds at most 262,144 bytes, per report `docs/research/0001-github-native-issue-tracking.md`. Was Q-4.
