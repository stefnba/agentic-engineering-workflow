# Shaping review

The skills `write-spec`, `review-spec` and `publish-spec` agree with each other and match the reference repositories in structure. Their holes sit mostly in two places: what happens on a republish, and what publishing throws away. The branch `docs/session-snapshot` is not better overall, and it holds a short list of ideas worth keeping.

Sources: the review session of 2026-12-26 on `v2` at `0d4ced2`, read-only. Reviewers read the skills, the rationale files, the research reports and the snapshot branch. No skill was run, so every failure below is traced from the text.

Each finding waits for one verdict from the owner. Write it into the finding's **Verdict** slot. Delete this file in the commit that gives the last finding its verdict, after the steps under "Before deleting this file".

The owner removed auto-fix, the mode that fixed findings without asking, from `review-spec` on 2026-12-26, and the findings about it were deleted from this file. The line numbers of RS and RR below are those at `0d4ced2`, before that removal.

## How the findings were checked

- Nine reviewers, each with one angle, made the claims.
- A fresh refuter per report tried to disprove each claim against the files. Of 94 claims, 48 were confirmed, 46 partly right and none refuted outright, counted from the eight refuter reports.
- For a partly right claim, only the part that survived is below.
- Two debaters per design choice argued for and against four choices. Each pair ended on a shared small change, so no judge ran.
- **Checked by** names who opened the cited lines: `reviewer`, `refuter`, and `orchestrator` for the session's main agent.

Short names: WS, RS and PS are the `SKILL.md` of `write-spec`, `review-spec` and `publish-spec`. IM is `skills/interview-me/SKILL.md`. T is `skills/write-spec/templates/spec.md`. RW, RR, RP and RSL are the files for `write-spec`, `review-spec`, `publish-spec` and `slice-rule` in `docs/skill-rationale/`. A four-digit number is a report in `docs/research/`. LS is `docs/loop-spec.md` on the snapshot branch. HT is `docs/experiments/harness-tests.md`.

## Order of the walk-through

The groups run from the easiest decisions to the hardest.

1. Group A: corrections that involve no design choice.
2. Group B: small rule fixes that several reviewers reached independently.
3. Group C: what publishing keeps.
4. Group D: republishing and changing a spec.
5. Group E: how robust the review is.
6. Group F: what the spec holds, against the reference repositories.
7. Group G: the design choices that were debated.
8. Group H: repository rules and harness behaviour.
9. Group I: the snapshot branch.
10. Group J: points for the `implement` notes.

## Group A: corrections

**A1. The interview example breaks its own rule.**

- Evidence: IM:27 calls a data migration hard to reverse and says to mark such a point open. IM:107 files "euros only; a second currency means migrating every stored amount" under Assumed. WS:97 forbids such a point as an assumption.
- Fails: an agent copies the example and parks a costly choice as an assumption.
- Change: move the example point to Open or Decided.
- Checked by: reviewer, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. The example point is swapped for one that is cheap to reverse.

**A2. The rationale claims no reference separates constraints from technical choices.**

- Evidence: RW:25 says "No reference repository had text that separates the two". 0016:115-117 lists gsd-core with Constraints in SPEC and Implementation Decisions in CONTEXT. A refuter read the gsd-core templates and confirmed it. The gsd-core example blurs the two slots.
- Fails: a later editor takes the shared section as backed by the references.
- Change: correct the sentence. The shared section stays as the owner's choice.
- Checked by: reviewer, refuter, orchestrator (RW:25 only).
- Verdict: accepted by the owner on 2026-12-26. The sentence is corrected.

**A3. The review rationale leaves out the evidence against its choices.**

- Evidence: RR:66 says splitting "finds more and raises more false alarms". 0024:206 and 0024:209 record two studies where one reviewer did as well or better, both with limits (0024:210). RR cites neither 0024:244 nor 0024:247 on agents applying cuts. RR:28 states that a review of intent catches a wrong build, with no source, against 0024:29 and 0024:33.
- Fails: a maintainer treats these choices as better supported than they are.
- Change: cite the evidence in RR, including 0024:181 for the cap on re-checks.
- Checked by: reviewer, refuter, orchestrator (RR:66 only).
- Verdict: accepted by the owner on 2026-12-26. The four citations are added.

**A4. The slice rationale cites half of its report.**

- Evidence: RSL:8 says 0022 "supports splitting only when an item is too big". 0022:32 adds that evidence supports smaller changes, and gives no measured limit. RSL:17 calls keeping refactors apart an agent-era rule, and 0022:64 shows Google advising it too.
- Fails: nothing in the skill. A reader of the rationale gets a narrower picture than the report gives.
- Change: correct both citations.
- Checked by: reviewer, refuter.
- Verdict: accepted in part by the owner on 2026-12-26. Google's advice is added to RSL:17. RSL:8 stays: a fresh read showed it repeats 0022:12 correctly, and RSL:15 already covers 0022:32.

**A5. The review template lacks one ruling form.**

