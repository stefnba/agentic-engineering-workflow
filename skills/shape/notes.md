# Notes for shape

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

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
- **Decided.** Every spec follows one path, whatever its size: drafted in a local file, reviewed as a diff, then moved to the body of the work item's issue at approval.
- **Decided.** An agent reviews every spec, and the owner then approves it before implementation. A small spec gets a lighter review; what that covers is open in `skills/review-spec/notes.md`.
- **Decided.** Small work keeps its pull request, as D-0002 sets: checks, code review and the owner's merge approval happen there.
- **Decided.** One spec serves frontend and backend work alike. Each acceptance criterion names its check: a test, a command, or a look at the screen by the agent or the owner. Each area's checks stay in `docs/workflow/areas.md`.
- **Decided.** Shaping routes work by its size and uncertainty, never by file type. A change to Markdown alone can be large work, such as a rewrite of a skill.
- **Assumed.** Only work that is starting gets a full spec.
- **Decided.** Before writing the spec, `shape` checks the work in progress for overlap. It has the owner confirm or change the assumptions in the area, and has the owner settle each blocking question. Most answers go into the spec as decided technical choices; a choice gets a decision record only when it meets the bar the `record-decision` skill sets.
- **Open.** What spec approval means. Proposed in the GitHub draft: a comment on the work item's issue, and the slices created. A change to the plan is noted. A change to the intent pauses the work until the owner approves again.
- **Decided.** The interview and the shaping are two skills that feed each other: an `interview-me` round can lead into `shape`, and `shape` runs `interview-me` again when something is still unclear.
- **Assumed.** A greenfield repository builds a walking skeleton before any other work item: one thin end-to-end slice, reviewed by hand, because agents copy its patterns.
- **Decided.** Prototyping is a skill of its own, run before the spec when a question needs building to answer, for backend logic as well as for UI. What the owner picks reaches the spec or a decision record.
- **Open.** How the prototype skill links to the spec: who starts it, where its code lives, and in what form the pick enters the spec. Report `docs/research/0021-prototype-skills.md` holds the evidence.
- **Open.** Routing by size: whether a trivial fix needs a work item at all, and a path for bugs and hotfixes. The first draft had three tiers: trivial fix, small work item, and large work item.
- **Decided.** A greenfield repository gets its own handling in shaping.
- **Open.** What form the greenfield handling takes: a mode, a step of its own such as the walking skeleton, or a variant of the spec. Also open: reversible versus irreversible decisions, and when a repository leaves greenfield mode.
- **Open.** Parallel work: cutting slices so parallel agents do not collide.
