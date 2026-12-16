# Review of the Decided entries in the shape notes

Of the 16 Decided entries in `notes.md`, 3 hold as written, 3 hold with an addition, 7 need revising, 1 needs its wording reconsidered, 1 should leave Decided, and the approval flow (lines 28–32) gets a mixed verdict. In the reviewer's judgement, the biggest problem sits between entries rather than in any one of them. "Small" and "large" carry much of the design, but the glossary defines size by the slices that shaping writes (`docs/GLOSSARY.md:23`, `:39`), so size is known only after shaping.

Reviewed on 2026-12-16 at commit `efdd935`. Line numbers name lines of [`notes.md`](notes.md) at that commit, and other `file:line` citations are at that commit too. Nothing here is decided: each fix is a proposal for the owner to confirm one by one.

How to read the claims:

- A claim with a `file:line` citation was checked against that line.
- "(inferred)" marks the reviewer's own reasoning or a prediction of agent behaviour, not a fact in a source.
- "Report 0016 infers" marks a conclusion its source itself labels Inferred.

## Verdict per entry

Basis says what the verdict rests on. Evidence means a source or a contradiction between repository files. Judgement means the reviewer's weighing of cost and risk, which the owner may weigh differently.

| Line | Entry | Verdict | Why | Basis |
| --- | --- | --- | --- | --- |
| 11 | No spec pull request | Keep | Authors cannot approve their own pull request (`docs/research/0020-shipping-work.md:120`), so on a one-owner account a spec pull request would not make approval more verifiable (inferred). D-0001 already accepts that an issue-body spec cannot be diffed with the code (`docs/decisions/0001-github-issues-for-work-tracking.md:41`). | Evidence, plus inference |
| 12 | Called "spec" | Keep | "Plan" collides with plan mode in both harnesses (`docs/research/0016-shaping-document.md:28`), and BMAD renamed after a spec/plan collision (`:247`). | Evidence |
| 13 | No plan file | Revise | The what/how split matches the reference repositories, but a small item has no slices, so its likely files and how to verify have no home. | Evidence (contradiction between files) |
| 14 | Spec sections | Revise | It puts decided technical choices in a spec the glossary says holds "not how", and it fixes the sections that Open line 20 leaves open for small specs. | Evidence (contradiction between files) |
| 15 | No open question at approval | Revise | A hard-to-reverse question can never become a working assumption (`docs/GLOSSARY.md:41`), and the work-item exit rests on the open Q-11. | Evidence |
| 19 | Every work item gets a spec | Revise | Its cost depends on Open lines 20 and 40. Small tickets showed no gain from a spec in the one benchmark found (`docs/research/0016-shaping-document.md:206`). How much overhead is acceptable is the owner's call. | Evidence and judgement |
| 21 | One path for every size | Keep, plus clean-up | Report 0016 infers that light-path failures sit at the seams a separate path creates (`:294`). At `efdd935`, A-2 in `docs/UNDECIDED.md:39` still listed this path as an assumption, for large items only; A-2 has since moved to the last entry of `notes.md` (see "Drift across files"). | Report inference; clean-up is evidence |
| 22 | Agent review, then owner approval | Keep, but spell out the lighter review | UC-7 and UC-8 require both (`docs/PROJECT.md:18-19`). What the lighter review covers is still open (`skills/review-spec/notes.md:31`). Its cost-benefit is the owner's call. | Evidence and judgement |
| 23 | Small work keeps its pull request | Keep | It matches D-0002 (`docs/decisions/0002-work-branches-for-large-work-items.md:18`) and UC-8. | Evidence |
| 24 | Each criterion names its check | Revise | An agent could name the area's lint command as every criterion's check, and an agent's look leaves no record (inferred). | Judgement |
| 25 | Route by size and uncertainty | Reconsider the wording | Size has no test and its definition is circular, and "uncertainty" maps to no route in the notes. The fix is a judgement. | Evidence (gap) and judgement |
| 27 | Overlap check, then settle questions | Revise | "Work in progress" maps to no state in `docs/workflow/tracker.md`. The risk of one "confirm all" is inferred. | Evidence and judgement |
| 28–32 | Approval flow | 29 keep, 30 reconsider, 31 keep, 32 change the order | 29 matches the tracker's Claimed state (evidence). 30 rests on harness behaviour nobody tested (evidence of absence). 31 does not report how many findings were dropped (`skills/review-spec/notes.md:10` asks for it). 32 has no order for partial failure (judgement). | Mixed, per sub-line |
| 36 | `interview-me` and `shape` feed each other | Keep, add a stop rule | The skills' contract is clean, but nothing says when "unclear" is clear enough. | Judgement |
| 38 | Prototype skill of its own | Revise | It decides the hand-off of the pick, which is where report 0021 records failures (`docs/research/0021-prototype-skills.md:24`) and which Open line 39 also covers. | Evidence |
| 41 | Greenfield gets its own handling | Leave Decided: merge into 42 | It holds no content beyond the handling existing, and its form is Open at line 42. That an agent may invent a mode from it is inferred. | Evidence and judgement |