- Evidence: RS:112 defined a ruling form that `skills/review-spec/templates/review.md:8` did not list.
- Fails: little. A reader of a review file does not find the form in the template.
- Change: add the form to the template.
- Checked by: reviewer, refuter, orchestrator (RS:112 only).
- Verdict: accepted by the owner on 2026-12-26. The form was added to the template, and removed again with auto-fix the same day.

**A6. "Fresh reader" is on the glossary's Avoid list and in the skills.**

- Evidence: `docs/GLOSSARY.md:29` says "Avoid: sub-agent, fresh reader". RS:106 and RS:130 use the term, as do `docs/how-it-works.md:46` and `skills/write-architecture/SKILL.md:69`.
- Fails: a later glossary pass rewrites wording the owner chose, or users see two words for one thing.
- Change: drop the term from the Avoid list, or reword the skills. The owner picks which.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. The term is off the Avoid list, through `update-glossary`.

**A7. The architecture diagram misses calls from `review-spec`.**

- Evidence: `docs/ARCHITECTURE.md:22,29,31` show edges to `publish-spec`, `slice-rule` and the draft only. RS:124 runs `record-decision`, `update-undecided` or `update-glossary`. The prose at line 116 does mention it.
- Fails: someone changing a record skill overlooks `review-spec` as a caller.
- Change: rerun `write-architecture`.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26, to do last. See "Before deleting this file".

**A8. A hand-back sends the user to a publish that must fail.**

- Evidence: RS:183 says "what settles it, such as the skill that stopped, then `publish-spec`". `record-decision` never edits the draft, and PS:36 requires Open questions to read "None.".
- Fails: one wasted `publish-spec` run, which then redirects to `write-spec`. Nothing is lost.
- Change: name `write-spec` at RS:183. WS:76 already resumes at blocking questions.
- Checked by: two reviewers, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. The hand-back names `write-spec`.

**A10. The trigger phrases of `interview-me` trigger nothing.**

- Evidence: IM:3-4 list phrases such as "interview me". The skill is flagged user-only in both harnesses. HT:97 and HT:128 record that such a skill does not run on a description match.
- Fails: a reader of the description expects plain words to start the skill.
- Change: word the description as "when the user types the command", like the other spec skills.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. The description names the typed command.

## Group B: small rule fixes

**B1. Every spec re-asks every assumption of the area.**

- Evidence: WS:86 asks about "each working assumption in the area's `UNDECIDED.md`, and each one in the root `UNDECIDED.md` that bears on the work item". In a repository with one area, both are the same file, so the filter never applies.
- Fails: a one-line fix raises one question per assumption, and the user learns to wave them through.
- Change: apply "bears on the work item" to both files. Both debaters on the shortcut accept this.
- Checked by: five reviewers, three refuters, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. The filter covers both files.

**B2. A confirmed assumption never leaves the file.**

- Evidence: WS:86 hands only a changed assumption to `update-undecided`. `skills/update-undecided/SKILL.md:45` removes a line when it is Decided. The text does not say whether "confirm" means decided or "still fine for now".
- Fails: each later spec asks about the same assumption again.
- Change: say which of the two "confirm" means, and word the question that way.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. The question has three answers: keep, decide or change.

**B3. An interview held before `write-spec` is not a named source.**

- Evidence: WS:88 fills the draft "from the work item, its comments and the project docs". IM:33 writes no file. IM:128 passes the summary on within the conversation only. `describe-project` names the confirmed summary as its source.
- Fails: in a new session the answers are gone, and nothing warned the user.
- Change: name a confirmed summary in the conversation as a source in WS:88. Have `interview-me` say the summary exists only in this session.
- Checked by: two reviewers, two refuters, orchestrator (WS:88).
- Verdict: accepted by the owner on 2026-12-26. `write-spec` names the confirmed summary as a source, and `interview-me` says it lives only in the conversation.

**B4. "Fresh subagent" is not defined in `review-spec`.**

- Evidence: RS:73, RS:91 and RS:132 say "one fresh subagent". `skills/research/SKILL.md:19` says "Spawn each one fresh, never as a fork of this conversation." The snapshot's harness test records that Codex's `spawn_agent` defaults to full history (snapshot HT:275). That test is unreviewed and has one run per row. Runs without the wording did not fork either.
- Fails: a reviewer that inherits the author's conversation has seen the author's reasons.
- Change: use the wording of the `research` skill at the three spawns.
- Checked by: three reviewers, two refuters, orchestrator (RS:73).
- Verdict: accepted by the owner on 2026-12-26. One guardrail line covers the three spawns.

**B5. The spec worktree is cut from a local branch that may be stale.**

- Evidence: WS:74 runs `git worktree add -b <spec branch> <worktree> <base>`. None of the spec skills fetches first.
- Fails: after pull requests merge on GitHub, the spec and the fit review rest on old code.
- Change: fetch first, and compare `<base>` with its origin branch.
- Checked by: reviewer, refuter, orchestrator (WS:74).
- Verdict: accepted by the owner on 2026-12-26. `write-spec` fetches and asks when the base is behind.

**B6. Publishing carries decision records to a branch it never pushes.**

