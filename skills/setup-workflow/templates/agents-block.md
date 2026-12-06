<!-- Fill every slot; delete these comments as you fill. Keep the two marker lines, workflow:start and workflow:end.
Under Workflow, keep one docs/conventions/ line per file in that folder after the seed step, each with
the work it covers, and delete a line whose file does not exist. Example for another file:
- `docs/conventions/testing.md` before writing a test. -->

<!-- workflow:start -->

## Workflow

Read these before the work they cover:

- `docs/workflow/git.md` before creating a branch or a worktree for a work item.
- `docs/workflow/areas.md` before running checks or opening a pull request.
- `docs/workflow/tracker.md` before creating, claiming or closing a work item.
- `docs/workflow/models.md` before spawning a subagent.
- `docs/conventions/git.md` before any commit or pull request.
- `docs/conventions/naming.md` before naming a new file or folder.

Merge a pull request only after the user approves that merge.

<!-- Copy the Project docs section as it stands, every line, even for a doc that does not exist yet.
The set is fixed by the workflow, and each line tells an agent how settled its doc is. -->

## Project docs

Settled means the user confirmed it. Change a settled file only through the skill that writes it. When `docs/PROJECT.md` is missing, the project is not described yet: ask the user, and suggest running `describe-project`.

- `docs/PROJECT.md`: settled. Read it before proposing a work item or changing scope.
- `docs/GLOSSARY.md`: settled. Read it before writing a doc or naming anything, and use its terms in place of the words in their Avoid lists.
- `docs/decisions/`: an Accepted record is settled, a Proposed one is not. Read the records before changing what one covers.
- `docs/UNDECIDED.md`: open questions and working assumptions. Read it before building on a choice; build on an open question only after the user decides it.
- `docs/ARCHITECTURE.md`: true to the commit it names. Read it to find where something lives, and before changing how the code is structured.
- `docs/research/`: sourced reports on outside facts, evidence rather than decisions. Read the report on a topic before researching it again.

<!-- Copy the Answers section as it stands. -->

## Answers

- **Follow the first mention of an id in each reply with what it is about, in at most seven words:** `<id> (<what it is about>)`. This holds for every id, such as a decision record, an open question, a work item or a number from your own earlier list. The user does not remember what an id stands for.
- **Run the `weigh-options` skill before a reply recommends one of two or more options**, except for the questions of an `interview-me` round. Leaving things as they are counts as an option.
- **When the user questions a claim, check it again with a fresh read or run, and change it only for a fact you can name.** The user's doubt alone is not one.

<!-- workflow:end -->
