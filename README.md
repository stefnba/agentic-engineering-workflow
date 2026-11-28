# Agentic Engineering Workflow

Agent skills for one engineering loop: shape work, implement, review and ship. A skill is a folder you install into your own repository, and each one runs under both Claude Code and Codex.

Status: version 2 is in design and not ready for use. The skills for implementing, reviewing and shipping do not exist yet, and the way to install a skill is still to come.

## Skills

Each skill is one folder under `skills/`.

| Skill                                                    | What it does                                                                                                                      |
| -------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| [`setup-workflow`](skills/setup-workflow/SKILL.md)       | Records a repository's target branch, check commands, tracker labels and models in `docs/workflow/`, for the other skills to read |
| [`writing`](skills/writing/SKILL.md)                     | Rules for Markdown that steers an agent or explains something to a reader                                                         |
| [`update-undecided`](skills/update-undecided/SKILL.md)   | Experimental. Keeps open questions and working assumptions in `docs/UNDECIDED.md`, and removes each one when it is decided        |
| [`write-repo-readme`](skills/write-repo-readme/SKILL.md) | Decides what a root README contains, and runs every command before showing it                                                     |

## Work on this repository

To use a skill in this repository, link it from the repository root:

```bash
ln -s ../../skills/<name> .agents/skills/<name>
```

`.claude/skills` points to `.agents/skills`, so Claude Code and Codex both see the link. [`AGENTS.md`](AGENTS.md) holds the rules for changing a skill.

## More

These are working drafts, not settled decisions.

- [`docs/PROJECT.md`](docs/PROJECT.md): what the product is, who it is for and what it leaves out.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): the skills that exist, and the files each one writes and reads.
- [`docs/UNDECIDED.md`](docs/UNDECIDED.md): the open questions and working assumptions of the design.
- [`docs/research/`](docs/research/): facts about how reference projects solve the same problems.
