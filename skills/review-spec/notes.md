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
