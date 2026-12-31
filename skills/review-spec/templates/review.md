<!-- One file per angle. Delete these comments as you fill.
Status: "pending", "reviewed, 1 round" (or "2 rounds"), with ", fixes unchecked" at the end when no reviewer read the last fixes, or "skipped by the user".
Spec reviewed: the git hash-object of the draft the last round's reviewer read, or "none".
Spec after fixes: the git hash-object once the user's accepted fixes were in, or "none".
Rounds go below these lines, newest first. Findings are numbered through the round across all angle files, so a file may start at 3.
Evidence: "checked" with a file and line, a command and its result, or the spec lines; or "predicted" with each step to the failure.
Change: the smallest change to the spec. When only the user can choose, each option and the recommended one.
Ruling: "clear" for a fix that needs no answer from the user, then "fixed without asking"; "pending" for one the user rules on, then "fixed", "fixed, <the option the user chose>", "rejected, <the user's reason>" or "withdrawn, <the fact>".
A finding from the check of the fixes ends its heading with "(fix check 1)" or "(fix check 2)".
Dropped: one line per dropped finding with its reason. Leave the line and its list out when nothing was dropped.

## Round 2

No findings.

## Round 1

### 1. Blocker: one export overwrites another

- **What goes wrong:** two bookkeepers export June, and the second file replaces the first
- **Spec:** AC-2, "the file is named after the month"
- **Evidence:** checked, `src/export.ts:41` writes to one shared folder
- **Change:** AC-2 says each export gets its own file
- **Ruling:** fixed

### 4. Concern: the year picker serves no named need

- **What goes wrong:** the picker is built and kept, and nobody in the Intent exports a year
- **Spec:** AC-6, "a year can be picked"
- **Evidence:** checked, the Intent names months only
- **Change:** remove AC-6
- **Ruling:** rejected, the auditor asks for a year each spring

Dropped:

- The button label could be shorter: nit
- The picker offers years without invoices: depends on 4
- The export exposes other tenants' invoices: disproved, `src/invoices.ts:18` filters by tenant -->

# {{ANGLE}}

Status: {{STATUS}}
Spec reviewed: {{HASH_OR_NONE}}
Spec after fixes: {{HASH_OR_NONE}}
