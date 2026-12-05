# Notes for review-code

Points to build into this skill when it is written. They come from a plan review whose findings the owner judged mostly noise: `AGENTS.md` already told the agent to leave out a suggestion that fixes no failure, and it did not.

- **Each finding names its failure:** a concrete input or state, and the wrong result it leads to. A finding without one is dropped by its form, not by judgment.
- **The reviewer finds, and the main agent sorts.** The main agent asks of each finding: does something fail in real use, or would the builder hit it and fix it on the spot? It shows only the findings that pass and says how many it dropped, so the owner can ask for them.
- **The reviewer gets the goal, not only the artifact.** A reviewer that sees only the artifact reports everything it can find. One that knows what the work is for can drop what falls outside it.
- **The report states no count in prose.** The list shows its own length, so no number can disagree with it.
