# Why publish-spec is built this way

For maintainers. `skills/publish-spec/SKILL.md` wins where the two differ.

## Reasons

- **Publish a spec: running it is the approval.** Only the user can start it, so no second yes is asked. This reverses the decision, made by 2026-12-16, that the user approves in the session and the agent posts an approval comment, which named no version of the text. Source: owner, 2026-12-25.
- **Publish a spec: a skill of its own.** In one skill, the agent wrote to the tracker once it judged that the user had approved. Source: owner, 2026-12-25; `docs/experiments/harness-tests.md` for what hiding a skill enforces.
- **Ask about missing reviews: a missing review asks, and does not stop.** The user may skip review angles. A skipped angle joins the same question, because the owner was told that publishing warns about skips, and agreed. This reverses the decision of 2026-12-21 that every spec gets the same review. Source: owner, 2026-12-25.
- **Write the title and body: the Review section is added here.** The issue records which angles looked at the spec, without findings. A draft that held the section could claim a publish that never happened. Source: owner, 2026-12-25.
- **Write the title and body: an angle's line says when its review does not cover the published text.** After "publish anyway", the issue showed rounds for text no reviewer saw, and fixes no reviewer read counted as reviewed. The line stays free of findings. Source: owner, 2026-12-26.
- **Remove the draft: the rulings go with it.** A finding the user rejected can come back when a published spec is reopened and reviewed again, and the user then rules on it a second time. Accepted: keeping the rulings would need a store outside the draft and a read in `review-spec`, for a case not seen yet. Source: owner, 2026-12-26.
- **Create the tickets: one ticket per slice, holding only its name, parent, links and a pointer.** Copied spec facts drift or lose detail, reported in five of the seven repositories read. Source: report `docs/research/0023-tickets-and-the-spec.md`; owner, 2026-12-21.
- **Process: tickets first, title and body last.** The Review section then appears only when the writes before it succeeded, and a rerun creates only what is missing. It replaces the order proposed by the review of 2026-12-16, which wrote the body first and was never decided. Source: Assumed.
- **Carry the other commits to the work branch: by cherry-pick.** Records written with the spec then land with the work, or vanish with a dropped item. The spec branch itself is never merged. Rejected: committing them to the target, where a record would outlive work that was dropped (UC-5); and turning the spec branch into the work branch, which leaves the worktree without the draft when a session is interrupted. Source: owner, 2026-12-25; the rejected options come from a debate between agents that day.
- **Carry the other commits to the work branch: a new work branch starts where the spec branch began.** Cut from the current target, the first carry stopped on a conflict when the target had changed the same line. The conflict now waits until the work branch takes in the target. Source: test, 2026-12-25; the choice is Assumed.
- **Check the draft: a closed or in-review item stops, and a missing number is asked.** Running the skill approves the spec, so a guessed draft or a finished item must not be published. Source: dry run, 2026-12-25.
- **Carry the other commits to the work branch: only when there is something to carry.** Every publish created an empty work branch. A commit solved by hand has a changed patch, so only the user's word takes it off the list. The list compares with the work branch when one exists, so a reopened spec lists no commit that branch already holds. Its paths start at the repository root: from a subfolder, `.` missed a record, and the next step deleted the branch that held it. Source: dry runs, 2026-12-25.
- **Carry the other commits to the work branch: the work branch is pushed.** The published issue cites records by id, and on a local branch a build on another machine found the spec without them. A failed push does not stop the skill, because the spec is published by then; the report says "local only". Cost: a dropped work item leaves its branch on the remote. Source: owner, 2026-12-26.
- **Carry the other commits to the work branch: switched back after a success too.** A session that ends before the draft is removed needs the draft on the checked-out branch. Source: Assumed.
- **Report: the next command is for a new session.** The published issue is the build's input. A build in the shaping session also has that session's reasons, rejected options and side remarks, which no later reader of the spec can see. Not tested. Source: owner, 2026-12-26.
- **Create the tickets: only the missing blocked-by links are set.** A rerun set a link that existed, the test's `gh` refused it, and the body was never written. How GitHub answers was not tested. A link the new cut dropped kept its ticket blocked, so it is named to the user. Source: dry run, 2026-12-25.
- **Check the draft: plain `git status`.** In a repository that ignores `.work/`, a review file that was never committed goes unreported. Publishing reads it from disk all the same. Source: Assumed.
- **Create the tickets: one slice still names old tickets.** A cut reduced to one slice left the earlier tickets open and unmentioned. Source: dry run, 2026-12-25.

## Not settled

**Assumed** means the agent chose it and the owner has not confirmed it. A point the owner leans towards says so.

- **Assumed; the owner leans this way.** At publish, each slice of a work item with more than one slice gets a ticket, a child of its issue, in build order, with blocked-by links. Closing a parent leaves its tickets open, and an issue body holds at most 262,144 bytes, per report `docs/research/0001-github-native-issue-tracking.md`.
- **Assumed, each as the skill states it:** the order of the steps; an existing ticket that matches no slice, or a blocked-by link that Needs no longer names, is named to the user and left as it is.
- **Assumed.** A ticket takes no label of its work item. A copied label goes stale like any copied fact, and no skill reads a ticket's labels. Filtering the tracker by area therefore lists no tickets.
- **Assumed.** With no `reviews/` folder, the Review section holds the one line "Not reviewed", because this skill keeps no list of angles. A spec published again after a change therefore loses the earlier review record.
- **Assumed.** No check finds hand edits of the issue body, so publishing again overwrites them. Settles it: the `implement` skill, which reads the body.
- **Open.** How a spec change during a build is handled: whether the build pauses until the user publishes again, and what a merged slice's ticket then becomes. Settles it: the owner's choice.
