# Snapshot review

The branch `docs/session-snapshot` holds the uncommitted changes of one long session as commit `e829758`, on top of `9f77f7c`. The owner did not review them, so nothing on that branch is settled. This file records, theme by theme, what `v2` decided since and how the snapshot differs, so each theme can be brought onto `v2` or left behind.

Sources: `git diff 9f77f7c docs/session-snapshot`, and the decisions of the review session of 2026-12-21.

On 2026-12-25 the `shape` skill was split into `write-spec`, `review-spec` and `publish-spec`, with the slice rule in `slice-rule`, and `skills/shape/` and `skills/review-spec/notes.md` went. Each **Decided on `v2`** slot states what holds since then. A diff or command below that names a removed file reads it on the snapshot's side.

Delete this file in the commit that gives the last theme its verdict, and delete the branch then.

## How to reconcile a theme

1. Read the files on `v2` first, then the snapshot's diff for the theme: `git diff 9f77f7c docs/session-snapshot -- <file>`.
2. Judge the change on its merits before reading the reasons the session gave for it.
3. Ask the owner for one verdict per theme: bring it over, leave it behind, or rework it.
4. Bring an accepted change onto `v2` through the skill that writes the file, when the file is settled.

## Themes

Each theme has the same slots. A theme not listed here has not been compared yet; `git diff --stat 9f77f7c docs/session-snapshot` lists every file the snapshot changes.

### Size of a work item

- **Decided on `v2`:** a work item has no size class. It has one or more slices, by the rule in `skills/slice-rule/SKILL.md`, and version 2 has no shortcut for trivial changes. Decided on 2026-12-21.
- **The snapshot says:** the opposite. It keeps "small" and "large" and builds on them. Its `docs/GLOSSARY.md` defines a work item as "small by default and large once **Shaping** finds it needs more than one slice".
- **Evidence:** lines that hold "small" or "large", counted with `git show <ref>:<file> | grep -ciE '\b(small|large)\b'`:

  | File | `v2` at `9f77f7c` | Snapshot |
  | --- | --- | --- |
  | `docs/loop-spec.md` | file absent | 56 |
  | `docs/GLOSSARY.md` | 4 | 6 |
  | `docs/decisions/0002-work-branches-for-large-work-items.md` | 5 | 7 |
  | `docs/workflow/tracker.md` | 4 | 5 |
  | `skills/shape/notes.md` | 9 | 12 |
  | `skills/implement/notes.md` | 2 | 4 |

- **Verdict:** a wrong turn, by the owner on 2026-12-21. Leave behind every snapshot change that rests on the size class.
- **Still to do:** nothing for this theme. The hunk-by-hunk read of 2026-12-21 placed every hunk of these files in a theme below, and each theme names the hunks that rest on the size class.

### Changes that are `v2`'s, not the snapshot's

- **Decided on `v2`:** the commits `9f77f7c..v2`, listed by `git log --oneline 9f77f7c..v2`.
- **The snapshot says:** nothing. It branched at `9f77f7c` before these commits, so `git diff v2 docs/session-snapshot` shows them in reverse, as if the snapshot undid them.
- **Evidence:** `git diff --stat 9f77f7c docs/session-snapshot` lists the files the snapshot changes. `git diff --stat 9f77f7c v2` lists the files `v2` changed since. Three files appear only in the second list: `docs/research/0023-tickets-and-the-spec.md`, `docs/snapshot-review.md` and `skills/review-code/notes.md`. The `v2` hunks in `AGENTS.md`, `docs/GLOSSARY.md`, `docs/PROJECT.md`, D-0002, `docs/workflow/tracker.md` and its template, `docs/workflow/git.md` and its template, `docs/design-notes.md`, `docs/UNDECIDED.md`, and the notes of `implement`, `review-spec`, `shape` and `ship` show the same way. The themes below cite `git diff 9f77f7c docs/session-snapshot`, which holds the snapshot's own changes only.
- **Verdict:** Proposed, not the owner's: leave behind: already on `v2`. Taking the snapshot's side of these hunks would revert the owner's decisions of 2026-12-21.
- **Still to do:** nothing.

### The loop spec and its rulings on the owner's behalf