- Evidence: PS:87-113 creates or updates the work branch with `git branch`, `git cherry-pick` and `git switch`, and has no push. The report at PS:133 does not say the branch is local. LS:321 pushes it.
- Fails: a build started on another machine sees the published issue without the records it cites.
- Change: push the work branch, or report "local only, not pushed".
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. `publish-spec` pushes the work branch and reports "local only" when it cannot.

**B7. The publish report does not ask for a fresh session.**

- Evidence: PS:136 says "Next, for you to type: `implement 13`". LS:323 tells the user to start `implement` in a fresh session.
- Fails: the build starts in a long shaping session and carries reasons that were never published.
- Change: add "in a fresh session" once `implement` exists.
- Checked by: two reviewers, refuter, orchestrator (PS:136).
- Verdict: accepted by the owner on 2026-12-26. The report names a new session for the next command.

**B8. A slices review that could not run may be recorded as clean.**

- Evidence: `skills/review-spec/references/angles/slices.md:7` says "When you cannot, say so and report nothing else". RS:85 accepts a report that has a `Read:` line naming the draft.
- Fails: the angle ends as reviewed with no findings. It is unlikely, because RS:79 passes the slice rule's file.
- Change: treat "rule not loaded" as a failed reviewer at RS:85.
- Checked by: two reviewers, two refuters.
- Verdict: accepted by the owner on 2026-12-26. Such a reviewer counts as not having reviewed.

**B9. The pull request lookup has no limit.**

- Evidence: `docs/workflow/tracker.md:20` runs `gh pr list --state open --json number,headRefName`. The default limit of `gh pr list` is 30, read from its help text. The setup template has the same row.
- Fails: with more open pull requests, a work item In review reads as Claimed.
- Change: add a limit to the row and to the template.
- Checked by: reviewer, refuter, orchestrator (tracker.md:20).
- Verdict: accepted by the owner on 2026-12-26. The pull request row and both issue list rows carry `--limit 1000`, in `tracker.md` and in the template.

## Group C: what publishing keeps

**C2. Rejected findings can return after a spec is reopened.**

- Evidence: `skills/review-spec/references/validator.md:22` drops a finding that a `rejected` ruling covers. WS:78 rebuilds a reopened draft from the issue body, and the review files are gone. Four references keep rejections (0024:271-273, 0006:98).
- Fails: the user rules on the same finding again.
- Change: before removing the draft, post rejected findings with their reasons as one issue comment. The alternative is to accept the loss and say so in RP.
- Checked by: two reviewers, refuter, orchestrator (validator.md:22).
- Verdict: accepted by the owner on 2026-12-26: the loss stays, and RP says so.

**C3. The published Review section hides an outdated review.**

- Evidence: PS:50 asks the user when the spec changed after a review. PS:70 then writes "A reviewed angle gives its number of rounds", with no form for an outdated review.
- Fails: after "publish anyway", the issue shows rounds for text that reviewer never saw.
- Change: append "spec changed since" to such a line.
- Checked by: reviewer, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. Such a line ends with `spec changed since`.

**C4. Unchecked fixes are published as reviewed.**

- Evidence: RS:144 says to tell the user that the fixes are unchecked and go on. RS:142 names fixes after the second check as unchecked. RS:152 then records the current hash. PS:47-50 has no line for unchecked fixes. A failed check leaves nothing in the review file.
- Fails: `publish-spec` sees a current review and asks nothing.
- Change: record "fixes unchecked" in the review file, and add it to the question in `publish-spec`.
- Checked by: reviewer, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. The Status ends with `fixes unchecked`, and `publish-spec` asks about it and publishes it.

**C6. The agent's own choices read as the owner's.**

- Evidence: T:32 files "each choice made during shaping, technical or not" under Constraints, with no mark of who chose. RW:45 lists this as Open. Five of the seven references mark such choices (0011:23, counted by a refuter). LS:167 lists each choice the user did not state, hardest to reverse first.
- Fails: an invented constraint passes as the user's decision inside a whole-draft look.
- Change, one of:
  - list the constraints and non-goals the user did not state when showing the draft, hardest to reverse first
  - tag such lines in the spec
  - leave it Open
- Checked by: three reviewers, two refuters, orchestrator (RW:45).
- Verdict: decided on 2026-12-26, after a debate of four subagents. Such a line ends with `(not confirmed by the user)`, and `write-spec` asks about each, hardest to reverse first. Changed: WS step 4, T, RW. Four follow-up points are Open in RW: asking before the review, resuming, a line changed by a review fix, and "you choose" on a line that is hard to reverse.

## Group D: republishing and changing a spec

**D1. A changed criterion in a built slice gets no open ticket.**

- Evidence: PS:56 finds existing tickets "closed ones included", and PS:58 creates "the missing tickets". WS:113 needs no new yes when a criterion joins an existing slice. RP:31 leaves the case Open. LS:441 adds a new slice that reworks the merged one.
- Fails: publishing reports success and the new criterion is never built.
- Change: compare the new spec with the issue's body, name each changed slice whose ticket is closed, and ask the user. The snapshot's rule is the candidate answer.
- Checked by: two reviewers, two refuters, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. `write-spec` puts a criterion added to or changed in a slice whose ticket is closed into a new slice, which needs a new yes for the cut, and never reopens a closed ticket. `publish-spec` stops and names `write-spec` when such a slice differs from the published body.

