# Notes for shape

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. **Follow-up** means work to do later that needs no decision. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

- **Assumed.** Discussion before shaping happens in the comments of the work item. Agent scratch notes stay in an ignored local file or in pull request comments, never on the target branch.
- **Assumed.** One issue carries a work item from backlog to done. Its number names the branch and the final pull request, and no new issue is created for the final spec.
- **Assumed.** A slice is the agent's work order. It names its parent, what to build, the acceptance criteria as a checklist, the likely files, how to verify, and its spec section.
- **Assumed.** When shaping shows that a work item is several work items, each extra work item gets a new issue. The original issue links to them, as "split into #140, #141", and stays open or closes.
- **Decided.** The spec gets no pull request of its own. The owner's approval is recorded on the work item's issue.
- **Decided.** The document that shaping writes is called the spec. "Plan" names a feature of both harnesses, and "design" promises the how; report `docs/research/0016-shaping-document.md` holds the evidence. Was Q-1, decided on 2026-12-16.
- **Decided.** No plan file. The spec holds what and why, and each slice sub-issue holds the how: the likely files and how to verify.
- **Decided.** The spec holds these sections: intent, non-goals, constraints, decided technical choices, stories, and slices. Each story carries its acceptance criteria beneath it; work without user-facing behavior writes requirements in place of stories. Constraints and decided choices hold what spans slices, since no plan file does. Was A-1, decided on 2026-12-16.
- **Decided.** No open question remains in the spec at approval. Before approval, each one leaves it:
  - an answered question becomes a decided technical choice, or a decision record when it meets the bar the `record-decision` skill sets;
  - a question that does not block becomes a working assumption in `UNDECIDED.md`, or a non-goal;
  - a question too big for this work item becomes a work item of its own.
- **Decided.** Every work item gets a spec, small ones included. Was Q-6, decided on 2026-12-16.
- **Open.** What a small spec holds compared with a large one. Options: the same sections as a large spec, with one slice or none; or fewer sections, such as intent, non-goals and acceptance criteria that each name their check. Settles it: the owner's choice; report `docs/research/0016-shaping-document.md` holds the evidence in its sections "What each small path holds at the current releases" and "What a small task's description must hold: outside sources". The 2026-12-17 debate proposed that a small spec carries the work order fields of line 9, the likely files and how to verify, so both sizes share one template.
- **Decided.** Every spec follows one path, whatever its size: drafted in a local file, reviewed as a diff, then moved to the body of the work item's issue at approval.
- **Decided.** An agent reviews every spec, and the owner then approves it before implementation. A small spec gets a lighter review; what that covers is open in `skills/review-spec/notes.md`.
- **Decided.** Small work keeps its pull request, as D-0002 sets: checks, code review and the owner's merge approval happen there.
- **Decided.** One spec serves frontend and backend work alike. Each acceptance criterion names its check: a test, a command, or a look at the screen by the agent or the owner. Each area's checks stay in `docs/workflow/areas.md`.
- **Decided.** A work item is small by default and becomes large as soon as shaping finds that it needs more than one slice. Size follows the slices, never the file type: a change to Markdown alone can be large, such as a rewrite of a skill. The size can change until approval: the agent proposes each step up or down when it sees the need, and the owner confirms it. Shaping also routes work by its uncertainty. Revised on 2026-12-17; before that, size had no test.
- **Decided.** Shaping cuts slices by the vertical slicing rules of v1, from `skills/workflow-references/references/bundle-rules.md` at the tag `v2-baseline`. Decided on 2026-12-17.
  - A slice is thin and vertical: it can be shown, tested by its behaviour, reviewed on its own and, where practical, reverted on its own. It may cross layers; few files is not the goal.
  - A slice fits one session and one reviewable pull request. Work that does not fit needs more than one slice.
  - A horizontal foundation slice comes only when no vertical slice can be built safely first. It names the slice it enables and carries its own check.
  - A refactor or migration goes expand, migrate, contract, and every state in between stays supported.
  - When the cut gives pull requests that mean nothing on their own, shaping merges those slices. When one slice is left, the work item is small and needs no slices.