- **Decided on `v2`:** for a skill not written yet, its `notes.md` records what the owner decided, and an agent builds only on a **Decided** entry. For a written skill, the skill wins over its file in `docs/skill-rationale/` (`AGENTS.md`, section "Docs").
- **The snapshot says:** `docs/loop-spec.md` designs `shape`, `review-spec` and `implement` in one file and "wins where the two differ". It took rulings M-1 to M-7, C-1 to C-14 and W-1 to W-42 without the owner's confirmation. It relabels owner-decided entries in three notes files as "Decided, changed by the spec", turns Open points into Assumed in all four, and adds a ruling id to most entries. Two of its lines in `skills/shape/notes.md` sit in no other theme: write `shape` first without greenfield handling (C-10), and an Assumed entry that lists the fixes of `skills/shape/review.md` not taken up yet (W-32). `AGENTS.md` gains a line that points to the file, and `skills/shape/review.md` a sentence saying the loop spec took up its fixes.
- **Evidence:**
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '1,10p'` for the two states and the rulings; `sed -n '571,700p'` for the rulings themselves.
  - `git diff 9f77f7c docs/session-snapshot -- AGENTS.md skills/shape/review.md`.
  - The first hunk of each of `skills/shape/notes.md`, `skills/review-spec/notes.md`, `skills/implement/notes.md` and `skills/ship/notes.md` in `git diff 9f77f7c docs/session-snapshot -- <file>`: the "wins where the two differ" sentence and the new legend.
  - Lines that hold "small" or "large" in the file: 56, counted in the theme "Size of a work item".
- **Verdict:** Proposed, not the owner's: leave behind. The file is rulings presented as a design, it rests on the size class, and it changes entries the owner decided on 2026-12-21, such as the slice rule's "fitting" (C-5) and "every spec gets the same review" (C-3, W-11), which the owner has since reversed. The ideas in it that stand on their own are judged one by one in the themes below, so leaving the file behind loses none of them.
- **Still to do:** nothing beyond the themes below.

### The split route and the term Route

- **Decided on `v2`:** no size class, so no route between small and large (`docs/skill-rationale/review-spec.md`, the reason on skipped angles). A work item too big for one becomes a new work item, which `skills/write-spec/SKILL.md` creates and names in a non-goal line.
- **The snapshot says:** shaping picks one of three routes, small, large or split. Split applies when each part is worth shipping alone or later parts rest on guesses; the original issue keeps the first part. `docs/GLOSSARY.md` adds the term Route and folds split into the Work item entry. D-0002 holds the route, and the approval message and approval comment carry a route line.
- **Evidence:**
  - `git diff 9f77f7c docs/session-snapshot -- docs/GLOSSARY.md`: the added Route entry and the Work item entry.
  - `git diff 9f77f7c docs/session-snapshot -- docs/decisions/0002-work-branches-for-large-work-items.md`: the first paragraph of the Decision.
  - `git diff 9f77f7c docs/session-snapshot -- skills/shape/notes.md`: the entry "A third route, split".
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '590,595p'` (M-2) and `sed -n '285,337p'` (step 5, Route).
- **Verdict:** Proposed, not the owner's: leave behind. Route names one of small, large and split, so it rests on the size class, which `v2` does not have. The test for a split, parts worth shipping alone, is not lost: the Assumed point on extra work items in `docs/skill-rationale/write-spec.md` still covers the case, and the owner can add the test there.
- **Still to do:** nothing.

### Two spec forms and the how in the spec

