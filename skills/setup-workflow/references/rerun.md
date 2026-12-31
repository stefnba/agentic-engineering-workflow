# Rerun

What a rerun adds to the reading of the repository and to the confirm message, and what it does after writing `docs/workflow/`, when that folder already exists.

## While reading the repository

Read these items after the Install item.

- **Earlier install:** the Layout line and each row of `docs/workflow/areas.md`, its "Not areas" line, and the columns the file lacks compared with `templates/workflow/areas.md`. Then work out the rows again from the folders, manifests and lockfiles, as on a first run, and name each drift: an app with no row, a row whose folder or manifest is gone, a Used by cell that differs from the manifests, a Setup or Checks cell that differs from the repository, a manifest folder, at any depth, that is neither a row nor on the "Not areas" line nor below a folder on it. The file's values are the proposal; a differing value read from a manifest shows beside it.
- **Template gaps:** each `- <Name>:` line that a template in `templates/workflow/` has and the file of the same name in `docs/workflow/` lacks. Match a line by its name. Add no other line: a repository words its paragraphs its own way, and an added one would repeat it.
- **Changed text:** the Type line, or the type labels that replace it, when its text differs from the template's after you apply the changes the template's comments ask for. Name it as a drift with both texts, and propose the template's. Also name the lines `P0` to `P3` of an earlier version as a drift, and propose removing them, because the Priority line replaces them. Count the open issues that carry each of these labels, and propose in the same bullet to copy the label into their Priority field: `P0` → `Urgent`, `P1` → `High`, `P2` → `Medium`, `P3` → `Low`.
- **Merge method:** the line in `docs/workflow/git.md`, when it does not fit the merge methods the repository allows. Name it as a drift.
- **Knowledge docs:** each `PROJECT.md`, `GLOSSARY.md`, `ARCHITECTURE.md`, `UNDECIDED.md`, `decisions/` and `research/` found in a folder other than the docs folder of the row whose path holds it, or outside the root `docs/` when a row names the root. A row's own architecture file, `<Path>/docs/ARCHITECTURE.md`, is in its place, so do not count it. Name each in an `Also found` bullet of the confirm message, with the skill that writes it; that skill moves the doc, because this skill writes no knowledge doc. When the Layout line changes, also name each knowledge doc the new layout keeps out of its folder, such as the root `PROJECT.md` under independent apps, and each record that belongs to one app. Say that a moved record gets a new ID with the area name, and that the old record stays in its folder, marked Superseded and pointing to the new one, so old citations still resolve.

## In the confirm message

**In Settings and in the Areas table, name the value each setting replaces, as `old → new`.**

**Name a drift only where the file's value and the repository's value differ, or for changed text.** Write `Drift — none` when every value matches. The Scope table of `docs/conventions/git.md` is no drift; its question below covers it.

**Give each drift a bullet of its own, after the Areas table, so the user confirms them one by one: one bullet per changed cell of an existing row, and one per new or removed row.** A drift folded into a table row reads as part of a value already proposed.

```markdown
- Drift, `ui` Used by — `web`, `api` in the file; the manifests show `web` only
- Drift, `apps/admin` — has a `package.json` and no row; proposal: a new row `admin`
```

**Name each template gap in the Writes bullet of its file.** A rerun adds every one of them, so the user sees each before the yes and can turn it down.

**Ask about the Scope table of `docs/conventions/git.md` when it is hand-written:** whether to replace its per-area rows with the template's generic row. Give it a numbered question of its own.

**Ask the Models question on a rerun too, with the models in `docs/workflow/models.md` as the proposal.** A newer model may have appeared since the last run.

**In the `AGENTS.md` Writes bullet, say whether the workflow block changes, and name each section that does.** Write `unchanged` when it matches the block between the markers.

## After writing `docs/workflow/`

**When the user confirmed copying the priorities, set the Priority field of each open issue that carries a label `P0` to `P3`, through the `track-work` skill.** Leave an issue that already has a priority as it is. Do this before the step "Ask about existing labels", which can end in deleting these labels. When an issue could not be set, leave its `P0` to `P3` label out of that step's list, and name the issue and the label in the report.
