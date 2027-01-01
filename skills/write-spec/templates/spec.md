<!-- Keep every section and delete these comments as you fill. Write "None." in a section with nothing to say. The spec holds what to build and why: name no file path, and leave how a slice is built to its build, except for a structure choice the user settled when there is no `design.md`, which goes into Constraints. Open questions reads "None." in a published spec.

The running example is invented: bookkeepers export a month's invoices as a CSV file. -->

# {{TITLE}}

<!-- The title of the work item, in a few words that name what it delivers. At publish it becomes the title of the work item's entry in the tracker and stays out of the body.

Example: Export a month's invoices as CSV -->

## Intent

<!-- The problem and the outcome wanted, in a few sentences: who has the problem, what it costs them, and what they can do once the work item ships.
For a bug, state what is observed with the error text as it appears, the steps that reproduce it, and what is expected.
For a change to behaviour that exists, state the current behaviour beside the wanted one.

Example: Bookkeepers copy each invoice by hand from the invoice list into a spreadsheet at the end of the month, about two hours a month. They want to download a month's invoices as one file that their spreadsheet opens. -->

{{INTENT}}

## Non-goals

<!-- What this work item leaves out, one line each, with the reason. A question the user parked without an answer goes here when the work does not need it. A line that neither the user stated nor a cited project doc gives ends with `(not confirmed by the user)` until the user answers it.

Example:
- Export as PDF or Excel: the bookkeepers asked for CSV only.
- Export of more than one month at once: one month covers the monthly close. (not confirmed by the user) -->

- {{WHAT_IS_LEFT_OUT}}: {{REASON}}

## Constraints

<!-- What binds the build, one line each, with its reason. Two kinds of line go here: what is given from outside, such as a platform, a law or code other work depends on, and each choice made during shaping, technical or not, that `design.md` does not hold. A behaviour or interface the work must leave as it is goes here too, with who relies on it. A constraint that binds one slice only goes here too. A choice that has a decision record cites its ID and does not repeat the record. A line that neither the user stated nor a cited project doc gives ends with `(not confirmed by the user)` until the user answers it.

Example:
- Fields are separated by semicolons, because the bookkeepers' spreadsheet reads a comma as the decimal mark.
- Amounts are read from the ledger only, because D-0007 makes the ledger the one source of amounts.
- The invoice list keeps its columns and their names, because the monthly accounting import reads them.
- Dates are written as day, month, year, because the bookkeepers work in German. (not confirmed by the user) -->

- {{CONSTRAINT}}, because {{REASON}}

## Stories

<!-- One story per behaviour a user sees, as one sentence that names who does what. Beneath it, its acceptance criteria: each states a result someone can observe and names a check that fails when this result is missing, which is a test, a command, or a look at the screen by the agent or the user. Where it applies, give the result for empty, invalid and failing input as criteria of their own.
Number the criteria through the whole spec, AC-1, AC-2 and on, never per story.
What the work must do without a user seeing it is a requirement: write it as a story is written, with its criteria beneath, beside the stories.

Example:
**A bookkeeper downloads the invoices of one month as a CSV file.**

- AC-1: The file of a month with invoices holds one row per invoice, with its number, date, customer and gross amount. Check: a test that exports a seeded month.
- AC-2: The file of a month without invoices holds the header row only. Check: a test.
- AC-3: The Export button sits beside the month picker on the invoice list. Check: a look at the screen by the user.

**A bookkeeper limits the file to one customer.**

- AC-4: With a customer picked, the file holds that customer's invoices of the month and no others. Check: a test.

**Requirement: the file never holds another tenant's invoices.**

- AC-5: With two tenants seeded, each tenant's file holds only its own invoices. Check: a test. -->

**{{STORY_OR_REQUIREMENT}}**

- AC-{{N}}: {{OBSERVABLE_RESULT}}. Check: {{CHECK}}.

## Slices

<!-- One line per slice. Its slots: the name, the IDs of the criteria it delivers, the reason for its cut, what it needs to exist first, and its flags.
Cut: the criterion a join with a neighbouring slice would break, which is vertical, working, fitting or revertable. For a cut the user asked for that no criterion gives, write "asked by the user". A spec with one slice has no cut: write "none, one slice".
Needs: the name of each slice that must land first, or "nothing".
Flags: a few words that say why the slice cannot be vertical, working, fitting or revertable as the `slice-rule` skill asks, or "none". That skill lists the cases that get one.

Example:
- **Export a month as CSV**: AC-1, AC-2, AC-3, AC-5. Cut: fitting, because with the customer filter the change no longer fits one review. Needs: nothing. Flags: none.
- **Limit the export to one customer**: AC-4. Cut: fitting, for the same reason. Needs: Export a month as CSV. Flags: none. -->

- **{{SLICE_NAME}}**: {{CRITERION_IDS}}. Cut: {{REASON_FOR_THE_CUT}}. Needs: {{SLICES_NEEDED_FIRST}}. Flags: {{FLAGS}}.

## Open questions

<!-- One line per question not settled yet, with whether it blocks. A question blocks when its answer can change a story, an acceptance criterion or a constraint, so it must be answered before the slices are confirmed. Keep the line about unconfirmed slices until the user confirms them.

Example:
- Does the bookkeepers' spreadsheet need a byte order mark to open the file correctly? Blocks: yes, the answer adds a criterion to the first story.
- Will the bookkeepers later want a whole year in one file? Blocks: no. -->

- {{QUESTION}}? Blocks: {{YES_OR_NO}}.
- Slices not confirmed by the user. Blocks: yes.
