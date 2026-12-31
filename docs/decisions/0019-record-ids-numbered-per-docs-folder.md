---
status: Accepted
date: 2026-12-05
---

# D-0019: Record IDs are numbered per docs folder

## Context

Decisions, use cases, open questions and working assumptions carry IDs that code, work items and other records cite, so a reused number points a citation at the wrong record. With a docs folder per app (D-0017), apps worked in parallel would take the same numbers from one series. The owner settled the design in an interview from 2026-11-30 to 2026-12-05, and tests on 2026-12-05 shaped the lookup. On 2026-12-30 the time of the first check changed from before the pull request to before it is marked ready, because a draft now opens with the first pushed commit.

## Decision

Each docs folder numbers its own records, one series per ID kind. The root keeps bare IDs such as `D-0012`; a record in any other docs folder carries the name of the innermost row whose path holds that folder, such as `D-rca-0003` or `Q-rca-3`. Questions and assumptions keep two series, and a question that becomes an assumption takes the next assumption number and names the old question.

The next number is one above the highest the folder or file has ever held, so a number stays taken after a delete or a move. It is read from the git history of the branch and of the target branch, merges included, plus the files as they stand, and no number is taken until that history is complete.

Two branches can still take one number. The `check-record-ids` skill runs before the pull request is marked ready and again when the user approves the merge, and the later branch renumbers its draft, because a record counts as a draft until it is on the target branch.

This binds step 2 of `skills/record-decision/SKILL.md`, `skills/update-undecided/SKILL.md` and `skills/update-project/SKILL.md`, which take every number from `skills/check-record-ids/SKILL.md`, and the scripts `check-record-ids.sh` and `next-id.sh` in `skills/check-record-ids/scripts/`.

## Alternatives

**One series for the whole repository.** Independent apps are worked in parallel, and one series makes two such branches take the same number. Source: the owner, 2026-12-05.

**A counter file.** In a test in a throwaway repository during the design, two branches each raised the counter to the same number and merged cleanly, so it caught nothing.

**A date and topic in place of a number.** It drops the short ID that records and skills cite. Source: the owner, 2026-12-05.

**The work item's number.** It breaks when one work item settles two decisions. Source: the owner, 2026-12-05.

**The highest number in the folder today.** A deleted or moved record frees its number, and a reused number breaks every citation of it. Source: the owner, 2026-12-05.

**One series for questions and assumptions.** Q-6 and A-6 can both exist, so a question that becomes an assumption needs a new number. Source: the owner, 2026-12-05.

## Consequences

Easier:

- Apps add records in parallel without taking each other's numbers.
- A citation never points at a different record after a delete or a move.

Harder:

- The lookup needs the full history and a reachable `origin`; a shallow clone or a failed fetch stops numbering until the user fixes it.
- The lookup is a script. Tests on 2026-12-05 found that Claude Code in `-p` mode with a tool allowlist refused the earlier one-line command, and agents rebuilt it in shortened forms. The skill still asks the user to allow the script when a shell refuses it.
- A repository whose history holds earlier records in the same folder continues after their highest number: this repository's history holds version 1's records up to `0016`, so its records start at `D-0017`, and `0018` stays unused because its draft was merged into D-0017.