**D2. A spec cannot be fixed through the skills while its pull request is open.**

- Evidence: WS:43 and PS:33 stop when the work item is In review. `docs/workflow/tracker.md:48` defines In review as "Open, has an open pull request". Closing the pull request returns the item to Claimed, and no skill says so. Q-17 (slice branch numbers) in `docs/UNDECIDED.md:19` covers slice branches only.
- Fails: code and spec diverge at the moment code review finds the spec wrong.
- Change, one of:
  - stop only on Done, and warn on In review
  - keep the stop and name the route through closing the pull request
- Checked by: three reviewers, two refuters, orchestrator.
- Verdict: accepted by the owner on 2026-12-26, wider than both options. The trigger is a published spec, not In review: `write-spec` and `publish-spec` stop only on Done, and a published spec changes only for a reason the user confirms, that it cannot be built or that building it as written is wrong, written to `change.md`. `publish-spec` posts what changed and why as a comment, fetches the work branch before the carry, and the build's stop is Decided in `skills/implement/notes.md`.

**D3. A ticket is tied to its slice by name only.**

- Evidence: PS:58 uses the slice name as title and in the body. PS:62 names tickets that match no slice. WS:113 does not reopen confirmation on a rename. The skill never states how it matches, so the duplicate is inferred. spec-kit matches by task id (0023:162).
- Fails: a reworded slice name likely creates a second ticket, and the old one keeps its build notes.
- Change: when a ticket and a slice are both unmatched, ask whether it is a rename before creating anything.
- Checked by: two reviewers, two refuters, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. `publish-spec` asks whether it is a rename before creating any ticket, and on a yes rewrites the ticket's title and body with the replace row, which now names tickets too.

**D4. A reopened spec has no committed baseline.**

- Evidence: WS:78 rebuilds the draft from the issue body and orders no commit of the unchanged text. The issue body still holds the published text until PS:68 replaces it. LS:112 keeps the approved body as a baseline.
- Fails: the user may never see a diff against what they approved.
- Change: commit the rebuilt body unchanged before the first edit.
- Checked by: reviewer, refuter, orchestrator (WS:78).
- Verdict: accepted by the owner on 2026-12-26. `write-spec` commits the rebuilt draft unchanged before any edit and shows diffs against that commit.

**D5. A renumbered record leaves the published spec citing the wrong decision.**

- Evidence: T:32 has a spec cite a decision record by id. After publishing, the spec lives in the issue body. `skills/check-record-ids/SKILL.md:63` finds citations with `git grep`, which does not see issue bodies.
- Fails: after a collision of ids, the issue cites a number that now names another decision. It needs a real collision.
- Change: have the renumber step search the bodies of open work items, or run the clash check in `publish-spec` before it writes the body.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26, the first option. The renumber step of `check-record-ids` lists open work items with their bodies, names each that cites an old ID, and tells the user to run `write-spec` and then `publish-spec` for it.

**D6. Project docs are read from the session's checkout, not the spec worktree.**

- Evidence: WS:14 starts `docs/` paths at `git rev-parse --show-toplevel`. WS:29 writes records inside the spec worktree, whose base may be the work branch. No step rereads the docs in the worktree.
- Fails: in a session run from the main checkout, records that exist only on the spec or work branch go unread.
- Change: once the draft is open, read `docs/` from the spec worktree.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. `write-spec` runs `find-area` and reads the project docs in step 3, in the spec worktree, and its `docs/` paths start at that worktree once it exists.

## Group E: how robust the review is

**E1. No reviewer sees the original request.**

- Evidence: RS:73-81 passes the draft, the worktree root and the instruction files. `skills/review-spec/references/angles/purpose.md:9` compares the Intent with what the spec builds. LS:342 and LS:360 give reviewers the issue's original text. `docs/snapshot-review.md:128` calls this already on `v2`, which is wrong.
- Fails: a request the author misread, widened or cut still matches its own Intent, so every angle passes it.
- Change: give the purpose reviewer the work item's title, body and comments, with a check for what was asked and is missing or altered. On a republish the body is the old spec, and the brief must say so.
- Checked by: three reviewers, three refuters, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. `write-spec` writes `request.md` beside the draft: the work item as the Read row returns it, and the confirmed interview summary the user picks, word for word. `review-spec` gives it to the purpose reviewer, with `change.md` on a republish; the session transcript was rejected.

**E2. An interrupted validator can lose findings.**

- Evidence: RS:39 lists where to resume a pending round: "the rulings, the check of the fixes or the record". Sorting is not in the list. The count check at RS:100 sits in the step the resume passes over.
- Fails: a partial sort is committed and the unsorted reports are deleted later. On a later review, an unwritten angle keeps its old reviewed status.
- Change: when the round or `reports/` is uncommitted, restore the review files and redo the sorting step.
- Checked by: reviewer, refuter, orchestrator (RS:39).
- Verdict: accepted by the owner on 2026-12-26. When `reports/` is committed and the round is in no commit, `review-spec` restores the review files and redoes the sorting step from the committed reports.

