# Architecture

Built from commit `e68e2f8`.

A set of agent skills, each one folder of Markdown under `skills/`, that an agent reads and follows inside another repository. The skills that exist set up a repository's workflow facts and write its knowledge docs. No skill shapes, implements, reviews or ships work yet. Each skill writes only its own files, and a skill hands work to another skill by name.

## Parts

```mermaid
flowchart LR
  setup[setup-workflow] -. names as next step .-> describe[describe-project]
  describe --> arch[write-architecture]
  describe --> interview[interview-me]
  describe --> project[update-project]
  describe --> glossary[update-glossary]
  describe --> decision[record-decision]
  describe --> undecided[update-undecided]
  describe --> readme
  setup --> facts[(docs/workflow/ and docs/conventions/)]
  setup --> github[(GitHub labels)]
  arch --> knowledge[(knowledge docs in docs/)]
  project --> knowledge
  glossary --> knowledge
  decision --> knowledge
  undecided --> knowledge
  research[research] --> reports[(docs/research/)]
  readme[write-repo-readme] --> root[(root README)]
```

| Part                 | Owns                                                                                                                                              | Backed by | Cite                                              |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | --------- | ------------------------------------------------- |
| `setup-workflow`     | `docs/workflow/`, missing files in `docs/conventions/`, the workflow block in `AGENTS.md`, the import line in `CLAUDE.md`, and the tracker labels | D-0001    | `[skills/setup-workflow/SKILL.md:Guardrails]`     |
| `describe-project`   | The order in which the knowledge docs get written; it writes no doc itself                                                                        | no record | `[skills/describe-project/SKILL.md:Guardrails]`   |
| `interview-me`       | A summary that marks each point decided, assumed or open; it writes no file                                                                       | no record | `[skills/interview-me/SKILL.md:Guardrails]`       |
| `update-project`     | `docs/PROJECT.md`                                                                                                                                 | no record | `[skills/update-project/SKILL.md:Guardrails]`     |
| `write-architecture` | `docs/ARCHITECTURE.md`, and the candidate decisions and terms it finds in code                                                                    | no record | `[skills/write-architecture/SKILL.md:Guardrails]` |
| `update-glossary`    | `docs/GLOSSARY.md`                                                                                                                                | no record | `[skills/update-glossary/SKILL.md:Guardrails]`    |
| `record-decision`    | The decision records in `docs/decisions/`, and the bar a decision must pass to get one                                                            | no record | `[skills/record-decision/SKILL.md:Guardrails]`    |
| `update-undecided`   | `docs/UNDECIDED.md`; the skill is marked experimental                                                                                             | no record | `[skills/update-undecided/SKILL.md:Guardrails]`   |
| `research`           | The reports in `docs/research/`                                                                                                                   | no record | `[skills/research/SKILL.md:Guardrails]`           |
| `write-repo-readme`  | The root README                                                                                                                                   | no record | `[skills/write-repo-readme/SKILL.md:Guardrails]`  |
| `writing`            | The rules for Markdown that steers or explains; it writes no file itself                                                                          | no record | `[skills/writing/SKILL.md:Writing]`               |

In this repository, `.agents/skills/<name>` links to `skills/<name>`, and `.claude/skills` links to `.agents/skills`, so both harnesses load the same folder. `[AGENTS.md:Guardrails]`

## How a request flows

The example is the first description of a repository that already has code.

1. `setup-workflow` ends its report by naming `describe-project` as the next step when `docs/PROJECT.md` is missing. `[skills/setup-workflow/SKILL.md:9. Report]`
2. `describe-project` reads the docs that exist and checks whether the repository has code. `[skills/describe-project/SKILL.md:1. Read what exists]`
3. Because there is code, it runs `write-architecture`, which writes `docs/ARCHITECTURE.md` and returns candidate decisions and terms. `[skills/describe-project/SKILL.md:2. Gather candidates]`
4. It runs `interview-me`, which asks the user in rounds and ends in a summary the user confirms. `[skills/describe-project/SKILL.md:3. Interview the user]`
5. It hands the confirmed points to `update-project`, `update-glossary` and `record-decision`, the open points to `update-undecided`, and the written files to `write-repo-readme`. `[skills/describe-project/SKILL.md:4. Write the docs]`
6. A subagent reads only the written files and restates them, and each gap goes back to the skill that writes the file. `[skills/describe-project/SKILL.md:5. Check with a fresh reader]`

