# Tracker

The repository that holds the work items, and the types, priorities and labels they can get. The `track-work` skill holds the commands. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Work items are GitHub issues in `stefnba/agentic-engineering-workflow`.

## Classification

The type and the priority are GitHub's own issue type and Priority field. Each label below has the meaning after its dash; that meaning is also its description on GitHub.

**The labels are not created on GitHub yet.** A rerun of `setup-workflow` creates them.

- Type: `Feature` — Adds or changes what the product does. `Bug` — The product does something wrong. `Task` — Any other work, such as a refactor, docs or an upgrade, and the ticket of a slice.
- Priority: `Urgent` — Drop other work and do this first. `High` — Next up after Urgent. `Medium` — Planned, after High. `Low` — When time allows.
- `area:workflow` — Work anywhere in the repository
- `needs-decision` — Waits on a decision
- `blocked` — Waits on other work or an outside party
