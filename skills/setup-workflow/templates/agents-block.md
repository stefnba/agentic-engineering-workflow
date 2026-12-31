<!-- Fill every slot; delete these comments as you fill. Keep the two marker lines, workflow:start and workflow:end.
Under Workflow, keep one docs/conventions/ line per file in that folder after the seed step, each with
the work it covers, and delete a line whose file does not exist. Example for another file:
- `docs/conventions/testing.md` before writing a test. -->

<!-- workflow:start -->

## Workflow

Read these before the work they cover:

- `docs/workflow/git.md` before creating a branch or a worktree for a work item.
- `docs/workflow/areas.md` and the `coding-principles` skill before running checks or marking a pull request ready for review.
- `docs/workflow/tracker.md` and the `track-work` skill before creating, claiming or closing a work item.
- `docs/workflow/models.md` before spawning a subagent.
- `docs/conventions/git.md` before any commit or pull request.
- `docs/conventions/naming.md` before naming a new file or folder.

Run the `check-record-ids` skill before marking a pull request ready for review, and again when the user approves the merge.

Merge a pull request only after the user approves that merge.

<!-- Copy the Project docs section as it stands, every line, even for a doc that does not exist yet.
The set is fixed by the workflow, and each line tells an agent how settled its doc is. A repository
with one row has one docs folder, `docs/`, and the section reads the same. -->

## Project docs

Settled means the user confirmed it. Change a settled file only through the skill that writes it.

**Run the `find-area` skill before reading or writing a project doc.** It names your area and that area's docs folder. The files below sit in that folder.

**Read the root `docs/decisions/`, `docs/research/`, `docs/UNDECIDED.md` and, when it exists, `docs/GLOSSARY.md` beside that folder.** When that folder is the root `docs/`, it is the same folder.

**When `PROJECT.md` is missing from that docs folder, the project is not described yet:** ask the user, and suggest running `describe-project`. Skip this check when that folder is the root `docs/` and another row of `docs/workflow/areas.md` names a folder of its own.

- `PROJECT.md`: settled. Read it before proposing a work item or changing scope.
- `GLOSSARY.md`: settled. Read it before writing a doc or naming anything, and use its terms in place of the words in their Avoid lists.
- `decisions/`: an Accepted record is settled, a Proposed one is not. Read the records before changing what one covers.
- `UNDECIDED.md`: open questions and working assumptions. Read it before building on a choice; build on an open question only after the user decides it.
- `ARCHITECTURE.md`: true to the commit it names. Read it to find where something lives, and before changing how the code is structured. When `find-area` also gives a package's own one, treat it the same way for that package.
- `research/`: sourced reports on outside facts, evidence rather than decisions. Read the report on a topic before researching it again.

<!-- Copy the Answers section as it stands. -->

## Answers

- **Follow the first mention of an id in each reply with what it is about, in at most seven words:** `<id> (<what it is about>)`. This holds for every id, such as a decision record, an open question, a work item or a number from your own earlier list. The user does not remember what an id stands for.
- **Check every claim before you state it, by opening the file, running the command or reading the source in this session.** What you remember is not a check.
- **Leave out a claim you could have checked and did not.**
- **End every answer that makes a claim with this line:** `Basis: <what you checked, with the file or command>. Not checked: <each claim you had no means to check, with what would settle it>.`
- **When the user asks for a summary or recap, restate the earlier points without checking them again.**
- **Before you recommend one option, look in the code for a fact that settles the choice, and give that fact as the reason.** A convention the code already follows is such a fact.
- **Give each suggestion together with the problem it fixes: what fails, or who is misled, when things stay as they are.**
- **Leave out a suggestion that fixes no such problem.**
- **When no suggestion is left, say the thing is fine as it is.**
- **Ask for each decision on its own, never for one yes that settles several.**
- **When the user questions a claim, check it again with a fresh read or run, and change it only for a fact you can name.** The user's doubt alone is not one.

<!-- workflow:end -->