## Structural problems (the most serious)

- **Size is circular: `docs/GLOSSARY.md:39` and `:23`.** "Large when it has slices", and shaping is the step that writes the slices. Line 25 needs the size before drafting; lines 22 and 32 need it before review and approval. Lines 14 and 20 need it to know which sections to write. Nothing in the notes says who judges size or by what test.
  - Fix: before drafting, shaping proposes small or large with a reason, and the owner confirms. v1 came close: shaping told the human which route and why before drafting (`docs/research/0016-shaping-document.md:159`), though it routed by uncertainty and impact (`:157`), not by size, and named no owner confirmation. The risk lines in `skills/review-spec/notes.md:32-37` could serve as markers (inferred).
- **Line 14 decides what Open line 20 leaves open: `skills/shape/notes.md:14`.** Read literally, a typo fix gets intent, non-goals, constraints, decided choices, requirements in place of stories, and an empty slices section. Kiro turned a small bug into 4 stories with 16 criteria (`docs/research/0016-shaping-document.md:221`).
  - Fix: scope line 14 to large specs until line 20 is settled.
- **"Not how" contradicts line 14: `docs/GLOSSARY.md:27`.** The spec holds "not how", yet line 14 puts decided technical choices in it.
  - Fix: borrow v1's wording, "plus only the internal decisions that constrain it" (`docs/research/0016-shaping-document.md:169`).
- **A small item has nowhere to put its likely files and how to verify: `skills/shape/notes.md:13`.** Line 13 puts them in slice sub-issues, and small items have no slices (`docs/GLOSSARY.md:39`). Vendor advice converges on "where to look" as part of a small task (`docs/research/0016-shaping-document.md:38`, opinion, not measured). File references raised resolution for most models in one study (`:373`).
- **Five Decided entries wait on an Open one.**

  | Decided | Waits on |
  | --- | --- |
  | 21 "reviewed as a diff" | 34 (where the draft lives) |
  | 30 "as the harness shows the edit" | 34, inferred: a diff exists only once 34 says where the draft lives |
  | 22 "lighter review" | `skills/review-spec/notes.md:31` |
  | 38 prototype | 39 (how the pick reaches the spec) |
  | 41 greenfield | 42 (what form it takes) |

## Cost for small work

- **Overhead on tiny work runs above every reference repository that has a small path (inferred): `skills/shape/notes.md:19`.** Spec-kit core has no small path (`docs/research/0016-shaping-document.md:18`). Counted from lines 19–32 and D-0002 (inferred), a one-line fix produces about 8–10 artifacts and needs 4–5 owner touchpoints.
  - Artifacts: local draft, its revisions, review findings, issue body, approval comment, assignment, branch, pull request, code review, checks.
  - Touchpoints: review the revisions, see the findings, approve the spec, approve the merge; a fifth if line 27's questions arise.
  - On small tickets a spec brought no gain: 85% merged without one, level with the best spec arm (`docs/research/0016-shaping-document.md:206`). This is one vendor run, with about ±10 points of noise (`:39`).
  - Superpowers (a change shown whole), mattpocock (single-session work) and `/gsd:fast` write no document for the smallest work. v1's direct route drops the spec and keeps one `ticket.md` (`docs/research/0016-shaping-document.md:15-23`).
  - Line 19 can stand only if line 20 settles on the vendor core, and Open line 40 (trivial fixes) gives it a way out (inferred). The vendor core is the behaviour, where to look and a check that can run; OpenAI and Kiro add what must not change (`docs/research/0016-shaping-document.md:38`).