- **Decided on `v2`:** every spec has the same sections, with no second template and no file path or how (`skills/write-spec/templates/spec.md`, and `docs/skill-rationale/write-spec.md` for why).
- **The snapshot says:** one template has a small and a large form (M-1, C-1). The small form holds "Where to look and how to verify", with likely files, because a small work item has no sub-issue to hold them. Its Spec entry in `docs/GLOSSARY.md` says the spec holds "for a small work item where to look and how to verify". Working assumption A-3 in `docs/UNDECIDED.md` records the two forms.
- **Evidence:**
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '40,106p'` for both forms.
  - `git diff 9f77f7c docs/session-snapshot -- docs/GLOSSARY.md`: the Spec entry.
  - `git diff 9f77f7c docs/session-snapshot -- docs/UNDECIDED.md`: A-3.
- **Verdict:** Proposed, not the owner's: leave behind. Two forms contradict "Every work item gets the same spec", and likely files in the spec contradict "No plan file". Both rest on the size class.
- **Still to do:** nothing.

### Rules for writing a spec

- **Decided on `v2`:** each acceptance criterion names its check: a test, a command or a look. Each slice lists the ids of the criteria it delivers. Open questions reads "None." in a published spec, and `skills/write-spec/SKILL.md` holds the exits a question leaves by. `skills/review-spec/SKILL.md` states an accepted fix as a criterion or constraint.
- **The snapshot says:**
  - Each criterion names a check specific to it; an area check alone fails (C-4).
  - A decided technical choice states its basis and one alternative (W-33).
  - Ids, not headings, anchor references, since a renamed heading breaks deep links (W-1).
  - The spec stays under 262,144 bytes, the issue body limit.
  - A cheap, local question may leave into a spec section called Assumptions, and a non-goal or new work item the agent proposes needs the user's yes, one question each (C-2).
  - A structural check before review tests these rules.
- **Evidence:** `git show docs/session-snapshot:docs/loop-spec.md | sed -n '97,105p'` for the rules, `sed -n '285,337p'` for the structural check (step 8) and the exits (step 4). Report `docs/research/0016-shaping-document.md` holds the deep-link finding the snapshot cites for ids.
- **Verdict:** Proposed, not the owner's: rework. None of these rests on the size class, and `v2` lacks all but the ids. Without them an agent may name `uvx rumdl check .` as the check of every criterion, and a decided choice may carry no alternative. The Assumptions section changes the Decided exits, so it needs the owner's choice before it goes anywhere.
- **Still to do:** put the byte limit and the structural check to the owner one by one; an accepted one goes into `skills/write-spec/SKILL.md`, its reason into `docs/skill-rationale/write-spec.md`. That file holds the specific check as Open and the assumption that concerns one work item as Assumed, and the owner dropped "basis and alternative" on 2026-12-21. Bring nothing as Assumed.

### Ticket content

- **Decided on `v2`:** a ticket holds the slice's name, its parent, blocked-by links and one line pointing at its slice in the spec, and copies nothing else, no label either (`skills/publish-spec/SKILL.md`, "Create the tickets"). `docs/GLOSSARY.md` names the slice's tracker entry a Ticket and lists "sub-issue" under Avoid.
- **The snapshot says:** a slice sub-issue holds Parent, Stories, Builds, Assumes it exists, Likely files, Verify and Foundation slice, under the title `<work item title>: <slice name>`. It names story ids and copies no criterion (W-1). The Slice entry of `docs/GLOSSARY.md` calls the tracker entry a sub-issue.
- **Evidence:**
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '190,205p'` for the template.
  - `git diff 9f77f7c docs/session-snapshot -- docs/GLOSSARY.md`: the Slice entry.
  - `git diff 9f77f7c docs/session-snapshot -- skills/shape/notes.md`: the W-1 pointers on the work-order entry and the sub-issue entry.
- **Verdict:** Proposed, not the owner's: leave behind. Copying no criterion is already on `v2` and went further there. The other fields contradict the ticket `publish-spec` writes and the rule that a spec holds no how, and "sub-issue" is on the Avoid list.
- **Still to do:** nothing.

### Slicing rules

- **Decided on `v2`:** the slice rule, "as few slices as possible and as many as necessary", with the criteria vertical, working, fitting and revertable (`skills/slice-rule/SKILL.md`). "Fitting" means one build session and one review, and each cut names its reason. Open in `docs/skill-rationale/slice-rule.md`: a figure for "fitting", and whether a refactor may join a behaviour change.
- **The snapshot says:** it keeps the v1 slicing rules decided on 2026-12-17 and changes them. It drops "fits one session" (C-5), and drops the rules "one acceptance criterion per slice" and "merge a slice whose done-when cannot be stated as checks" (C-13). Its additions: cut only for a reason you can name (W-4), and no size figure (W-2). W-5 adds a tracer slice first, no refactor with a behaviour change, and no parallel slices writing the same files.
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- skills/shape/notes.md`: the entries on the v1 rules, on changes to them, on one session and on a figure. `git show docs/session-snapshot:docs/loop-spec.md | sed -n '632,650p'` for C-5 and C-13.
- **Verdict:** Proposed, not the owner's: leave behind. Dropping "one session" contradicts the criterion "fitting", the C-13 rules belong to the v1 rule set that the slice rule replaced, and the named reason per cut is already on `v2`. The figure and the refactor rule are Open on `v2` with the same evidence. Three rules of W-5 are lost: "tracer slice first", "a slice that ships something undoable proves its reversal" and "real blocking edges only". None was tested on code.
- **Still to do:** nothing.

### Who reviews a spec

- **Decided on `v2`:** one fresh subagent per angle, and every run asks which angles to review, with all as the default. Only the user leaves one out, and the user may publish without a review after one question. The cut is one angle. `review-spec` stops when the harness has no subagents (`skills/review-spec/SKILL.md`, `skills/publish-spec/SKILL.md`). This reverses the decision of 2026-12-21 that every spec gets the same review (`docs/skill-rationale/review-spec.md`). UC-7 in `docs/PROJECT.md`: reviewers "never saw the author's reasoning".
- **The snapshot says:**
  - Reviewer A, a builder check, runs on every spec (W-11).
  - Reviewer B, a scope check, runs only when one of five trigger lines fails.
  - Each reviewer reads the issue's original text and the repository (M-3). UC-7 is reworded to say so, and A-4 records it.
  - When no review can run, the user may approve without it, and the approval comment records that (C-3).
- **Evidence:**
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '338,374p'`.
  - `git diff 9f77f7c docs/session-snapshot -- docs/PROJECT.md docs/UNDECIDED.md`: UC-7 and A-4.
  - `git diff 9f77f7c docs/session-snapshot -- skills/review-spec/notes.md`: the C-3 and W-11 pointers.
