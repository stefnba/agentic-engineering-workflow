# Undecided

Nothing in this file is settled. Ask the owner before building on any of it.

## Open questions

- **Q-1: What is the document that shaping writes for a large work item called, and how does it scale with the size of the work?** Options: "spec", the working name, or another name. Settles it: report `docs/research/0016-shaping-document.md` holds the evidence; the owner chooses. Blocks: the shaping skill.
- **Q-2: How do consuming repositories install the skills?** Options: a plugin for both harnesses, `npx skills add`, or both. Settles it: not given. Blocks: distribution, the roadmap's Later theme.
- **Q-3: Do the skill names share a unique prefix?** Options: a unique prefix, or none. Settles it: not given. Blocks: distribution, because renaming a skill after users install it breaks their installs.
- **Q-4: Where does the spec of a large work item live?** Options: the body of the work item's tracker entry, or a file on its work branch that is removed before the final merge. Settles it: not given. Blocks: the shaping skill.
- **Q-5: Does agent work target `dev`, with releases going from `dev` to `main`?** Options: yes, with a temporary dev branch, or a long-lived `dev` that is the default branch or whose release pull request closes the work items; or no, with work landing on `main`. Settles it: not given. Blocks: `docs/workflow/git.md` and the shipping skill.
- **Q-6: Does a small work item get a spec?** Options: none, with its intent in the tracker entry, as mattpocock/skills and v1's direct route do; a short spec that the user still approves, as superpowers and BMAD's oneshot spec do; or a choice per work item from questions on uncertainty and impact, as v1 made. Settles it: the owner's choice; report `docs/research/0016-shaping-document.md` holds the evidence. Blocks: the shaping skill and UC-6.

## Working assumptions

- **A-1: The spec of a large work item holds intent, non-goals, acceptance criteria, slices and open questions.** Why: the owner set it on 2026-11-28 as a starting point, to settle when the shaping skill is written. Cost to change: not given. Was part of Q-1.
