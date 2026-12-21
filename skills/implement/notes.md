# Notes for implement

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

The branch model for a work item with more than one slice, as the GitHub draft drew it, with the branch names of `docs/workflow/git.md`. Where the spec lives is in `skills/shape/notes.md`, the approval flow and the Assumed ticket point that was A-2:

```text
main (or dev)
  ▲
  │  final pull request · merge commit · closes the work item's issue
  │
work/123-slug
  ▲
  ├── slice/124-slug  pull request · squash   (bottom of a stack, if stacks are used)
  │     ▲
  │     └── slice/125-slug                   (stacked on 124)
  │
  └── slice/126-slug  pull request · squash   (parallel, merges in any order)
```

- **Assumed.** The work branch has its own worktree too.
- **Assumed.** A worktree is made and removed by two `git worktree` commands written in the skill. The branch naming rule sits in `docs/workflow/git.md`.
- **Assumed.** A slice branch never nests under its work branch, as `work/123/124` would. Git cannot hold both refs.
- **Open.** Whether dependent slices use stacked pull requests (`gh stack`), with the bottom of the stack on the work branch. Its availability is not verified.
- **Assumed.** The work branch takes in the target before each new slice starts. A work item older than about two weeks is split.
- **Open.** Whether one orchestrator session per work item holds the context and hands each slice to a fresh subagent, as the GitHub draft proposed. The orchestrator would hold spec, plan and dependencies, integrate the work and record progress on GitHub. A subagent would return a pull request or a review.
- **Open.** What `implement` reads. The first draft gave it `docs/` and its bundle. The GitHub draft gave it only its slice, its spec section and its branch.
- **Assumed.** `implement` and `review-code` read the row for the area of their work item.
- **Assumed.** Code is not precedent. An agent follows a pattern only if a decision record or the reviewed walking skeleton backs it.
- **Assumed.** Every agent hand-back lists the choices it made that the spec did not cover, sorted by how hard they are to reverse. The owner marks each one accepted, assumed or rejected.
- **Assumed.** Code built on an assumption is not extended or copied without asking.
- **Open.** Verification: which fast checks every agent runs, and where non-functional requirements live.
- **Decided.** Work is built in vertical slices, never layer by layer. `skills/shape/notes.md` holds the slice rule: what every slice must be, how shaping arrives at the number, the cases it flags, and the stop when a slice does not fit during the build. Decided on 2026-12-17; the rule moved there on 2026-12-21.
- **Assumed.** Inside a slice, the agent works one behaviour at a time: one test, the least code that passes it, then the next behaviour, picked from what that cycle taught. Writing all tests first and all code after is the horizontal slicing this rules out. Taken from v1's `skills/tdd/SKILL.md` at the tag `v2-baseline`; whether test-first is required stays with the Open verification point.
- **Assumed.** When a slice must leave behaviour unchanged, its first commit adds characterization tests that pin the current behaviour, before any refactoring. Taken from v1's `bundle-rules.md` at the tag `v2-baseline`.
- **Open.** Two guards that report `docs/research/0023-tickets-and-the-spec.md` suggests for `implement`, proposed on 2026-12-21 and not reviewed by the owner. The build agent reads the whole spec and builds only the criteria its slice lists: an Elephant Goldfish Model issue reports that an agent handed the whole design doc edits work of a later step. `implement` takes a ticket and refuses a work item that has open tickets: a mattpocock issue reports agents that build the whole parent at once. As worded, this guard does not cover a work item with one slice, which has no ticket. Settles it: the owner's choice.
- **Decided.** `implement` holds the rule for when to stop the build, and `shape` holds the slice rule for the new cut. `implement` does not read the slice rule: when the trigger holds it stops and hands back to `shape` at its slicing step, where the owner confirms the new cut, as `skills/shape/notes.md` sets. The trigger rests on the glossary's definition of a slice, built in one session and reviewed on its own, so no text sits in two skills (D-0005). Decided by the owner on 2026-12-21; before that, running `shape` or reading its reference file was open. **Open.** The wording of the trigger. Proposed: stop when the slice will not finish in this session, when the change grows past what one review can cover, or when building it needs something outside the criteria its slice lists. It is a judgement until "fitting" gets a figure, which is open in `skills/shape/notes.md`.
- **Open.** How the design meets the measured cost of chained pull requests. With one pull request per slice, every work item with dependent slices is a chain. Report `docs/research/0022-vertical-slicing-and-change-size.md` finds that chain members take a median of 2.6 times longer to merge (Gerrit), that a change reviewed out of its stack can get a worse review (GitHub), and that no source compares one change with a split series. Report `docs/research/0020-shipping-work.md` finds no reference workflow that chains slice pull requests into a work branch. Possible answers already in the design: the spec is reviewed before the build, and the final pull request shows the whole diff. Settles it: the owner's choice, together with the stacking point above.
- **Open.** Whether to run a research report on test-first development for agent-built slices, apart from report `docs/research/0022-vertical-slicing-and-change-size.md`. It would serve the verification point above. Settles it: the owner asks for it or drops it.