- **Verdict:** Proposed, not the owner's: leave behind. A reviewer that runs only on a trigger lets the agent decide on a lighter review, and on `v2` only the user skips an angle. UC-7 reached the same point on `v2` independently, as "never saw the author's reasoning", which allows the issue text and the repository; that part is already on `v2`.
- **Still to do:** nothing. The builder check is the clarity angle and the scope check the purpose and simplicity angles, all with checks still Assumed in `docs/skill-rationale/review-spec.md`.

### Review findings and their sorting

- **Decided on `v2`:** each kept finding names a concrete state and a wrong result; a fresh validator drops the others, with a reason in the review file; the user rules on each kept one. The filter by the validator, the record of dropped findings, the two levels, blocker and concern, the ruling before each fix with auto-fix as the exception, and the check of the fixes are the owner's; the form of a finding is not confirmed (`skills/review-spec/SKILL.md`, from "Sort and write" to "Check the fixes"). The user picks the angles of each round. Open: how much review the user reads (`docs/skill-rationale/review-spec.md`).
- **The snapshot says:**
  - Each finding is typed Guess, Choice or Defect, labels its scenario as predicted, and cites a file line (W-12).
  - It has no severity and no count, beyond one `Dropped: N` (W-13).
  - One round, with a re-review scoped to the diff after the intent, stories, criteria or slices change (W-14).
  - The agent applies Defect fixes and Guess fixes that leave the user's result unchanged; the rest become approval items (W-15).
  - The main agent may drop only duplicates, answered findings and Defects it disproves, never a Guess or Choice (C-8).
  - The user reads one status line per review (W-16). A reviewer that fails is reported "did not run", never clean.
- **Evidence:** `git show docs/session-snapshot:docs/loop-spec.md | sed -n '118,148p'` for the format and status line, `sed -n '338,374p'` for sorting and rounds. Report `docs/research/0006-review-angles.md` holds the evidence the snapshot cites: loops that do not converge, and the author's bias in sorting.
- **Verdict:** Proposed, not the owner's: rework. Who may drop a finding is answered on `v2`. The label for a predicted scenario and a limit on what may be dropped are on `v2` in another form: harm to money or data is not dropped as unconfirmed. A fix without a ruling happens on `v2` only when the user asks for auto-fix. The finding kinds, the limit of C-8 and the status line are not on `v2`; the status line names Reviewer B's trigger lines, which the theme "Who reviews a spec" leaves behind. The scoped re-review of W-14 is on `v2` as "Check the fixes": one fresh reviewer reads only the fixes, at most twice, whatever part of the spec they change.
- **Still to do:** nothing beyond the points `docs/skill-rationale/review-spec.md` lists as Assumed. The two levels the owner chose now sort the findings, so the finding kinds can stay behind (proposed).

### Approval message and approval record

- **Decided on `v2`:** the user running `publish-spec` is the approval: there is no approval question and no approval comment, and the published body ends with a Review section (`skills/publish-spec/SKILL.md`). `write-spec` has the user confirm the slices as a question of its own, and commits each revision the user reviewed. This reverses the decision, made by 2026-12-16, that the approval is recorded on the issue (`docs/skill-rationale/publish-spec.md`).
- **The snapshot says:**
  - One approval message with numbered items, answered one by one; the draft holds the recommended option of every item (C-9).
  - A route item first, except for a small work item (W-7, C-12).
  - The owner sees the diff at approval and on request, not each revision (C-7).
  - The approval comment records the date, the git hash of the raw body, whether the review ran, and the user's answers quoted. `implement` refuses a body whose hash differs.