**E3. A validator that fails twice loses the reviewers' work.**

- Evidence: RS:98 says "when it fails again, tell the user and stop". Reports are committed only at RS:100. RS:71 deletes a leftover `reports/` folder on the next run.
- Fails: the next run discards every reviewer report.
- Change: commit `reports/` before the validator runs, and resume from it.
- Checked by: reviewer, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. `review-spec` commits `reports/` before the validator runs, and deletes a leftover `reports/` only when it is uncommitted.

**E5. A clean purpose or simplicity result reassures too much.**

- Evidence: RS:180 says "When nothing was kept, say the spec is fine as it is by these angles". 0024:29 records agents meeting 11.1% of criteria on scope, rationale and decisions. 0024:33 finds no source linking spec review to fewer later defects.
- Fails: the user takes silence on "is this the right problem" as a check.
- Change: when purpose or simplicity keeps nothing, say that models are weak there and the user's judgement decides.
- Checked by: reviewer, refuter, orchestrator (RS:180).
- Verdict: accepted by the owner on 2026-12-26. When purpose or simplicity keeps nothing, the report says models catch little on the right problem and its scope, so the user's judgement decides.

**E6. The model of the review is never compared with the model of the author.**

- Evidence: `docs/workflow/models.md:16` requires a review on a model at least as strong as the work. RS:73 spawns on the Spec review row. The rows for shaping and spec review hold the same cell, so the gap opens only when the user writes on a stronger model.
- Fails: a spec written on a stronger session model gets a weaker review, unnoticed.
- Change: compare the row with the session's model and tell the user when it is weaker or unknown.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. When the session's model differs from the Spec review row, `review-spec` names the review model and offers the user to name another for that dispatch.

## Group F: what the spec holds

Each change here is the owner's choice of content, so none has a default.

**F1. The template never asks for empty, invalid or failing cases.**

- Evidence: T:42 asks for an observable result and its check. Four references ask for edge cases (0016:87, 116, 130, 350). The clarity and risks angles catch them when the user runs those angles.
- Fails: an unreviewed spec leaves error behaviour to the builder.
- Change: one template line asking for the empty, invalid and failing case of each story, where it applies.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. The Stories comment in T asks for the result for empty, invalid and failing input as criteria of their own, where it applies.

**F2. The template has no line for behaviour that must stay.**

- Evidence: T:23 covers what the work item leaves out. LS:54 has `Must not change: <a behaviour, interface or file that stays as it is>`. BMAD, OpenAI, Kiro and Uvik have such a slot (0010:329, 0016:366). The fit angle partly covers it.
- Fails: a builder changes neighbouring behaviour that no criterion protects.
- Change: add the prompt to the Non-goals or the Constraints comment in T.
- Checked by: three reviewers, two refuters.
- Verdict: accepted by the owner on 2026-12-26. No new section: the Constraints comment in T takes a behaviour or interface that must stay, with who relies on it, and the fit angle names Constraints as where such a line belongs.

**F3. A prototype pick becomes prose.**

- Evidence: WS:90 says "the pick goes into Constraints, or into a decision record". It links no artifact. RW:47 leaves the form Open. Two references shipped screens unlike the approved ones (0021:24).
- Fails: every later check compares the build with prose.
- Change: link the kept prototype, and add a criterion that compares the built screen with it.
- Checked by: reviewer, refuter, orchestrator (WS:90).
- Verdict: deferred by the owner on 2026-12-26 to the prototype skill; the evidence is added to the Open point in RW.

**F4. Nothing asks whether the work item is several.**

- Evidence: WS:96 creates a new work item for a question that is too big. RW:34 covers what happens after a split, with no test for it. LS:590 has the test "each part is worth shipping alone or later parts rest on guesses", which needs no size class.
- Fails: later parts that rest on guesses are specified and approved before the first part ships.
- Change: one rule in `write-spec` before slicing, with the user's yes for each new work item.
- Checked by: two reviewers, two refuters, orchestrator (WS:96).
- Verdict: open.

**F5. A blocking, cheap question answered "you choose" has no clear exit.**

- Evidence: the exits at WS:94-97 lead to an assumption only for a question that does not block. IM:21 records "you choose" as assumed and never as decided.
- Fails: an assumed point from the interview that blocks has no exit, so the agent loops or passes its choice off as the user's.
- Change: add an exit: cheap, blocking and delegated becomes a constraint marked as the agent's choice. It pairs with C6.
- Checked by: reviewer, refuter, orchestrator.
- Verdict: accepted by the owner on 2026-12-26. `write-spec` has an exit for a blocking, cheap question answered "you choose": the agent's choice becomes a constraint or story line ending with `(not confirmed by the user)`.

**F6. A criterion may name a check that proves nothing about it.**

