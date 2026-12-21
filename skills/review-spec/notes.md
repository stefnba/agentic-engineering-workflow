# Notes for review-spec

Points to build into this skill when it is written, grouped by the review that showed the need.

## Too much noise

A plan review whose findings the owner judged mostly noise: `AGENTS.md` already told the agent to leave out a suggestion that fixes no failure, and it did not.

- **Each finding names its failure:** a concrete input or state, and the wrong result it leads to. A finding without one is dropped by its form, not by judgment.
- **The reviewer finds, and the main agent sorts.** The main agent asks of each finding: does something fail in real use, or would the builder hit it and fix it on the spot? It shows only the findings that pass and says how many it dropped, so the owner can ask for them.
- **The reviewer gets the goal, not only the artifact.** A reviewer that sees only the artifact reports everything it can find. One that knows what the work is for can drop what falls outside it.
- **The report states no count in prose.** The list shows its own length, so no number can disagree with it.

## Choices nobody approved

A code review in another repository passed a change whose default the owner would have questioned. By the main agent's account, the brief behind the change argued for that default from precedent: the platform and every reference used it. The code reviewers took the brief as settled, so a spec review was the cheap place to catch it.

- **The reviewer flags a spec choice that rests only on precedent.** A default copied from the platform, a reference or existing code shows what others do, not what this work needs.
- **The spec states the behaviour the owner wants as a condition.** Once it says, for example, what clearing a selection does, the code review checks it like any other requirement.

## From the design notes

Moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07. Each point there starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" is the draft named in the design notes, section "Earlier drafts".

- **Decided.** The spec gets a review and the code gets a review. They are separate skills.
- **Decided.** A review skill stops when the harness has no subagents, because UC-7 needs reviewers that never saw the author's reasoning.
- **Decided.** A review is done by several subagents, one per angle, never by one subagent that covers everything. Decided by the owner on 2026-12-21. Which angles exist is the Open point below.
- **Decided.** The cut is one angle of the spec review: its subagent checks the slices section against the slice rule in `skills/shape/notes.md`. Decided by the owner on 2026-12-21. Candidate questions, not reviewed by the owner: does every slice meet the four criteria, does each cut name a criterion a join would break, and could two slices be joined.
- **Open.** Which angles each review covers. The candidate below is a proposal of the design notes, drawn from the practices reported in `docs/research/0006-review-angles.md`. The owner has not reviewed it. The first draft kept each reviewer persona as a file in the review skill's `references/`.
  - Spec review, reviewer with the spec only: can it restate the spec, and where must a builder guess.
  - Spec review, reviewer with the spec and the repository: scope and simplicity, risks and failure modes, fit with the existing code and test coverage of each requirement.
- **Decided.** Every spec gets the same review, because a review of intent catches a wrong build before any code exists. No spec gets a lighter one: a work item has no size class, so nothing marks a spec as small. Decided by the owner on 2026-12-21; before that, a small spec got a lighter review.
- **Open.** Whether the rule below has a use. The design notes proposed it, untested, for skipping the review, and version 2 skips none. It is a candidate test for the shortcut that `skills/shape/notes.md` leaves to a later version. Every line must hold:
  - It fits one slice and one pull request.
  - It changes no public interface, data schema or stored format.
  - It touches no authentication, payment, secret or destructive operation, and a revert undoes it.
  - It adds no concurrency.
  - It rests on no unverified assumption about an external system.
  - Its intended behaviour and its check fit in two sentences. The code reviewer treats those sentences as the spec.
- **Open.** The number of review rounds, who sorts the findings, and the severity scale.
- **Open.** Human gates: a budget for how much review the owner reads.