- **Open.** Whether "one reviewable pull request" gets a figure. Report `docs/research/0022-vertical-slicing-and-change-size.md` finds no measured limit for human or agent review: Google's 100 lines is a judgement and SmartBear's 200–400 lines a vendor figure. Settles it: the owner picks a guide figure, labelled as judgement, or none.
- **Open.** When the owner confirms the route. Proposed by the debate: the agent proposes it after the interview and again once the slices are cut, and the owner confirms it at approval as a question of its own, against the "Bundled approval" failure mode in `docs/agent-failure-modes.md`. Settles it: the owner's choice, together with the order of the approval steps that `review.md` questions.
- **Assumed.** Only work that is starting gets a full spec.
- **Decided.** Before writing the spec, `shape` checks the work in progress for overlap. It has the owner confirm or change the assumptions in the area, and has the owner settle each blocking question. Most answers go into the spec as decided technical choices; a choice gets a decision record only when it meets the bar the `record-decision` skill sets.
- **Decided.** The spec approval flow, for both sizes:
  - When shaping starts, the agent assigns the issue, so the tracker reads it as Claimed. The issue body keeps the backlog text, and no claim comment is posted: the issue timeline records the assignment.
  - The agent drafts the spec in a local file, and the owner reviews each revision as the harness shows the edit.
  - `review-spec` reviews the local file, and the main agent shows the owner the findings that pass its filter.
  - The owner approves in the session. In one step the agent then replaces the issue body with the spec, creates the slice sub-issues of a large work item, posts a comment that records the approval and its date, and deletes the local file.
- **Open.** How a spec changes after approval. Proposed: a change to the how edits the issue body and adds a comment; a change to the intent pauses the build until the owner approves again.
- **Open.** Where the local draft lives so that each revision shows as a git diff. Options: an ignored `.work/specs/<issue>-<slug>.md`, with each reviewed revision kept beside it and compared by `git diff --no-index`; a tracked file in the main checkout that is never committed, staged once reviewed; or a tracked file on the work branch, in a worktree made when shaping starts.
- **Open.** Whether two parallel sessions of one owner need a claim comment to tell them apart, since both assign as the same account. Belongs with the parallel-work point.
- **Decided.** The interview and the shaping are two skills that feed each other: an `interview-me` round can lead into `shape`, and `shape` runs `interview-me` again when something is still unclear.
- **Assumed.** A greenfield repository builds a walking skeleton before any other work item: one thin end-to-end slice, reviewed by hand, because agents copy its patterns.
- **Decided.** Prototyping is a skill of its own, run before the spec when a question needs building to answer, for backend logic as well as for UI. What the owner picks reaches the spec or a decision record.
- **Open.** How the prototype skill links to the spec: who starts it, where its code lives, and in what form the pick enters the spec. Report `docs/research/0021-prototype-skills.md` holds the evidence.
- **Open.** Routing by size: whether a trivial fix needs a work item at all, and a path for bugs and hotfixes. The first draft had three tiers: trivial fix, small work item, and large work item.
- **Decided.** A greenfield repository gets its own handling in shaping.
- **Open.** What form the greenfield handling takes: a mode, a step of its own such as the walking skeleton, or a variant of the spec. Also open: reversible versus irreversible decisions, and when a repository leaves greenfield mode.
- **Open.** Parallel work: cutting slices so parallel agents do not collide.
- **Assumed.** At approval, each slice of a large work item becomes a sub-issue of the work item's issue. The sub-issues follow the build order in the parent's list, with blocked-by links where a slice needs another first. Each sub-issue copies its slice's acceptance criteria word for word and points to the spec for the rest. The local draft and the move of the spec to the issue body are decided above, for both sizes. Why: the spec gets git diffs while it changes most, and one place everyone sees once approved (D-0001); an issue keeps every edit as a full snapshot, not a git diff. Cost to change: the shaping skill only, which does not exist yet. Closing a parent leaves its sub-issues open, and an issue body holds at most 262,144 bytes, per report `docs/research/0001-github-native-issue-tracking.md`. Was A-2 in `docs/UNDECIDED.md`, moved here on 2026-12-16; before that Q-4.
- **Follow-up.** Put the definition of a vertical slice into the Slice entry of `docs/GLOSSARY.md` through `update-glossary`. It now sits in these notes and in `skills/implement/notes.md`, and two copies can drift.
- **Follow-up.** A research report on test-first development for agent-built slices, apart from report `docs/research/0022-vertical-slicing-and-change-size.md`. It would serve the Open verification point in `skills/implement/notes.md`. Run it only if the owner asks.
