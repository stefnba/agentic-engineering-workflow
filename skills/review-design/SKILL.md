---
name: review-design
description: Use when the design of a work item, its `design.md`, is to be reviewed, attacked or challenged before the spec's criteria are written or after the design changed, when another skill asks for a design review, or when the user says "review the design", "attack this design" or "is there a simpler architecture". Not for a spec, for code or for the look of a screen.
---

# Review a design

Fresh subagents attack the design. `design.md` then holds every clear fix and every fix the user accepted, and `reviews/design.md` holds the findings and rulings.

## Path conventions

- `references/` and `templates/` paths are relative to this skill's folder, the folder holding this file.
- `docs/` paths start at the repository root, `git rev-parse --show-toplevel`.
- `design.md`, `request.md` and `reviews/` sit beside the spec draft, whose path `docs/workflow/git.md` gives in its `Spec draft` line, in the worktree that has the work item's branch checked out. Find that branch by the work item's number in `git worktree list`.
- A path written into a subagent's brief is absolute.

## Guardrails

**Spawn every subagent fresh, never as a fork or copy of this conversation, on the Spec review row of `docs/workflow/models.md`.** When you cannot, or when the reviewer or the validator fails twice, say that the design is not reviewed and stop.

**Never drop, soften or re-level a finding yourself.** You may have written the design, so the validator sorts and the user rules.

**Commit by path in the worktree, with `git add -f -- <files>` then `git commit -m "<message>" -- <files>`,** as `.work/` may be ignored. Follow `docs/conventions/git.md` for the message when it exists.

## Process

### 1. Open the design

**Take the work item's number from the caller, the user or the current work branch,** and ask when none gives it.

**When `docs/workflow/git.md` or `docs/workflow/models.md` is missing, tell the user to run `setup-workflow` and stop.** When `design.md` is missing and the work item's issue ends with a `## Review` section, the work item is published: tell them that `implement` changes its design, and stop. When `design.md` is missing otherwise, or holds a choice with `Status: open` or an unfilled slot, tell them to type the `write-spec` command and stop.

**Commit what is uncommitted in `design.md`, the spec draft, `request.md` and `reviews/design.md`.**

**When `reviews/design.md` reads `Status: pending`, its last round was interrupted:** finish it from "Fix and take the rulings". Otherwise start a new round, also on a design that was reviewed before.

Done when these files are committed and you know the next step.

### 2. Attack and validate

**Start one reviewer.** Tell it to follow `references/reviewer.md`, and give it only the paths of `references/trial.md`, `design.md`, the spec draft, `request.md` and the worktree root. Pass no opinion or earlier finding.

**Then start one validator, also when the reviewer found nothing, as it writes the round.** Tell it to follow `references/validator.md`, and give it the same other paths, the paths of `templates/review.md` and `reviews/design.md`, and the reviewer's report word for word.

**Check that each finding of the report is in `reviews/design.md`, kept or dropped.** Send a gap back through one new validator.

**Copy the results the validator returns under "Tried" into the "Trials" of their choices in `design.md`,** each in place of an older line on the same claim, and commit both files together.

Done when that commit, the round's commit, exists.

### 3. Fix and take the rulings

**First fix each finding whose Ruling is `clear`, without asking.** Set it to `fixed without asking`, commit, and open your message with these fixes, one line each: what was wrong and what the design says now. When the user wants one undone, restore the text and set `rejected, <the user's reason>`.

**Then ask about one `pending` finding per message, blockers first, and wait,** because one answer can change the next. Show what goes wrong, the evidence, the change as an example, the alternative, and what you recommend and why. With the first one, say how many are left and how many the validator dropped.

**Before you show the next finding, the files hold the user's answer and are committed:** the change, an option that lost under "Refused" in its choice, and the Ruling in a form `templates/review.md` lists. A changed choice also updates "How it fits together". Withdraw a finding only for a fact you can name, as the user's doubt alone is not one.

**Put a fix to what a user can observe into the spec draft, as a criterion under its story,** and not into `design.md`.

**When an answer changes a recorded decision or a term, run `record-decision` or `update-glossary` in the worktree,** and commit their files apart.

Done when no Ruling reads `clear` or `pending`.

### 4. Check the fixes

Skip this step when nothing was fixed.

**Start one fresh subagent.** Tell it to follow `references/fix-check.md`, and give it only the paths of `references/trial.md`, `templates/review.md`, `design.md`, the spec draft, `request.md`, `reviews/design.md` and the worktree root, and the command `git -C <worktree> diff <the round's commit> -- <design.md> <spec draft>`.

**Add each finding it reports to the round,** with the next free number and "(fix check 1)" at the end of its heading, and take them through "Fix and take the rulings".

**When that changed a file, check once more, with the diff since the last check,** and mark its findings "(fix check 2)". Fix those the same way, name these last fixes to the user as unchecked, and run no third check. When a check fails twice, tell the user that the fixes are unchecked and go on.

Done when a check reported nothing or led to no fix, or the second one's findings are ruled on.

### 5. Record and hand back

**In `reviews/design.md`, set `Design after fixes` to `git hash-object <design.md>` and `Status` to `reviewed, <n> rounds`,** or `1 round`, with `, fixes unchecked` at the end when you told the user so. Commit it.

**Report what was fixed and rejected, what stays untested, and how the check ended.**

**Go back to `write-spec` when it runs in this session.** Otherwise name its command for the user to type, with the number, written the way this harness has them type it.

Done when `git status --porcelain` in the worktree prints nothing and the user has the report.