- Evidence: T:42 asks only that a criterion "names its check". RW:43 lists as Open that the area's lint command could be named for every criterion. LS:99 asks for a check specific to the criterion. The fit angle and the slice rule cover part of it.
- Fails: a check passes while the result is missing.
- Change: one template clause asking for a check that fails when this result is missing.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-26. A criterion names a check that fails when its result is missing, and the Open point in RW keeps only what record a look at the screen leaves.

**F7. Slices: no check for a needless Needs edge, and no rule for which slice goes first.**

- Evidence: `skills/review-spec/references/angles/slices.md:14` reports a missing need only. WS:103 says "build order" and no more. LS:659 puts a tracer slice first and marks that untested.
- Fails: a needless edge becomes a blocked-by link and stops slices running in parallel.
- Change: half a line in `slices.md`, and the tracer rule as an Open point in RSL.
- Checked by: reviewer, refuter.
- Verdict: open.

**F8. Work that touches two areas reads one area's docs.**

- Evidence: WS:49 reads "the area's project docs". `skills/find-area/SKILL.md:43-47` asks the user which area and returns one docs folder. The draft records no area. The fit reviewer can reach the other docs, and nothing points it there.
- Fails: the second area's decisions, glossary and assumptions go unread while writing.
- Change: run `find-area` per touched area and read each set.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-28. `write-spec` runs `find-area` once per area label of the work item and reads each area's docs folder, and asks about the assumptions that bear on the work item in each; the record skills still choose where a record is written.

**F9. A user with only an idea has no path.**

- Evidence: WS:37 says "When neither gives it, ask." The Create row is used only for split-off items. `docs/design-notes.md` gives capture to the owner or a `triage` skill not written yet.
- Fails: a user asked for a number is not told to create an issue first.
- Change: say so at WS:37, or offer to create the item.
- Checked by: reviewer, refuter, orchestrator (WS:37).
- Verdict: accepted by the owner on 2026-12-28. `write-spec` offers to create the work item with the Create row once the user gives its title, type and priority; the issue holds only the title and the user's words until `publish-spec` writes the spec.

**F10. The tracker does not show that a spec is ready to build.**

- Evidence: an item being shaped and a published one both read Claimed (`docs/workflow/tracker.md:49`). Only the issue body's Review section differs. `docs/design-notes.md:94` holds a "ready for work" marker as Open. Two references mark it, and one report counts stale labels as the cost (0023:36, 187, 131).
- Fails: nobody can list the work that is ready.
- Change: decide the Open point in the design notes.
- Checked by: reviewer, refuter, orchestrator (tracker.md:49).
- Verdict: accepted by the owner on 2026-12-28. Claimed is split into Shaping and Published, keyed on the published `## Review` section; Building is an open draft pull request that `implement` opens at the start, and In review is a pull request marked ready.

**F11. Rounds of three to five questions have no recorded reason.**

- Evidence: IM:59 asks three to five decisions in one message. The rationale of `interview-me` gives no reason. Five of the seven references ask one at a time, and users complain in both directions (0011:25, 0011:27).
- Fails: a later editor cannot tell whether this was chosen.
- Change: record the reason.
- Checked by: reviewer, refuter.
- Verdict: accepted by the owner on 2026-12-28. The rationale of `interview-me` gives fewer messages as the reason, and rejects one question per message; the skill is unchanged.

## Group G: debated design choices

**G1. One message for the draft and the cut of a one-slice item.**

- For the change: with one slice the cut reads `none, one slice` (`skills/slice-rule/SKILL.md:21`), and RSL:16 says the user confirms the number one without seeing why. A one-line fix costs two typed commands and three replies, traced by both debaters.
- Against: RW:22 says a bundled yes approves things the user did not look at, and "one slice" is itself the agent's judgement.
- Proposal of the challenger: when no blocking question is open and the rule gives one slice, show the draft with Slices filled and ask two numbered questions in that message.
- Verdict: open.

**G2. One trial of seven reviewers against fewer.**

- Agreed by both debaters: nothing shows that seven split reviewers beat fewer (0024:278). The clarity angle must stay separate, because it reads the draft only.
- Proposal: on the same specs, compare the seven angles with clarity plus two or three draws of one reviewer that holds the other angle files. Use the same validator, and count validated findings, false findings and tokens.
- Verdict: open.

**G3. Simpler state for the review.**

- Evidence: RR:79-80 already list two simplifications as Open. The challenger counted 16 instruction lines in RS that exist mainly to keep review state consistent.
- Proposal of the challenger: take RR:80 first, with plain statuses and one commit per round. PS:48-50 must change with it.
- Against: the per-angle staleness answers failures seen in dry runs (RR:39, 42, 50).
- Verdict: open.

**G4. No shortcut for trivial work stays as decided.**

- Agreed by both debaters: keep one path, and keep the shortcut Open at RW:49 until real use. B1 removes the cost that needs no decision.
- Evidence against the decision, for the record: every reference but one has a lighter path (0016:26). One benchmark found no gain on small tickets, with 20 tickets in a single vendor run (0016:208, 0016:39).
- Verdict: open.

**G5. No file paths in the spec stays, and something must replace them.**