- **The cost of reviewing small work is reported; the benefit is not: `skills/shape/notes.md:22`.** In one issue report, a code review of a 6-line change took about 43k tokens and found nothing (`docs/research/0016-shaping-document.md:289`). That was a code review, not a spec review. No light path was reported building the wrong thing (`:293`).
  - The principle has support: superpowers' "ceremony scales, approval never does" (`docs/research/0016-shaping-document.md:234`), and UC-7/UC-8, the subagent review and owner approval use cases (`docs/PROJECT.md:18-19`).
  - Fix: use the six lines in `skills/review-spec/notes.md:32-37` as the test for when a single restate-and-guess pass (`:28`) is enough.
- **Line 21's single path holds up (inferred).** Report 0016 infers that failures on light paths sit at the seams, where a separate step file drops a step (`docs/research/0016-shaping-document.md:294`, from BMAD #3243). One path has no such seam (inferred).

## Approval and failure modes

- **One yes covers many choices: `skills/shape/notes.md:32`.** This matches the "Bundled approval" failure mode (`docs/agent-failure-modes.md:16`). Line 27 settles blocking questions. Choices the agent wrote into the spec on its own get no separate yes, though line 30 shows the owner each revision (inferred). In one harness test run, a general "go ahead" changed lines the agent never showed; after a fix, 3 of 4 runs held (`docs/experiments/harness-tests.md:192`).
  - Fix: before approval, list each technical choice the owner did not state, sorted by how hard it is to reverse. This mirrors `skills/implement/notes.md:32`, itself only Assumed.
- **Line 15's exits clash with the glossary: `docs/GLOSSARY.md:41`.** A hard-to-reverse question is never a working assumption. If such a question does not block, only line 17's non-goal and line 18's work item remain as exits. The work-item exit rests on Q-11 (open question or `needs-decision` work item), which is still open (`docs/UNDECIDED.md:29`). That exit may also invite "Work splits into fragments" (inferred).
  - Fix: the owner answers every hard-to-reverse question and confirms every non-goal the agent proposes.
- **Line 30 relies on harness behaviour nobody tested: `skills/shape/notes.md:30`.** No test in `docs/experiments/harness-tests.md` covers how either harness shows an edit. D-0006 requires every skill to run under both harnesses (`docs/decisions/0006-one-harness-neutral-skill-text.md:10`).
  - Fix: review a git diff the skill makes itself, which means settling line 34 first. Otherwise mark line 30 Assumed.
- **The one-step approval has no rule for partial failure: `skills/shape/notes.md:32`.** If sub-issue creation fails, the body is already replaced, and the comment and file deletion may still run, so the issue looks ready when it is not (inferred). The body limit is 262,144 bytes (`docs/research/0001-github-native-issue-tracking.md:310`).
  - Fix: write the body and sub-issues, read them back and compare with the draft, then post the comment, then delete the draft.
  - The comment should quote the owner's words and name the approved body revision. Edit history keeps full snapshots, at most 100 (`docs/research/0001-github-native-issue-tracking.md:314`), so a later reader can compare the current body with what was approved (inferred).
- **Line 24 lets a lint run count as proof (inferred).** The area check is `uvx rumdl check .` (`docs/workflow/areas.md:9`), so an agent could name it as every criterion's check. "A look at the screen by the agent" leaves no record, which is the "No provenance" failure mode (`docs/agent-failure-modes.md:48`).
  - Fix: each criterion gets its own check, and an agent's look leaves a screenshot or the steps it took.
- **Line 27's overlap check names no target.** "Work in progress" maps to no state in [tracker.md](../../docs/workflow/tracker.md). Fix: compare against Claimed and In review items and their open pull requests, by intent and likely files.
- **Line 31 does not say how many findings were dropped.** It should point to the rule in `skills/review-spec/notes.md:10` to report that count. Report 0006 infers a reported failure: "findings lost between reviewer and human through thresholds" (`docs/research/0006-review-angles.md:34`).

## Interplay entries

