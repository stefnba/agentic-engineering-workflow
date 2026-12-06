---
name: check-record-ids
description: Use before opening a pull request, again when the user approves a merge, and after renumbering a record, in a repository with `docs/workflow/`. Also use when a decision, use case, question or assumption ID may have been taken on two branches at once, or the user asks "is this number free" or "check the record IDs". Also use when another skill or the user needs the next free decision, use case, question or assumption ID.
---

# Check record IDs

Two branches can take the same decision, use case, question or assumption number, and git merges both without a conflict. `scripts/check-record-ids.sh` finds them before the merge does, and `scripts/next-id.sh` gives each new record the next free number.

## Path conventions

- `scripts/` paths are relative to this skill's folder, the folder holding this file.
- `docs/workflow/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.

## Guardrails

**Take each result only from a script in `scripts/`, run as written.** When a shell refused a long lookup in earlier tests, agents rebuilt the command, most without saying so, and some rebuilt versions dropped the target-branch check. When the shell refuses a script, ask the user to allow it or to run it and paste the output, and report no result until it has run.

**Treat "cannot compare" as unknown, never as no clash.** The script prints it when the history is incomplete, so a clash could still be there.

**Renumber only a record that this branch added, or this slice when you passed a work branch.** The script lists only those. A record already on the target branch or the work branch keeps its number, because other branches may cite it.

**Take every new number from `scripts/next-id.sh`, for a renumber too.** A number picked by hand can reuse a deleted record's number, which an agent did in an earlier test.

## Next ID

**When a skill or the user asks for the next ID, run only `scripts/next-id.sh` with `sh`, by its absolute path, and skip the Process below:** `sh <absolute path of scripts/next-id.sh> <kind> <docs folder>`. The kind is `decision`, `use-case`, `question` or `assumption`. The docs folder is the one in the area's row of `docs/workflow/areas.md`, such as `docs` or `apps/rca/docs`.

- **An ID, such as `D-0008` or `Q-rca-3`:** the next free ID, already one above the highest that folder has held on this branch, the target branch or the working tree, deleted, moved and uncommitted records included. Hand it to the caller.
- **A line starting `STOP:`:** the history is incomplete or the input is wrong. Hand the line to the caller, who numbers nothing and tells the user.

Two branches can still take the same number; the Process below finds that before the merge.

## Process

### 1. Run the script

**Run `scripts/check-record-ids.sh` with `sh`, by its absolute path, from any folder of the repository.** It fetches `origin/<target branch>`, the target that `docs/workflow/git.md` names, and compares the IDs in every docs folder that `docs/workflow/areas.md` names. It skips `research/`.

**For a slice of a work branch, pass the work branch as the argument:** `sh <absolute path of scripts/check-record-ids.sh> <work-branch>`. The script then compares only the slice's own additions.

Done when the script has exited and you have its output.

### 2. Act on the result

- **Exit 0 and no output:** no clash. Report that the IDs are free.
- **A line "cannot compare with <ref>: ...":** a shallow clone, a missing ref or a failed merge base caused it. Ask the user how to get the full history, such as `git fetch --unshallow`, and do not open the pull request.
- **"Used twice on this branch" or "Also added on <ref>", then IDs:** each line names a docs folder and an ID; a decision prints as `decision-0007`, and its ID is `D-0007`, or `D-<area>-0007` outside the root `docs/`. Renumber each of them in the renumber step.

Done when the script exits 0 with no output, the user has the "cannot compare" line and how to fix it, or you have the list of IDs to renumber.

### 3. Renumber each clashing record

**For each ID, take a new number as the guardrails say, and change the ID in the record**, and for a decision its file name and heading too.

**Find every citation of each old ID with `git grep -n --untracked '<old ID>'`, and change each one.**

Done when every listed ID has a new number and `git grep -n --untracked '<old ID>'` finds no citation of it. Then go back to the run-the-script step.

## Checklist

- [ ] The result came from `scripts/check-record-ids.sh` run as written, by you or by the user.
- [ ] The last run exited 0 with no output, or the user has the "cannot compare" line.
- [ ] Each renumbered record was added on this branch or slice, and took its number from `scripts/next-id.sh`.
- [ ] `git grep -n --untracked '<old ID>'` finds no citation of a renumbered record's old ID.