- Agreed by both debaters: keep paths out of the spec and the tickets. WS:19 says "The build agent finds the files when the build starts", and `skills/implement/notes.md` has no step for that.
- Proposal: add an Open point to the `implement` notes. Before the first edit, `implement` locates the code at the current commit and records it where build notes go. It is J8 below.
- Verdict: open.

## Group H: repository rules and harness behaviour

**H1. Repository values are written into the skills.**

- Evidence: D-0004 (repository facts live in `docs/workflow/`) says a skill names the file, never the value. `spec/<number>` is a literal at WS:37, RS:37 and PS:26. `work/<number>-*` is one at WS:67 and PS:89, and `.work` at PS:89 and PS:92. `docs/workflow/git.md:3` invites hand edits.
- Fails: after a hand edit of the draft path, the exclude at PS:92 misses it and draft commits are carried to the work branch.
- Change: derive the three values from the lines in `git.md`.
- Checked by: reviewer, refuter, orchestrator (WS:37, WS:67).
- Verdict: open.

**H2. The skills name GitHub fields that `tracker.md` does not hold.**

- Evidence: PS:56, PS:60 and PS:64 name `subIssues`, `blockedBy` and `parent`. The Read row of `docs/workflow/tracker.md` lacks them. D-0001 (GitHub issues for work tracking) says skills reach the tracker only through that file's commands.
- Fails: nothing on GitHub today. A changed tracker means editing skills, against D-0001.
- Change: add rows for a work item's tickets and links to `tracker.md` and its template.
- Checked by: reviewer, refuter, orchestrator (PS:56, PS:60).
- Verdict: open.

**H3. `write-spec` and `review-spec` have no branch for a refused git write.**

- Evidence: HT:187 records `.git/` as not writable for a Codex session started in an app folder, and HT:188 records an approved escalation. The snapshot's test extends this to `git worktree add` and commits. PS:18 covers `publish-spec`.
- Fails: where no one can approve the escalation, `write-spec` fails at the worktree with no instruction.
- Change: add "when a git write is refused, request permission; if denied, stop and say so" to both skills.
- Checked by: reviewer, refuter.
- Verdict: open.

**H4. Running record skills "from inside the spec worktree" is untested.**

- Evidence: WS:29 and RS:124 ask for it. `git rev-parse --show-toplevel` returns the worktree's root when run there. The skills do not say how to get there or check where the files landed. RW:52 lists it as Open, "Not tested".
- Fails: if an agent runs the skill from the main checkout, the record lands on the target branch and is not carried.
- Change: one test in each harness, then add a check of `git -C <worktree> status`.
- Checked by: reviewer, refuter.
- Verdict: open.

**H5. A consuming repository never learns the three command names.**

- Evidence: the three spec skills are user-only. HT:90 records that such a skill ran in none of three plain-word requests on Claude Code. The names appear in neither `AGENTS.md` nor `skills/setup-workflow/templates/agents-block.md`. Each skill's hand-over names the next command.
- Fails: a later session cannot suggest the next command when the hand-over message is gone.
- Change: list the commands in the agents block as typed by the user.
- Checked by: reviewer, refuter.
- Verdict: open.

**H6. On Codex, prose alone holds back a publish that a prompt names.**

- Evidence: PS:9 says "The user running this skill is their approval". HT:125-126 record that a flagged skill ran three of three times on Codex when a prompt or another skill named it. RP:7 says "Only the user can start it".
- Fails: an agent told by other text to run `publish-spec` publishes without the user's command.
- Change: stop unless the user's own message asks to publish this number, and correct RP:7.
- Checked by: reviewer, refuter, orchestrator (PS:9).
- Verdict: open.

**H7. A failed ticket creation may lead to a duplicate.**

- Evidence: 0001:129-130 records that `gh` can create an issue and still exit with an error when the type fails. PS:56 finds tickets through the parent's sub-issues. Whether the parent is set by then is not known.
- Fails: unknown until tested.
- Change: one write test on a throwaway issue, then decide.
- Checked by: reviewer, refuter.
- Verdict: open.

## Group I: the snapshot branch

The branch exists only locally: `git ls-remote --heads origin` lists `main`, `v2` and `feat/reviewer-mergeable-gate`. Deleting it removes the only ref to commit `e829758`. In `docs/snapshot-review.md`, one theme carries the owner's verdict and every other verdict line reads "Proposed, not the owner's".

**I1. Errors in the ledger itself.**

| Line of `docs/snapshot-review.md` | What it says | What holds |
| --- | --- | --- |
| 44 | three files appear only in `v2`'s list | 44 files do, counted by a refuter |
| 70 | "Still to do: nothing" for the split route | the split test of F4 is missing on `v2` |
| 110 | two Open points of the slice rule | RSL:15-21 holds more |
| 128 | reviewers reading the issue text is "already on `v2`" | E1 shows it is not |
| 171 | add a proposal to RP | the proposal is not there |
| 256 | drop the claim in D-0001 "through `record-decision`" | that skill can supersede the record, not edit it in place |

- Verdict: open.

**I2. Proposed verdicts per theme.**

