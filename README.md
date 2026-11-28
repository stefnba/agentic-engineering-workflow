# Agentic Engineering Workflow

Agent skills for one engineering loop: shape work, implement, review and ship. A skill is a folder you install into your own repository, and each one runs under both Claude Code and Codex.

Status: version 2 is in design and not ready for use. The skills for implementing, reviewing and shipping do not exist yet, and the way to install a skill is still to come.

## Skills

Each skill is one folder under `skills/`.

| Skill                                                      | What it does                                                                                                                                               |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [`setup-workflow`](skills/setup-workflow/SKILL.md)         | Records a repository's target branch, check commands, tracker labels and the model for each kind of work in `docs/workflow/`, for the other skills to read |
| [`describe-project`](skills/describe-project/SKILL.md)     | Writes a project's knowledge docs in `docs/`, new or from existing code, by running the skills below and an interview                                      |
| [`interview-me`](skills/interview-me/SKILL.md)             | Questions the user until every point is marked decided, assumed or open, and writes nothing                                                                |
| [`update-project`](skills/update-project/SKILL.md)         | Keeps `docs/PROJECT.md`: problem, users, use cases, constraints, non-goals and roadmap                                                                     |
| [`write-architecture`](skills/write-architecture/SKILL.md) | Writes `docs/ARCHITECTURE.md` from the code, each claim citing the code that shows it                                                                      |
| [`update-glossary`](skills/update-glossary/SKILL.md)       | Keeps `docs/GLOSSARY.md`, one meaning per term                                                                                                             |
| [`record-decision`](skills/record-decision/SKILL.md)       | Writes a decision record in `docs/decisions/` for a choice that meets its bar                                                                              |
| [`update-undecided`](skills/update-undecided/SKILL.md)     | Experimental. Keeps open questions and working assumptions in `docs/UNDECIDED.md`, and removes each one when it is decided                                 |
| [`research`](skills/research/SKILL.md)                     | Answers one question about outside facts in a report in `docs/research/`, each finding checked against its source                                          |
| [`write-repo-readme`](skills/write-repo-readme/SKILL.md)   | Decides what a root README contains, and runs every command before showing it                                                                              |
| [`writing`](skills/writing/SKILL.md)                       | Side tool. Rules for Markdown that steers an agent or explains something to a reader                                                                       |

## Work on this repository

To use a skill in this repository, link it from the repository root:

```bash
ln -s ../../skills/<name> .agents/skills/<name>
```

`.claude/skills` points to `.agents/skills`, so Claude Code and Codex both see the link. [`AGENTS.md`](AGENTS.md) holds the rules for changing a skill.

## More

- [`docs/PROJECT.md`](docs/PROJECT.md): what the product is, who it is for and what it leaves out.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): the skills that exist, and the files each one writes and reads.
- [`docs/GLOSSARY.md`](docs/GLOSSARY.md): the terms the skills and docs use, one meaning each.
- [`docs/decisions/`](docs/decisions/): the decisions that are settled, one record each.
- [`docs/UNDECIDED.md`](docs/UNDECIDED.md): the open questions and working assumptions.
- [`docs/design-notes.md`](docs/design-notes.md): the owner's working design draft, not settled.
- [`docs/research/`](docs/research/): sourced answers to questions about outside facts, such as how the reference repositories solve the same problems.