- **Line 36 has no stop rule.** Fix: `shape` re-runs `interview-me` only for questions that block the spec, and everything else leaves by line 15's routes. This should also keep the session shorter, against "Long sessions degrade" (inferred).
- **Line 38 decides the hand-off where the evidence shows failures: `docs/research/0021-prototype-skills.md:24`.** Two reports shipped a screen unlike the approved prototype (mattpocock #1306, gsd #5864). Report 0021 infers both turned the approved artifact into prose (`:198`). In one report an implementer copied prototype code almost verbatim (#1445, `:175`); this matches "Details become foundations" (inferred).
  - Fix: move "pick reaches the spec or a decision record" into Open line 39.
- **Line 41 is an empty Decided entry.** An agent may read it as license to invent a "greenfield mode", the "Bias toward adding" failure mode (inferred). Parts of greenfield are already handled: `skills/interview-me/SKILL.md:46`, `skills/describe-project/SKILL.md:37` and `:81`, and `skills/write-architecture/SKILL.md:41`. Practitioner sources back the walking skeleton of line 37 (`docs/research/0002-architecture-doc-content.md:194`); no report weighs a separate mode. Fix: fold line 41 into line 42.

## Drift across files

- **A-2 (local draft, moved to the issue at approval) was a working assumption, limited to large items, at `docs/UNDECIDED.md:39`.** Lines 21 and 28–32 decide its draft-and-move part for both sizes. On 2026-12-16, after this review, A-2 moved to the last entry of `notes.md` as an Assumed point, and `UNDECIDED.md` no longer holds it. Its remaining part still copies acceptance criteria word for word into sub-issues, the kind of copying spec-kit #5429 argues drifts (`docs/research/0016-shaping-document.md:227`).
- **`docs/UNDECIDED.md:9` says shaping has no open questions; the shape notes hold eight Opens** (lines 20, 33, 34, 35, 39, 40, 42, 43).
- **`docs/design-notes.md:96` still proposes a "Spec in progress" body line.** Line 29 settles that proposal, since the body keeps the backlog text. The rest of that Open item, whether "ready for work" needs a label or a board (`:93`), stays open.

## Failure modes no entry covers

- **No provenance, Confident guess, First idea taken (`docs/agent-failure-modes.md:48`, `:51`, `:54`).** No line in the notes makes a decided choice state its basis (read or assumed) or one alternative it beat. Elephant-goldfish's brief has an "Alternatives Weighed" section (`docs/research/0016-shaping-document.md:17`).
- **Long sessions degrade (`docs/agent-failure-modes.md:38`).** Read literally, interview, draft, revisions, review and approval all happen in one session (lines 30–32, 36). Nothing says the approval can resume from the local draft in a fresh session. Anthropic advises a fresh session after the spec is written, for the build (`docs/research/0016-shaping-document.md:268`).
- **Assumptions spread repository-wide.** The spec has no section for assumptions local to the work item (line 14), so all of them go to the repo-wide `UNDECIDED.md` (lines 17, 27). Spec-kit's spec has an Assumptions section and BMAD's an optional one (`docs/research/0016-shaping-document.md:85`, `:126`). This resembles "Records multiply" (`docs/agent-failure-modes.md:21`), which names decision records and work items (inferred).

## What holds up

- **Line 12:** "plan" collides with plan mode in both harnesses (`docs/research/0016-shaping-document.md:28`), and BMAD had to rename after a spec/plan collision (`:247`).
- **Line 13's split of what from how:** report 0016 infers that every reference repository separates them, and that mattpocock moves the how into tickets as this design does (`docs/research/0016-shaping-document.md:25`).
- **Line 11:** authors cannot approve their own pull request (`docs/research/0020-shipping-work.md:120`), so a spec pull request would not make approval more verifiable on a one-owner account (inferred).
- **Lines 23 and 29:** they match D-0002 (`docs/decisions/0002-work-branches-for-large-work-items.md:18`) and the Claimed state in `docs/workflow/tracker.md`.
- **The decision-record bar in line 27:** it defers to the four tests in `skills/record-decision/SKILL.md:43`.

## Basis

- **First pass:** five subagent reviews covered the Decided entries in groups and checked them against the research reports, the decision records and `docs/agent-failure-modes.md`.
- **Second pass:** three fresh subagents checked every claim in this file against its cited source. They did not see the first pass.
- **Corrections:** the main agent re-read the lines behind each correction the second pass made. Those lines are 0016:18, 23, 38, 85, 99, 156–159, 289 and 294; 0021:23–24 and 198; 0002:194; GLOSSARY:23.

Not checked:

- How Claude Code and Codex display an edit interactively; a harness test in each would settle it.
- Whether the reference repositories review specs in a pull request of their own; no report covers it, and extending 0016 would settle it.
- Where OpenSpec records assumptions; report 0016 says only that minor details "become recorded assumptions" (`docs/research/0016-shaping-document.md:334`).
- The artifact and touchpoint counts are inferred from the notes, not measured.
- Outside sources (benchmarks, GitHub issues, vendor docs) were taken as the reports state them.