- **Evidence:** `git show docs/session-snapshot:docs/loop-spec.md | sed -n '149,189p'`.
- **Verdict:** Proposed, not the owner's: leave behind the approval message and the approval comment, which `v2` replaced. The message's middle items, each choice the user did not state, hardest to reverse first, are the snapshot's answer to a point still Open in `docs/skill-rationale/write-spec.md`: whether the agent lists what it added before the user publishes. The body hash answers an open point: no check finds a body edited by hand after publishing (`docs/skill-rationale/publish-spec.md`).
- **Still to do:** put the middle items to the owner with that Open point. Decide the hash together with `implement`, which reads the body. It is untested whether the raw-body command returns the body byte for byte.

### Publish order and the branch at publish

- **Decided on `v2`:** `publish-spec` creates the missing tickets, writes title and body last, reads them back, carries the commits outside `.work/` to the work branch, which it creates when missing, and removes the draft (`skills/publish-spec/SKILL.md`). The owner confirmed the carried commits on 2026-12-25; the order is Assumed in `docs/skill-rationale/publish-spec.md`.
- **The snapshot says:** publishing runs in a fixed order behind a marker file, and a rerun resumes at the first step not done (C-9). It reads the body back and compares it with the draft. At publish, `shape` also cuts the work item's branch and worktree and commits any decision records there (W-10), because a worktree holds only what is committed. A resume test at the start of `shape` picks the case from the draft, the marker and the approval comment.
- **Evidence:** `git show docs/session-snapshot:docs/loop-spec.md | sed -n '285,337p'` (steps 1 and 13 and "Partial failure at publish"). `docs/experiments/harness-tests.md` on `v2` holds the finding that a worktree loads only committed skills.
- **Verdict:** Proposed, not the owner's: leave behind. The order on `v2` answers what a rerun does after a partial failure, without a marker file, and the carry step answers the branch at publish.
- **Still to do:** nothing.

### A spec change after approval

- **Decided on `v2`:** publishing again replaces the title, body and Review section. How a spec change during a build is handled is Open in `docs/skill-rationale/publish-spec.md`.
- **The snapshot says:** every part of the spec sits on one of two sides (W-19). The approved side needs a new approval: intent, non-goals, constraints, choices, stories, criteria and slices. The how needs none: likely files, verification and the spec's Assumptions. A merged slice is never reopened; a change adds a new slice that reworks it.
- **Evidence:** `git show docs/session-snapshot:docs/loop-spec.md | sed -n '430,443p'`.
- **Verdict:** Proposed, not the owner's: rework. The rule that a merged slice stays and a new slice reworks it stands on its own and answers the Open point. The how side lists likely files and verification in the spec and ticket, which contradicts "No plan file" and "A ticket only tracks".
- **Still to do:** add to the Open point in `docs/skill-rationale/publish-spec.md` the proposal without the how side: any change to the spec needs approval again, and a merged slice is reworked by a new slice.

### Questions before the draft

