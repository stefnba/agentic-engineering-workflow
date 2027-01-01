# Agentic Engineering Workflow

Agent skills for one engineering loop: shape work, implement, review and ship. A skill is a folder you install into your own repository, and each one runs under both Claude Code and Codex. Its main references are [Matt Pocock's skills](https://github.com/mattpocock/skills) and the [Elephant Goldfish Model](https://github.com/google/elephant-goldfish-model).

Status: version 2 is being tested and not ready for use. The skills for the whole loop exist, but none has been through a full work item. The install command below is for trying it out and may change.

## Try it in a repository

You need a GitHub repository and the `gh` CLI, logged in. From the repository root:

```bash
npx skills add https://github.com/stefnba/agentic-engineering-workflow/tree/v2 --skill '*' -a claude-code -a codex -p -y
```

Commit the installed files, then run `/setup-workflow` in Claude Code or `$setup-workflow` in Codex.

To take in later changes, including new skills:

```bash
npx skills update -p -y --discover
```

An update overwrites a skill you edited when that skill also changed here.

## Skills

Each skill is one folder under `skills/`.

| Skill | What it does |
| --- | --- |
| [`setup-workflow`](skills/setup-workflow/SKILL.md) | Records a repository's target branch, check commands, tracker labels and the model for each kind of work in `docs/workflow/`, for the other skills to read |
| [`describe-project`](skills/describe-project/SKILL.md) | Writes a project's knowledge docs in `docs/`, new or from existing code, by running the skills below, after an interview you start |
| [`interview-me`](skills/interview-me/SKILL.md) | Runs only when you start it. Questions you until every point is marked decided, assumed or open, and writes nothing |
| [`add-backlog`](skills/add-backlog/SKILL.md) | Runs only when you start it. Notes an idea as a work item, after checking whether an open one already covers it |
| [`triage-backlog`](skills/triage-backlog/SKILL.md) | Recommends one work item from the backlog, checked against the code, and changes nothing |
| [`write-spec`](skills/write-spec/SKILL.md) | Runs only when you start it. Drafts a work item's spec with you and cuts it into slices |
| [`write-design`](skills/write-design/SKILL.md) | Settles a work item's open choices about structure, names and API shape with you, one at a time and each with an example |
| [`review-design`](skills/review-design/SKILL.md) | Has one fresh subagent attack the design and another check its findings, then makes the clear fixes and asks you about the rest |
| [`review-spec`](skills/review-spec/SKILL.md) | Runs only when you start it. Has one fresh subagent per angle review the spec draft and another check their findings, then makes the clear fixes and those you accept |
| [`publish-spec`](skills/publish-spec/SKILL.md) | Runs only when you start it, which approves the spec. Moves the draft to the GitHub issue, attaches the design to it, and creates a ticket per slice when there is more than one |
| [`prototype`](skills/prototype/SKILL.md) | Answers one question that talking cannot settle, with variants to try on a branch that is never merged |
| [`implement`](skills/implement/SKILL.md) | Builds a work item or slice with its tests, has it reviewed, and hands you a pull request ready for review |
| [`review-code`](skills/review-code/SKILL.md) | Has one fresh subagent per angle compare a change with its spec, and reports what it found |
| [`ship`](skills/ship/SKILL.md) | Runs only when you start it, which approves the merge. Merges the pull request, closes its issue and cleans up |
| [`coding-principles`](skills/coding-principles/SKILL.md) | Rules for a code change and for reporting what was verified |
| [`slice-rule`](skills/slice-rule/SKILL.md) | Holds the rule for cutting work into slices, for the other skills |
| [`update-project`](skills/update-project/SKILL.md) | Keeps `docs/PROJECT.md`: problem, users, use cases, constraints, non-goals and roadmap |
| [`write-architecture`](skills/write-architecture/SKILL.md) | Writes `docs/ARCHITECTURE.md` from the code, each claim citing the code that shows it |
| [`update-glossary`](skills/update-glossary/SKILL.md) | Keeps `docs/GLOSSARY.md`, one meaning per term |
| [`record-decision`](skills/record-decision/SKILL.md) | Writes a decision record in `docs/decisions/` for a choice that meets its bar |
| [`check-record-ids`](skills/check-record-ids/SKILL.md) | Finds a decision, use case, question or assumption ID that two branches both took, before the pull request is marked ready and before the merge |
| [`track-work`](skills/track-work/SKILL.md) | Holds the commands that create, list, claim and close work items on GitHub, and a script that prints the status of one or all of them; the other skills run it |
| [`find-area`](skills/find-area/SKILL.md) | Names the area a piece of work belongs to and that area's docs folder, from the rows of `docs/workflow/areas.md`; the skills above run it before they read or write a project doc |
| [`update-undecided`](skills/update-undecided/SKILL.md) | Experimental. Keeps open questions and working assumptions in `docs/UNDECIDED.md`, and removes each one when it is decided |
| [`research`](skills/research/SKILL.md) | Answers one question about outside facts in a report in `docs/research/`, each finding checked against its source |
| [`write-readme`](skills/write-readme/SKILL.md) | Decides what the root README and each app's README contain, and runs every command before showing it |
| [`write-handover`](skills/write-handover/SKILL.md) | Side tool, runs only when you start it. Writes a git-ignored file that lets a new session continue the work, with what was seen kept apart from this session's conclusions |
| [`writing`](skills/writing/SKILL.md) | Side tool. Rules for Markdown that steers an agent or explains something to a reader |

## Work on this repository

To use a skill in this repository, link it from the repository root:

```bash
ln -s ../../skills/<name> .agents/skills/<name>
```

`.claude/skills` points to `.agents/skills`, so Claude Code and Codex both see the link. [`AGENTS.md`](AGENTS.md) holds the rules for changing a skill.

## More

- [`docs/walkthrough.md`](docs/walkthrough.md): how the workflow and each stage works.
- [`docs/PROJECT.md`](docs/PROJECT.md): what the product is, who it is for and what it leaves out.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): the skills that exist, and the files each one writes and reads.
- [`docs/GLOSSARY.md`](docs/GLOSSARY.md): the terms the skills and docs use, one meaning each.
- [`docs/decisions/`](docs/decisions/): the decisions that are settled, one record each.
- [`docs/UNDECIDED.md`](docs/UNDECIDED.md): the open questions and working assumptions.
- [`docs/research/`](docs/research/): sourced answers to questions about outside facts, such as how the reference repositories solve the same problems.
