# Agentic Engineering Workflow

Agent skills, installed into other repositories, for one engineering loop: shape work, implement, review and ship. They give a small team the practices larger teams use, such as pull requests, review and tests, without the overhead.

## Users

- A solo developer who builds with coding agents and needs their work shaped, reviewed and shipped in a way that stays understandable. This is the main user.
- A small team, which must be able to use the skills without a redesign.

## Use cases

- UC-1: A developer records a repository's target branch, check commands, tracker labels and models once, for every later skill to read.
- UC-2: A developer describes a project, new or existing, so that a fresh agent can tell what is settled from what is open.
- UC-3: A developer gets a question about outside facts answered in a report whose findings are checked against their sources.
- UC-4: A developer splits large work into a feature with tickets, each a vertical slice that can be tested and reviewed alone.
- UC-5: A developer drops an unfinished feature by deleting one branch, and the target branch stays untouched.
- UC-6: A developer ships small work through a shortcut that skips the spec and the feature branch.
- UC-7: A developer gets the spec and the code each reviewed by a fresh agent that sees only the artifact.
- UC-8: A developer approves every spec and every merge, and no agent merges on its own.

## Constraints

- Every skill runs under both Claude Code and Codex, so a skill uses only mechanisms both harnesses have.

## Non-goals

- No scripts that encode the workflow itself, such as claim, publish or land. Version 1 had such scripts, and 28 of their 30 commits fell within five days. A script is still allowed where it clearly helps.
- No hooks. Three of the reference repositories removed or sidelined theirs.
- Not enterprise grade. The skills serve one developer or a small team, and practices that only pay off in a large organization stay out.