- **Decided on `v2`:** `write-spec` checks for overlap and has the user confirm or change each working assumption in the area's `UNDECIDED.md`, and those in the root one that bear on the work item. It never runs `interview-me`: it lists the blocking questions and the user may type that command (`skills/write-spec/SKILL.md`). Open in `docs/skill-rationale/write-spec.md`: whether two parallel sessions need a claim comment.
- **The snapshot says:** ask about overlap only when something overlaps, and confirm only the assumptions the spec rests on (C-6). Ask only the questions that block the spec (C-14). No claim comment; the overlap check reads local branches and drafts (W-8).
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- skills/shape/notes.md`: the C-6, C-14 and W-8 pointers. `git show docs/session-snapshot:docs/loop-spec.md | sed -n '641p;649p'` for their reasons.
- **Verdict:** Proposed, not the owner's: leave behind. C-6 and C-14 narrow what `write-spec` asks: it confirms every assumption in the area, and those in the root file that bear on the work item, and it lists every blocking question. C-6's reason is "fewer questions on a small work item", the size class. W-8 answers a point that is still Open.
- **Still to do:** nothing.

### Draft and pull request body paths under `.work/`

- **Decided on `v2`:** the draft is `.work/<number>/spec.md` on the branch `spec/<number>`, in a worktree of its own, with no choice at setup (the `Spec draft` line of `docs/workflow/git.md`, `skills/write-spec/SKILL.md`). Each revision the user reviewed is a commit, which is Assumed. The branch is never merged or pushed, and publishing removes it. `docs/skill-rationale/write-spec.md` holds why.
- **The snapshot says:** the first option, plus a `.prev.md` holding the revision last reviewed, a publishing marker, and a pull request body at `.work/pr/<number>.md` (W-9). `.gitignore` ignores `/.work/`, and `setup-workflow` writes that line and the paths. `docs/ARCHITECTURE.md` and `docs/how-it-works.md` describe them.
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- .gitignore docs/workflow/git.md skills/setup-workflow/templates/workflow/git.md skills/setup-workflow/SKILL.md docs/ARCHITECTURE.md docs/how-it-works.md`, the `.work/` hunks. `git show docs/session-snapshot:docs/loop-spec.md | sed -n '107,117p'`.
- **Verdict:** Proposed, not the owner's: leave behind the ignored draft, its `.prev.md`, the publishing marker and the `/.work/` ignore line, because the draft on `v2` is tracked and its reviewed revisions are commits. The pull request body path stays proposed. Note: `skills/research/SKILL.md` already uses a `.work/` folder inside a research folder. A root `/.work/` ignore line does not cover it, because the leading slash anchors the line to the root; a validating subagent tested this with `git check-ignore` on 2026-12-21.
- **Still to do:** for the draft, nothing from the snapshot. Ask the owner about the pull request body path.

### Branch, worktree and slice approval model

- **Decided on `v2`:** D-0002 is Accepted. A work item with more than one slice has a work branch; each slice runs on its own branch in its own worktree and merges into the work branch; one final pull request lands it. A work item with one slice has one branch and one pull request. Open on `v2`: Q-17 in `docs/UNDECIDED.md` (which number names a slice branch); stacked pull requests; the two points in `skills/ship/notes.md` on approving every slice pull request and on the final pull request as a landing gate.
- **The snapshot says:** it rewrites D-0002 in place and sets it back to Proposed.
  - One worktree per work item, slices checked out in it one at a time (M-5).
  - A slice branch takes its sub-issue's own number (M-6); Q-17 leaves `docs/UNDECIDED.md`.
  - The user approves each slice pull request, and the final pull request is a landing gate (M-7).
  - No stacked slice pull requests: a dependent slice waits for the merge.
  - Alternatives and Revisit-if lines for each.
  - `docs/workflow/git.md` and its template carry the worktree and number rules; `docs/GLOSSARY.md` puts the slice "in the one worktree of its work item"; `skills/ship/notes.md` marks both points ruled by M-7.