## Data and external systems

The only store is the set of files the skills write into the repository they run in. The table lists each one.

| Artifact                                                          | Holds                                                                       | Written by                          | Read by                                                                     | Cite                                                                      |
| ----------------------------------------------------------------- | --------------------------------------------------------------------------- | ----------------------------------- | --------------------------------------------------------------------------- | ------------------------------------------------------------------------- |
| `docs/workflow/git.md`, `areas.md`, `tracker.md`, `models.md`     | The facts workflow skills read: branches, areas and checks, tracker, models | `setup-workflow`                    | `describe-project`, for `tracker.md`; no other skill that exists reads them | `[skills/setup-workflow/SKILL.md:4. Write docs/workflow/]`                |
| `docs/conventions/git.md`, `naming.md`                            | The repository's own git and naming rules                                   | `setup-workflow`, only when missing | no skill; the workflow block in `AGENTS.md` names them                      | `[skills/setup-workflow/SKILL.md:5. Seed docs/conventions/]`              |
| The workflow block in `AGENTS.md`, the import line in `CLAUDE.md` | Which file to read before which kind of work                                | `setup-workflow`                    | the harness                                                                 | `[skills/setup-workflow/SKILL.md:6. Point the instruction files to them]` |
| `docs/PROJECT.md`                                                 | What the project is, its users, use cases, constraints and non-goals        | `update-project`                    | `describe-project`, `interview-me`                                          | `[skills/update-project/SKILL.md:Guardrails]`                             |
| `docs/ARCHITECTURE.md`                                            | The current shape of the system, each claim with a cite                     | `write-architecture`                | `interview-me`                                                              | `[skills/write-architecture/SKILL.md:Guardrails]`                         |
| `docs/GLOSSARY.md`                                                | One meaning per domain term                                                 | `update-glossary`                   | `interview-me`, `write-architecture`                                        | `[skills/update-glossary/SKILL.md:Guardrails]`                            |
| `docs/decisions/NNNN-slug.md`                                     | One decision that passed the bar, with its status                           | `record-decision`                   | `interview-me`, `write-architecture`                                        | `[skills/record-decision/SKILL.md:3. Write the record]`                   |
| `docs/UNDECIDED.md`                                               | Each open question and each working assumption, and nothing settled         | `update-undecided`                  | `describe-project`                                                          | `[skills/update-undecided/SKILL.md:Guardrails]`                           |
| `docs/research/NNNN-slug.md`                                      | The sourced answer to one question about outside facts                      | `research`                          | `research`, before a new report                                             | `[skills/research/SKILL.md:1. Look for an existing report]`               |
| The root README                                                   | What the repository is, how to run it and where to go next                  | `write-repo-readme`                 | `describe-project`                                                          | `[skills/write-repo-readme/SKILL.md:Guardrails]`                          |

GitHub is the one outside system. `setup-workflow` reads the repository, its issue types and its branch protection through `gh`, and creates the tracker labels. `[skills/setup-workflow/SKILL.md:2. Read the repository]`, `[skills/setup-workflow/SKILL.md:7. Create the tracker labels]`

## Shared code

- Questions to the user: `interview-me` owns the rounds and the summary, and `describe-project` runs it. `[skills/describe-project/SKILL.md:3. Interview the user]`
- The bar for a decision record: `record-decision` owns it, and `interview-me` only tags candidates. `[skills/interview-me/SKILL.md:4. Hand back the summary]`
- Templates and references: each skill keeps its own in its folder, and paths to them are relative to that folder. `[skills/setup-workflow/SKILL.md:Path conventions]`

## Invariants

- Prettier never rewrites a file in a skill's `templates/` folder. `[.prettierignore:skills/*/templates/]`
