# Notes for shape

Points to build into this skill when it is written, moved from `docs/design-notes.md` at commit `d25ae49` on 2026-12-07.

Each point starts with its state. **Decided** means the owner confirmed it. **Assumed** means the owner leans this way and has not confirmed it; ask before building on it. **Open** means it still needs a decision, and the point says what would settle it. "The first draft" and "the GitHub draft" are the drafts named in the design notes, section "Earlier drafts".

- **Assumed.** Discussion before shaping happens in the comments of the work item. Agent scratch notes stay in an ignored local file or in pull request comments, never on the target branch.
- **Assumed.** One issue carries a work item from backlog to done. Its number names the branch and the final pull request, and no new issue is created for the final spec.
- **Assumed.** A slice is the agent's work order. It names its parent, what to build, the acceptance criteria as a checklist, the likely files, how to verify, and its spec section.
- **Assumed.** When shaping shows that a work item is several work items, each extra work item gets a new issue. The original issue links to them, as "split into #140, #141", and stays open or closes.
- **Decided.** The spec gets no pull request of its own. The owner's approval is recorded on the work item's issue.
- **Assumed.** Only work that is starting gets a full spec.
- **Assumed.** Before writing the spec, `shape` checks the work in progress for overlap. It has the owner confirm or change the assumptions in the area, and turns blocking questions into decisions.
- **Open.** What spec approval means. Proposed in the GitHub draft: a comment on the work item's issue, and the slices created. A change to the plan is noted. A change to the intent pauses the work until the owner approves again.
- **Open.** Whether the interview and the shaping are two skills or one.
- **Assumed.** A greenfield repository builds a walking skeleton before any other work item: one thin end-to-end slice, reviewed by hand, because agents copy its patterns.
- **Assumed.** An undecided area gets a throwaway spike on a branch. Only the resulting decision record merges.
- **Open.** Routing by size: whether a trivial fix needs a work item at all, and a path for bugs and hotfixes. The first draft had three tiers: trivial fix, small work item, and large work item.
- **Open.** Greenfield specifics: reversible versus irreversible decisions, spikes, and when a repository leaves greenfield mode.
- **Open.** Parallel work: cutting slices so parallel agents do not collide.