- **Evidence:**
  - `git diff 9f77f7c docs/session-snapshot -- docs/decisions/0002-work-branches-for-large-work-items.md docs/workflow/git.md skills/setup-workflow/templates/workflow/git.md docs/UNDECIDED.md docs/GLOSSARY.md skills/ship/notes.md`.
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '609,631p'`.
- **Verdict:** Proposed, not the owner's: rework. Each ruling answers a question `v2` leaves open, or changes an Accepted record, and none needs the size class once reworded. But each is the owner's choice, and the rewrite mixes them with the size test and the split route. M-6 is lost if left behind: it shows why a slice branch named with the parent's number cannot tell the slices' pull requests apart.
- **Still to do:** ask the owner each question on its own: Q-17, one worktree per work item, the slice approval and landing gate, and stacking. For each yes: D-0002 through `record-decision` (supersede, or amend as the owner did on 2026-12-21); Q-17 through `update-undecided`; `skills/setup-workflow/templates/workflow/git.md` first, then `docs/workflow/git.md`; the Slice entry through `update-glossary`; the points in `skills/ship/notes.md` as owner-decided entries.

### Branch prefixes in older notes

- **Decided on `v2`:** `docs/workflow/git.md` names the branches `work/<number>-<slug>` and `slice/<number>-<slug>`. Both prefix changes are on `v2` since the commits `70938f5` and `d6fe6d4`: `docs/design-notes.md` names `work/*`, and the diagram in `skills/implement/notes.md` uses `work/` and `slice/` with its stack kept. `v2` also deleted the proposal "Spec in progress on `feature/123-<slug>`" from `docs/design-notes.md`.
- **The snapshot says:** `docs/design-notes.md` names `work/123-<slug>` and `work/*` in place of `feature/…`. The diagram in `skills/implement/notes.md` uses `work/` and `slice/`, and also shows slices built one at a time, no stack, and a landing gate (W-34).
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- docs/design-notes.md`, its second hunk. `git diff 9f77f7c docs/session-snapshot -- skills/implement/notes.md`, the diagram.
- **Verdict:** Proposed, not the owner's: leave behind: already on `v2`. Taking the snapshot's two `work/` lines in `docs/design-notes.md` would bring back the proposal `v2` deleted. The diagram's one-at-a-time order and landing gate decide Open points and stay with the theme on branches.
- **Still to do:** nothing.

### How `implement` builds

- **Decided on `v2`:** work is built in vertical slices, by `skills/slice-rule/SKILL.md`. When a slice does not fit during the build, the agent stops and proposes a cut, which the user confirms (`skills/implement/notes.md`). Open in that file: how the new cut reaches the spec, whether an orchestrator hands each slice to a fresh subagent, what `implement` reads, verification, two guards for `implement` (it reads the whole spec and builds only its slice's criteria; it takes a ticket and refuses a work item with open tickets), and the cost of chained pull requests. Assumed there: the hand-back lists choices the spec did not cover, code is not precedent, one behaviour at a time, and characterization tests first.
- **The snapshot says:**
  - `implement` runs in a fresh session; for a large work item one fresh foreground subagent builds each slice, one at a time, and the session orchestrates (M-4, A-5). The orchestrator gets its own models row (W-36).
  - The subagent leaves its changes uncommitted, and the session makes every commit, push and pull request (W-37), because no Codex sandbox let a command write `.git`.
  - Work in progress is committed on every stop (W-38). The return status is one word of a closed set (W-39). A merge conflict goes to a subagent with its own brief (W-40).
  - Where each slice stands is read from GitHub, never from local branches (W-41, W-42).
  - Each test-checked criterion is shown failing before the change and passing after, recorded in the pull request body (W-17). The report lives in that body (W-18).
  - It narrows or softens the Assumed points (W-20, W-22 to W-24, W-30, C-11). A validating subagent reports on 2026-12-21 that W-22 answers an Open point and C-11 changes a Decided one.
- **Evidence:**
  - `git show docs/session-snapshot:docs/loop-spec.md | sed -n '206,284p'` (brief, status, body) and `sed -n '375,429p'` (steps and build rules).
  - `git diff 9f77f7c docs/session-snapshot -- skills/implement/notes.md docs/UNDECIDED.md docs/workflow/models.md skills/setup-workflow/templates/workflow/models.md skills/setup-workflow/references/model-tiers.md skills/setup-workflow/SKILL.md`: the A-5 line, the orchestrator row, and the models example in step 3.
  - `git diff 9f77f7c docs/session-snapshot -- docs/design-notes.md`, its first hunk: "per slice, one at a time".
- **Verdict:** Proposed, not the owner's: rework. Most of it stands on its own and answers Open points with harness evidence `v2` lacks, such as the `.git` limit in Codex. But it splits every step into small and large, and runs slices one at a time, which decides the Open point on parallel work. Left behind, `implement` loses the status set, the work-in-progress rule and the tracker-first resume.
- **Still to do:** add each to `skills/implement/notes.md` as an **Open** proposal, reworded for one slice against more than one: orchestrator and subagent, the git writes in the session, the status set, work-in-progress commits, the conflict brief, the tracker-first resume, test-first per criterion and the body report. The orchestrator row follows only if the owner takes the orchestrator: `skills/setup-workflow/templates/workflow/models.md` and `skills/setup-workflow/references/model-tiers.md` first, then `docs/workflow/models.md`. A-5 is not needed once the proposal sits in the notes. The orchestrator proposal takes the work item's number (M-4), which competes with the Open guard that `implement` takes a ticket: name the two side by side.

### Tracker commands

- **Decided on `v2`:** `docs/workflow/tracker.md` and its template hold the commands for creating, listing, reading, claiming, unassigning and closing work items, replacing a title and body, and marking a blocked ticket. The read row returns title, body, state, assignees and comments as JSON.
- **The snapshot says:** the read row returns body and comments as JSON, because `--comments` alone prints only the comments when piped. It adds rows for:
  - the raw body, the sub-issues, the blockers and a blocked-by link;
  - replacing a body from a file, a comment from a file, and unassigning;
  - a pull request by head branch in any state, the slices' pull requests by base branch, and opening a pull request;
  - closing as not planned.
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- docs/workflow/tracker.md skills/setup-workflow/templates/workflow/tracker.md`, the command table. The loop spec says the flags "were read from `gh` 2.106.1 help, not run": `git show docs/session-snapshot:docs/loop-spec.md | sed -n '732p'`.
- **Verdict:** Proposed, not the owner's: rework. The read-row fix and the rows for replacing a body, unassigning and a blocked-by link are on `v2`. The other rows serve skills not written yet, use "sub-issue" and "large work item", and were never run.
- **Still to do:** the snapshot also adds `--head <branch>` to the row "Find the open pull request", which this theme has not judged. Add the other rows when a skill that uses them is written, renamed for tickets and tested.

### Issue types and closing a work item

- **Decided on `v2`:** a tracker type names the kind of work: `Feature` adds or changes what the product does, `Bug` is the product doing something wrong, and `Task` is any other work and the ticket of a slice (the Type line of `docs/workflow/tracker.md` and its template). The meanings are Assumed until the owner confirms them. The template closes a work item with `Closes #<number>`, and its comment switches to `gh issue close` when the target is not the default branch.
- **The snapshot says:** `Feature` is work that adds or changes what users can do, and `Task` is work with no user-facing behaviour, and every slice (W-35). A new line reads size from the sub-issues (W-3). The template always closes by command and loses the comment (W-21).
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- docs/workflow/tracker.md skills/setup-workflow/templates/workflow/tracker.md`: the Type line, the size line, and the template's close row and comment.
- **Verdict:** Proposed, not the owner's: rework. `v2` words the types by kind and gives a slice's ticket `Task`, as W-35 does, so the snapshot's Type line is left behind. The size line contradicts the rule that a work item has no size class. Closing by command drops the automatic close that a repository whose target is the default branch gets on `v2`, and the loop spec gives no reason for it.
- **Still to do:** the owner confirms the type meanings. Leave the size line and the close row behind.

### D-0001 rewritten in place

- **Decided on `v2`:** D-0001 is Accepted. Its Consequences claim that GitHub moves each issue's native status. The spec gets no pull request: it is drafted on the unmerged branch `spec/<number>` and `publish-spec` moves it to the issue body (`skills/write-spec/SKILL.md`, `skills/publish-spec/SKILL.md`).
- **The snapshot says:** D-0001 goes back to Proposed. Its Decision gains a paragraph: the draft sits in a file git ignores, the approved spec replaces the issue body, and a comment records the approval. It adds the alternative "a tracked file approved through a pull request". It drops the native-status claim, a feature in public preview that no tracker command reads. The Revisit-if line now reads "does not fit in the 262,144 bytes of an issue body".
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- docs/decisions/0001-github-issues-for-work-tracking.md`. Report `docs/research/0001-github-native-issue-tracking.md` holds the body limit and the edit history.
- **Verdict:** Proposed, not the owner's: rework. Dropping the native-status claim stands on its own, and on `v2` the record states as an easier consequence a feature no command uses. The spec paragraph differs from `v2` in the ignored file and the approval comment. Setting an Accepted record back to Proposed by editing it in place bypasses `record-decision`.
- **Still to do:** through `record-decision`: drop the native-status claim, and add the spec's home as `write-spec` and `publish-spec` set it. Record the "tracked file approved through a pull request" alternative only with a reason; the snapshot writes "Reason not recorded".

### Harness test: subagents asked for in prose

- **Decided on `v2`:** nothing. `docs/experiments/harness-tests.md` on `v2` has no test of a subagent asked for in prose; D-0006 requires a skill to ask for subagents in prose.
- **The snapshot says:** headless runs of 2026-12-17 in Claude Code and Codex, one per row. A subagent asked for as fresh never saw the parent's secret word. A Claude Code background subagent had its shell refused. Codex `spawn_agent` defaults to the full history, and neither Codex sandbox let a command write `.git` without escalation.
- **Evidence:** `git diff 9f77f7c docs/session-snapshot -- docs/experiments/harness-tests.md`, the section "Subagents asked for in prose".
- **Verdict:** Proposed, not the owner's: bring over. It records tests and their limits, rests on no design choice, and every subagent skill on `v2` depends on what it shows. Left behind, the `.git` limit in Codex and the background refusal in Claude Code are unknown to whoever writes `implement` or `review-spec`.
- **Still to do:** take the section as it is into `docs/experiments/harness-tests.md`, before "Testing a setup". The file is not settled, so no skill writes it.
