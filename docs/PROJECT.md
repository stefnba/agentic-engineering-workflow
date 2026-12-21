# Agentic Engineering Workflow

Agent skills, installed into other repositories, for one engineering loop: shape work, implement, review and ship. Agents left without a record of what is settled make choices nobody decided, and later work builds on them; a new repository, with no code to anchor on, suffers most. The skills give one developer or a small team the practices larger teams use, such as pull requests, review and tests, without the overhead.

## Users

- A solo developer who builds with coding agents and needs their work shaped, reviewed and shipped in a way that stays understandable. This is the main user.
- A small team, which must be able to use the skills without a redesign.

## Use cases

- UC-1: A user records a repository's workflow facts once, for every later skill to read.
- UC-2: A user describes a project, new or existing, so that an agent new to the repository can tell what is settled from what is open.
- UC-3: A user gets a question about outside facts answered in a report whose findings are checked against their sources.
- UC-4: A user splits a work item into slices, each tested and reviewed alone.
- UC-5: A user drops an unfinished work item, and the target branch stays untouched.
- UC-6: A user ships a work item with one slice in one pull request, without a work branch.
- UC-7: A user gets the spec and the code each reviewed by subagents that never saw the author's reasoning.
- UC-8: A user decides what reaches the target branch: nothing merges without their approval of the spec and the code.
- UC-9: A user keeps the root README, and the README of each app, short and true: what the repository or the app is, how to run it and where to go next.
- UC-10: A user chooses which work item an agent works on; an agent never picks one up on its own.
- UC-11: A user runs the workflow in a monorepo.

## Constraints

- Every skill runs under both Claude Code and Codex, because both are widely used. Each skill therefore has one text that both harnesses read unchanged; D-0006 holds the rules that keep it neutral.

## Non-goals

- No scripts that encode the workflow itself, such as claim, publish or land. Version 1 had such scripts, and 28 of their 30 commits fell within five days. A script is still allowed where it clearly helps.
- No hooks, for now. Each harness handles hooks differently, and the reference repositories barely use them. Revisit if a guardrail that prose cannot hold needs one.
- Not a template repository. A template cannot be updated after it is copied.
- Not enterprise grade. The skills serve one developer or a small team, and practices that only pay off in a large organization stay out.

## Roadmap

- Now: knowledge docs, setup and the READMEs (UC-1 to UC-3, UC-9)
- Next: the shape, implement, review and ship loop (UC-4 to UC-8)
- Later: distribution and updates for consuming repositories
