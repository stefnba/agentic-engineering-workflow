<!-- Fill every slot; delete these comments as you fill. -->

# Tracker

The repository that holds the work items, and the types, priorities and labels they can get. The `track-work` skill holds the commands. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

Work items are GitHub issues in `{{OWNER}}/{{REPO}}`.

## Classification

The type and the priority are GitHub's own issue type and Priority field. Each label below has the meaning after its dash; that meaning is also its description on GitHub.

- Type: `Feature` — Adds or changes what the product does. `Bug` — The product does something wrong. `Task` — Any other work, such as a refactor, docs or an upgrade, and the ticket of a slice.

<!-- When the account has no issue types, replace the first sentence
under Classification with "The priority is GitHub's own Priority field.", and
replace the Type line with these type labels:
- `type:feature` — Adds or changes what the product does
- `type:task` — Any other work, such as a refactor, docs or an upgrade, and the ticket of a slice
- `type:bug` — The product does something wrong -->

- Priority: `Urgent` — Drop other work and do this first. `High` — Next up after Urgent. `Medium` — Planned, after High. `Low` — When time allows.
- `area:{{AREA}}` — Work in {{PATH}}

<!-- One line per row of docs/workflow/areas.md. For an area at path `.`, write
"Work anywhere in the repository" in place of "Work in .". Example:
- `area:web` — Work in apps/web
A label that only one area uses, such as a `needs-design` label for a client, gets one more line
under the label lines, with the area's label in the rule's place. Example:
- `needs-design` — Waits on a design; only with `area:web` -->

- `needs-decision` — Waits on a decision
- `blocked` — Waits on other work or an outside party

<!-- Remove a label the user declined. When the user wants the labels created later, keep them,
and put this line under the Classification intro:
**The labels are not created on GitHub yet.** A rerun of `setup-workflow` creates them. -->
