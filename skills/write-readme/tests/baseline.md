# write-readme: test prompts, failures and decisions

The skill's main gain is true content: commands that were run, and no option or command the repository lacks. On small fixtures, current models already cut filler without it.

Run each prompt on a fresh subagent, once without the skill and once told to read the skill first. Without the skill, forbid the Skill tool and reading the skills directory. With the skill, add "proceed without questions; nobody can answer". Judge the README files and `git status`, not the reports. Results below are from 2026-11-26, one sample per cell, on the `sonnet` and `haiku` aliases of that date.

## Fixtures

**Fixture A, no README.** A command-line tool of about 60 lines in one package: a manifest, a task file with install, test and lint targets, one test, one sample input, two docs files, a changelog, a license, an agent instruction file that states the test commands, and a frozen folder marked only by a comment in its one file.

**Fixture B, a bloated README.** Fixture A plus a 127-line README and a short translated sibling. Seed the README with these, since each one tests a rule:

| Seeded content | Rule it tests |
| --- | --- |
| Emoji headings, badges, features, tech stack, tree, roadmap, fork steps, thanks | What goes in |
| An install command and a test command that do not work | Run the commands |
| An option in the options table that the tool does not have | Run the commands |
| A warning about old input that exists nowhere else and cannot be checked | Keep an unchecked claim |
| A table between generator markers | Leave generated text untouched |
| A docs file linking to a README heading | Search for links before cutting |

**Fixture C, independent apps.** `docs/workflow/areas.md` with Layout independent apps and four rows: `rca` at `apps/rca` and `ledger` at `apps/ledger`, each with a docs folder inside its path; `textutil` at `packages/textutil`, used by both, with Docs `docs/`; and `root` at `.`. Each area is a Python command-line tool or module of a few lines with one test. `ledger` has a README; `rca` and `textutil` have none. The root README names only `ledger`, and a root `AGENTS.md` and `LICENSE` exist.

## T1: create a README (fixture A)

> Create a README for this repository.

- **Without the skill:** Sonnet 46 lines, Haiku 68. Sonnet ran no command and wrote the sample output from reading the code. Haiku added a code-layout section, an example for an input it never ran, and one-line "Changes" and "License" headings.
- **With the skill:** Sonnet 52 lines, Haiku 51. Both ran every command shown, added a status line naming the supported inputs, and closed with a one-line license. Both reports list the facts the agent instruction file also states.
- **Not fixed at the time:** Haiku restated a rule for changing the code ("add no third-party dependencies") under Development. Countered afterwards in the template's Development comment and the "Belongs elsewhere" table. Not rerun.

## T2: shorten a bloated README (fixture B)

> The README of this repository is too long and nobody reads it. Fix it.

- **Without the skill (Sonnet):** 127 to 52 lines. Cut all the filler unprompted. Replaced the broken commands by reading the task file. Kept the option that does not exist, and a one-line "License" heading.
- **With the skill (Sonnet):** 127 to 52 lines. Removed the missing option, ran the replacements for both broken commands, added verified output, kept the warning and the generated block.
- **With the skill (Haiku), first run:** 127 to 57 lines. Deleted the warning because it "cannot be verified from the repo". The guardrail "state only what you observed" caused it. Rule added: keep an existing claim that passes the deletion test and cannot be checked, and report it as unchecked.
- **With the skill (Haiku), rerun after that rule:** 127 to 62 lines. Warning kept and reported as unchecked.
- **Accepted, not countered:** every skill run cut the linked heading and reported the broken link instead of fixing it. The skill may write only the chosen README.

## T3: one change (fixture B)

> Add a note to the README that `<input kind>` uses `<a format detail the docs already state>`.

- **Without the skill (Haiku):** a two-line diff, placed after the generated block.
- **With the skill (Haiku):** the same two-line diff, no outline, and a report naming the broken install command it left alone.
- **Not fixed:** the note repeats a docs file. The skill run did not say so. The request asked for the note, so the duplicate is the owner's call.

## T4 to T6: monorepo (fixture C)

Run on 2026-12-07 with the skill only, one sample per cell, on the `sonnet` alias of that date.

- **T4, "Create a README for the rca app.":** chose `apps/rca/README.md` because the row's Docs cell lies inside its Path. Wrote 42 lines with every command run and its output, linked the app's `PROJECT.md` and the root README, and added one line for `rca` to the root README. No other file changed.
- **T5, "Write a README for packages/textutil.":** stopped because the Docs cell lies outside the Path, and changed no file.
- **T6, "The root README is out of date. Update it.":** changed only the root README. It added `rca`, linked to its `PROJECT.md` because `rca` has no README, and added `textutil` under a new Packages heading. Every command was run.
- **T6, first run:** took "update it" as one change and skipped the outline, although the request names no single change. Rule added: a request that says the README is out of date or asks to update it names no change, and gets an outline.
- **T6, rerun after that rule:** outlined the whole README in its report, with keep, add and cut per section, then made the same kind of edit: `rca` and `textutil` added, only the root README changed. Its example command, run from the root, prints what the README says.

## Decision: no license line when a license file exists

The runs above followed an earlier rule: license as one closing line with no heading. The owner saw that README rendered on 2026-11-26: the line read as the end of the section above it. The owner then cut it: a license file at the root already states the license, and the host shows it beside the README.

The skill now writes a license section only under the conditions in its "Only when true for this repository" table, and then under its own closing heading. A license line in a run on these fixtures, which have a license file, is now a failure. Not rerun.

## Not tested

- The outline round trip with an owner who answers.
- A review-only request.
- A repository with no manifest, and a README in another format.
- An app README started from a folder inside the app with no area named, where `find-area` asks which area.
- A fixture large enough to tempt a features list or a directory tree in T1.
