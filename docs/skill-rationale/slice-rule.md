# Why slice-rule is built this way

For maintainers. `skills/slice-rule/SKILL.md` wins where the two differ.

## Reasons

- **The slice rule: a skill of its own, open to the model.** Writing a spec, reviewing its cut and, once `implement` exists, a new cut during a build need the same text, and a skill only the user starts cannot be called (D-0005). Rejected: the rule inside the spec-writing skill, which a reviewer would have to open whole. Source: Assumed, 2026-12-25.
- **The slice rule: no default number.** A stated default of one anchors the agent on one. That is the owner's judgement, and no report measures it. Report `docs/research/0022-vertical-slicing-and-change-size.md` supports splitting only when an item is too big. Source: owner, 2026-12-21.
- **What every slice is: the revertable criterion.** It comes from the version 1 rules; report `docs/research/0022-vertical-slicing-and-change-size.md` has no finding on it. Source: owner, 2026-12-21.

## Not settled

**Assumed** means the agent chose it and the owner has not confirmed it. A point the owner leans towards says so.

- **Open.** Whether "fitting" gets a figure. Report `docs/research/0022-vertical-slicing-and-change-size.md` finds no measured limit for review: Google's 100 lines is a judgement and SmartBear's 200 to 400 lines a vendor figure. Its build-side figures: agent success under 10% once a patch spans three files or 100 lines, in mid-2025 data it calls dated (SWE-bench-Live), and OpenAI's advice of about an hour of work or a few hundred lines per task. Settles it: use in a real repository, after which the owner picks a guide figure, labelled as judgement, or none.
- **Open.** Whether agents cut too often or join too much. Nothing guards against joining too much: one slice has no cut, so it carries no reason, and the user confirms the number one without seeing why. Proposed: state why the work fits one slice. Settles it: the owner's choice, then a trial.
- **Open.** Whether a refactor may join a behaviour change in one slice. The join step allows it whenever the result fits; report `docs/research/0022-vertical-slicing-and-change-size.md` lists keeping them apart among agent-era rules with no measurement behind it. The same report quotes Google's guide for human review advising it too, also without a measurement. Settles it: the owner's choice.
- **Open.** Whether a slice git cannot undo is cut on its own. It fails "revertable" joined or cut, so that criterion gives no reason to cut it. Settles it: the owner's choice.
- **Open.** Whether expand, migrate and contract are three slices or steps inside one. Settles it: the owner's choice.
- **Open.** Work that does not fit one build session and one review and cannot be cut without breaking the system, such as a dependency upgrade across a monorepo. Proposed: it stays one slice, the spec says it exceeds fitting, and the user accepts the larger review. Settles it: the owner's choice.
- **Open.** Parallel work: cutting slices so parallel agents do not collide. Settles it: the owner's choice.