| Theme | Proposed verdict | Open before it can close |
| --- | --- | --- |
| Size of a work item | closed by the owner | nothing |
| Changes that are `v2`'s | leave behind | nothing |
| The loop spec and its rulings | leave behind | the ideas in I3 |
| The split route and the term Route | rework | F4 |
| Two spec forms and the how in the spec | leave behind | nothing |
| Rules for writing a spec | rework | F6, C6 |
| Ticket content | leave behind | D3 |
| Slicing rules | leave behind | F7 |
| Who reviews a spec | rework | E1 |
| Review findings and their sorting | leave behind | nothing |
| Approval message and approval record | rework | C6, C2, J7 |
| Publish order and the branch at publish | leave behind | B6 |
| A spec change after approval | rework | D1, D2, D4 |
| Questions before the draft | rework | B1 |
| Draft and pull request body paths under `.work/` | leave behind | the owner's yes to dropping the body path |
| Branch, worktree and slice approval model | rework | the answer to Q-17 |
| Branch prefixes in older notes | leave behind | nothing |
| How `implement` builds | bring over as Open notes | group J |
| Tracker commands | leave behind | B9 |
| Issue types and closing a work item | leave behind | A-3 (what an issue type means) stays in `docs/UNDECIDED.md` |
| D-0001 rewritten in place | rework | supersede D-0001, or an in-place edit the owner orders |
| Harness test: subagents asked for in prose | bring over | I4 |

- Verdict: open, one per theme.

**I3. Ideas in the loop spec that no theme captures.**

They are F2 (a "must not change" line), B7 (a fresh session for the build), B4 (a reviewer that is no copy of the conversation), and the map of failure modes at LS:454-478. The map lists each known agent failure beside the step that guards it, and names the unguarded ones at LS:478. It is useful once as a checklist, and its guards name mechanisms that exist only on the snapshot.

- Verdict: open.

**I4. The harness test section is evidence worth keeping.**

- Evidence: the snapshot adds a section "Subagents asked for in prose" to HT that `v2` lacks, 52 lines by the diff stat. It records that neither Codex sandbox let a command write `.git` without escalation, that a Claude Code background subagent had its shell refused, that `cd … && git commit` was refused where `git -C` ran, and that Codex's `spawn_agent` defaults to full history. Each row is one headless run.
- Change: insert the section into `docs/experiments/harness-tests.md` before "Testing a setup".
- Checked by: two reviewers, two refuters.
- Verdict: open.

**I5. Slice branches take the ticket's number.**

- Evidence: Q-17 is open at `docs/UNDECIDED.md:19`. The diagram at `skills/implement/notes.md:10-20` already uses ticket numbers. With the parent's number, a slice's open pull request makes the work item read In review, which stops `write-spec` and `publish-spec`.
- Change: answer Q-17 through `update-undecided`, then change the git template and `docs/workflow/git.md:13`.
- Checked by: reviewer, refuter.
- Verdict: open.

**I6. Deleting the branch.**

The last commit deletes `docs/snapshot-review.md` and its line at `AGENTS.md:36`, the only other mention in a Markdown file. Then the local branch goes.

- Verdict: open.

## Group J: points for the `implement` notes

`implement` is not written, so each point goes into `skills/implement/notes.md` as Open, for the owner to decide there. The ruling ids are the snapshot's.

| Id | Point | Source | Failure it prevents |
| --- | --- | --- | --- |
| J1 | The session makes all git writes, and a slice subagent leaves its edits uncommitted | W-37 | a Codex subagent stopping at the commit |
| J2 | Resume: read slice state from GitHub, look for an existing pull request before building, commit work in progress on a stop | W-38, W-41, W-42 | rebuilding a merged slice, or losing edits |
| J3 | A subagent returns one of a closed set of statuses, and the session re-runs the checks itself | M-4, W-39 | trusting a report alone |
| J4 | A test is shown failing before the change, per criterion | W-17 | a check that never could fail |
| J5 | `implement` closes a merged slice's ticket, so the next blocker reads closed | LS | a blocked slice that never unblocks |
| J6 | Whether CI runs on pull requests whose base is a work branch, as a line in `skills/ship/notes.md` | LS:763 | slices merged with no CI run |
| J7 | A hash of the published body, so `implement` refuses a body edited after publishing | LS:176-188, already Open at notes:46 | building from an edited spec |
| J8 | Before the first edit, locate the code at the current commit and record it with the build notes | G5 | a missed caller nobody sees before the diff |
| J9 | Where the build report ends and build notes begin | notes:43 against `skills/coding-principles/SKILL.md:8` | two homes for one text |

The guards against building a whole work item at once are already Open at `skills/implement/notes.md:38` (0023:130, 0023:144).

- Verdict: accepted by the owner on 2026-12-26. Each row is an Open point in `skills/implement/notes.md`, and J6 in `skills/ship/notes.md`. J7 joined the existing point on hand edits.

## Before deleting this file

- Rerun `write-architecture`, once the last finding has its verdict and its edits are in (A7). `docs/ARCHITECTURE.md` names commit `3af893a`, and the skills changed after it.
