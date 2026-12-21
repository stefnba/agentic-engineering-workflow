# Notes for review-code

Points to build into this skill when it is written, grouped by the review that showed the need.

## Too much noise

A plan review whose findings the owner judged mostly noise: `AGENTS.md` already told the agent to leave out a suggestion that fixes no failure, and it did not.

- **Each finding names its failure:** a concrete input or state, and the wrong result it leads to. A finding without one is dropped by its form, not by judgment.
- **The reviewer finds, and the main agent sorts.** The main agent asks of each finding: does something fail in real use, or would the builder hit it and fix it on the spot? It shows only the findings that pass and says how many it dropped, so the owner can ask for them.
- **The reviewer gets the goal, not only the artifact.** A reviewer that sees only the artifact reports everything it can find. One that knows what the work is for can drop what falls outside it.
- **The report states no count in prose.** The list shows its own length, so no number can disagree with it.

## Choices nobody approved

A code review in another repository passed a change with a design reviewer and a correctness reviewer. The owner then asked the main agent what in the change they might disagree with or find surprising, and it named several points neither reviewer had raised. One was a default the author picked because the platform and every reference used it, not because the feature needed it. The design reviewer looked only for a cheaper way to the same result, and the correctness reviewer only for defects against the contract, so a reasonable choice the owner never made passed both.

- **The reviewer lists the choices made for the owner.** Each choice that changes behaviour and that neither the goal, the spec nor a decision record settled: what the code does, the main alternative, and what the choice rests on. The list is not filtered for wrong choices; the owner decides.
- **The reviewer flags a choice the code made that rests only on precedent.** A default copied from the platform, a reference or existing code shows what others do, not what this work needs. A choice the spec made is the spec review's to question.
- **A stated goal turns a choice into a condition.** Once the goal or the spec states the behaviour the owner wants, such as what clearing a selection does, the correctness review checks it like any other requirement.

## From the design notes

Moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07. Each point there starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" is the draft named in the design notes, section "Earlier drafts".

- **Decided.** The spec gets a review and the code gets a review. They are separate skills.
- **Decided.** A review skill stops when the harness has no subagents, because UC-7 needs reviewers that never saw the author's reasoning.
- **Decided.** A review is done by several subagents, one per angle, never by one subagent that covers everything. Decided by the owner on 2026-12-21. Which angles exist is the Open point below.
- **Open.** Which angles each review covers. The candidate below is a proposal of the design notes, drawn from the practices reported in `docs/research/0006-review-angles.md`. The owner has not reviewed it. The first draft kept each reviewer persona as a file in the review skill's `references/`.
  - Code review: spec compliance, correctness of the diff, tests that prove the behaviour, repository rules, simplicity.
  - Code review, only when the change touches them: security and operations that cannot be undone.
  - Slice pull request: one fresh reviewer with two separate verdicts, spec first, then quality.
  - Final pull request: one reviewer with the spec, and one blind reviewer with only the diff and the repository.
- **Open.** The number of review rounds, who sorts the findings, and the severity scale.
- **Open.** Where review findings go: comments on the pull request, or a report to the owner in the session. Raised by the owner on 2026-12-16 together with avoiding review rounds that find nothing new or only nits.
- **Open.** Human gates: a budget for how much review the owner reads.
