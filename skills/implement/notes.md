# Notes for implement

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

The branch model for a work item with more than one slice, as the GitHub draft drew it, with the branch names of `docs/workflow/git.md`. The published spec is the body of the work item's issue and `publish-spec` creates the tickets, as `skills/publish-spec/SKILL.md` sets:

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
- **Decided.** Work is built in vertical slices, never layer by layer. `skills/slice-rule/SKILL.md` holds the slice rule: what every slice must be, how to reach the number and the cases to flag. Decided on 2026-12-17.
- **Assumed.** Inside a slice, the agent works one behaviour at a time: one test, the least code that passes it, then the next behaviour, picked from what that cycle taught. Writing all tests first and all code after is the horizontal slicing this rules out. Taken from v1's `skills/tdd/SKILL.md` at the tag `v2-baseline`; whether test-first is required stays with the Open verification point.
- **Assumed.** When a slice must leave behaviour unchanged, its first commit adds characterization tests that pin the current behaviour, before any refactoring. Taken from v1's `bundle-rules.md` at the tag `v2-baseline`.
- **Open.** Two guards that report `docs/research/0023-tickets-and-the-spec.md` suggests for `implement`, proposed on 2026-12-21 and not reviewed by the owner. The build agent reads the whole spec and builds only the criteria its slice lists: an Elephant Goldfish Model issue reports that an agent handed the whole design doc edits work of a later step. `implement` takes a ticket and refuses a work item that has open tickets: a mattpocock issue reports agents that build the whole parent at once. As worded, this guard does not cover a work item with one slice, which has no ticket. Settles it: the owner's choice.
- **Decided.** When a slice turns out not to fit during the build, the agent stops and proposes a new cut, and the owner confirms it. `implement` holds the rule for when to stop. Decided by the owner on 2026-12-21.
- **Open.** Proposed on 2026-12-25, not reviewed by the owner. This changes another part of the decision that `implement` holds the stopping rule: that `implement` does not read the slice rule and hands back to `shape`, where the owner confirms the new cut. The split of `shape` into `write-spec`, `review-spec` and `publish-spec` and the move of the rule to the `slice-rule` skill change it. When the trigger holds, `implement` stops, takes the new cut by `slice-rule`, and tells the user to type the `write-spec` command, where the user confirms the cut. Only the user starts that command. Settles it: the owner's choice.
- **Open.** The wording of the trigger that stops the build. Proposed: stop when the slice will not finish in this session, when the change grows past what one review can cover, or when building it needs something outside the criteria its slice lists. It is a judgement until "fitting" gets a figure, which is open in `docs/skill-rationale/slice-rule.md`.
- **Decided.** When the build finds that the spec cannot be built, or that building it as written is wrong, it stops and shows the user the criterion, the evidence and a proposed change, and the owner decides. A change goes through `write-spec`, which records the reason the user confirmed, and `publish-spec`, which posts it as a comment on the work item. A criterion changed in a slice whose ticket is closed goes into a new slice; a closed ticket is never reopened. After the spec is published again, the build rereads the issue body, and an open slice branch takes in the work branch before the build goes on. Decided by the owner on 2026-12-26.
- **Open.** What a stop during the build does with the code already built and the open tickets, and whether the same stop applies when code review finds a slice too big. Settles it: the owner's choice.
- **Decided.** Build notes of a slice go into the comments of its ticket, and the ticket otherwise only tracks. Decided by the owner on 2026-12-21.
- **Open.** Proposed on 2026-12-25, not reviewed by the owner: `publish-spec` may already have created the work branch, with commits of project docs, so `implement` continues on a `work/<number>-*` branch that exists. Settles it: the owner's choice.
- **Open.** Proposed on 2026-12-25, not reviewed by the owner: a published spec is recognised by the `## Review` section at the end of the issue body. Settles it: the owner's choice.
- **Open.** Whether `implement` checks the issue body for hand edits made after publishing. Proposed on 2026-12-26 by the shaping review, not reviewed by the owner: `publish-spec` records a hash of the body it wrote, and `implement` refuses a body whose hash differs, so no slice is built from an edited spec. A republish through `publish-spec` records a new hash, so a changed spec published that way is not refused. Settles it: the owner's choice when this skill is written.
- **Open.** How the design meets the measured cost of chained pull requests. With one pull request per slice, every work item with dependent slices is a chain. Report `docs/research/0022-vertical-slicing-and-change-size.md` finds that chain members take a median of 2.6 times longer to merge (Gerrit), that a change reviewed out of its stack can get a worse review (GitHub), and that no source compares one change with a split series. Report `docs/research/0020-shipping-work.md` finds no reference workflow that chains slice pull requests into a work branch. Possible answers already in the design: the spec is reviewed before the build, and the final pull request shows the whole diff. Settles it: the owner's choice, together with the stacking point above.
- **Open.** Whether to run a research report on test-first development for agent-built slices, apart from report `docs/research/0022-vertical-slicing-and-change-size.md`. It would serve the verification point above. Settles it: the owner asks for it or drops it.
- **Open.** Who makes the git writes of a slice. Proposed on 2026-12-26 by the shaping review, from an unreviewed agent session, and not reviewed by the owner: the session makes them all, and a slice subagent leaves its edits uncommitted. It prevents a subagent that stops at the commit because its harness refuses a write to `.git`; whether a harness does is to be read in `docs/experiments/harness-tests.md` first. Settles it: a test in both harnesses, then the owner's choice.
- **Open.** How `implement` resumes a work item. Proposed on 2026-12-26 by the shaping review, from an unreviewed agent session, and not reviewed by the owner: it reads the state of each slice from the tracker, looks for an existing pull request before it builds a slice, and commits work in progress when it stops. It prevents rebuilding a merged slice and losing edits. Settles it: the owner's choice.
- **Open.** What a slice subagent returns. Proposed on 2026-12-26 by the shaping review, from an unreviewed agent session, and not reviewed by the owner: one of a closed set of statuses, and the session runs the checks again itself. It prevents a slice counted as done on the subagent's report alone. Settles it: the owner's choice.
- **Open.** Whether each criterion's test is shown failing before the change. Proposed on 2026-12-26 by the shaping review, from an unreviewed agent session, and not reviewed by the owner. It prevents a check that could never fail. It belongs with the verification point above. Settles it: the owner's choice.
- **Open.** Who closes the ticket of a merged slice. Proposed on 2026-12-26 by the shaping review, from an unreviewed agent session, and not reviewed by the owner: `implement` closes it, so a slice blocked by it reads as unblocked. A slice merged into the work branch closes no issue by itself, because only the final pull request lands on the target branch; that is inferred and not tested. Settles it: a test on GitHub, then the owner's choice.
- **Open.** Whether `implement` locates the code before the first edit. Proposed on 2026-12-26 by the shaping review, not reviewed by the owner: at the current commit it finds the files, their callers and anything that contradicts the spec, and records them with the build notes. `write-spec` keeps file paths out of the spec and says the build agent finds the files when the build starts, and no point here says how. It prevents a missed caller that nobody sees before the diff. Settles it: the owner's choice.
- **Open.** Where the report ends and the build notes begin. The build notes go into the ticket's comments, as decided above, and `coding-principles` puts the report into the final message and the pull request body. No rule says which text is which. Settles it: the owner's choice.
