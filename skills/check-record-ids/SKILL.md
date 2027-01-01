---
name: check-record-ids
description: Use before marking a pull request ready for review, again when the user approves a merge, and after renumbering a record, in a repository with `docs/workflow/`. Also use when a decision, use case, question or assumption ID may have been taken on two branches at once, or the user asks "is this number free" or "check the record IDs". Also use when another skill or the user needs the next free decision, use case, question or assumption ID.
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
- **A line starting "cannot compare":** the script could not see the whole history, so a clash could still be there. Do not mark the pull request ready or merge it. Take the action for the reason after the colon, then run the script again:
  - **"this clone is shallow":** ask the user to run `git fetch --unshallow`.
  - **"not inside a git repository":** run the script from a folder of the repository.
  - **"no remote named origin":** ask the user to add the remote, or which remote holds the target branch.
  - **"origin has no branch <name>, push it first":** ask the user to push that branch. When the name is the target branch, ask which branch `docs/workflow/git.md` should name.
  - **"fetching from origin failed":** ask the user to check the network and their access to origin.
  - **"no merge base" or "ref missing":** the history of the branch and of origin is unrelated or incomplete. Ask the user.
- **"No target branch in docs/workflow/git.md":** the file is missing or has no `- Target branch:` line. Run `setup-workflow`, or ask the user, and do not mark the pull request ready or merge it.
- **"Used twice on this branch" or "Also added on <ref>", then lines like `D-0007 (docs)` or `UC-rca-1 (apps/rca/docs)`:** each line is an ID and the docs folder that holds it. An ID that the target branch added and later deleted still counts as added, because a number stays taken. Renumber each of them in the renumber step.

Done when the script exits 0 with no output, the user has the "cannot compare" or "No target branch" line and how to fix it, or you have the list of IDs to renumber.

### 3. Renumber each clashing record

**For each ID, take a new number as the guardrails say, and change the ID in the record**, and for a decision its file name and heading too.

**Find every citation of each old ID with `git grep -n --untracked '<old ID>'`, and change each one.**

**List the open work items with the List row of the `track-work` skill, adding the `number`, `title` and `body` fields, and name to the user each one whose body, or the design its `## Design` section links, cites an old ID.** `git grep` sees neither. For each, show the user the new wording, get their yes, then replace the text with its Replace row of `track-work`. For a published spec, keep its `## Review` section and post a short comment on what changed and why.

Done when every listed ID has a new number, `git grep -n --untracked '<old ID>'` finds no citation of it, and each open work item whose body or design cites it has the new ID, or the user declined the change. Then go back to the run-the-script step.

## Checklist

- [ ] The result came from `scripts/check-record-ids.sh` run as written, by you or by the user.
- [ ] The last run exited 0 with no output, or the user has the "cannot compare" or "No target branch" line.
- [ ] Each renumbered record was added on this branch or slice, and took its number from `scripts/next-id.sh`.
- [ ] `git grep -n --untracked '<old ID>'` finds no citation of a renumbered record's old ID.
- [ ] Each open work item whose body or design cited a renumbered record's old ID was changed after the user's yes, or the user declined.
