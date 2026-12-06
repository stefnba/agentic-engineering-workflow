# Skill mechanics

What changes when the document is a skill. Everything about the writing itself is in `references/steer.md`; this file covers packaging.

If the host platform or a plugin imposes packaging constraints, read its current authoring documentation alongside this file. Platform documentation owns runtime-specific details such as skill loading, paths, and compatibility rules.

## Anatomy

```text
skill-name/
├── SKILL.md            # frontmatter + body
├── references/         # disclosed reference, loaded on demand
├── scripts/            # executable steps, run without loading
└── templates/          # files copied or filled into the output
```

Loading tiers: the description is always in context; the body loads when the skill triggers (keep it under ~500 lines); everything else loads only when pointed to.

**Write no `$` followed by a digit in a `SKILL.md`, such as the `$1` of `awk '{print $1}'`.** Claude Code replaces it with a word of the skill's arguments when the skill is invoked with arguments, so the command arrives broken. In awk, `$NF` reads the last field and arrives unchanged; any other command goes into `scripts/`.

## Choose a skill role and structure its body accordingly

Before drafting a skill, classify it as either a **reference skill** or a **task skill**. Read [skill roles and structures](skill-roles-and-structures.md) for the required body shape. Do not make a hybrid by default: split unrelated standing guidance and procedures into separate skills. A task skill may point to narrowly scoped reference material that its procedure needs.

## Bundled files

Route each file by how the agent consumes it:

- Read into context for knowledge → `references/`
- Copied or filled into the output → `templates/`
- Executed without loading → `scripts/`
- Imitated but never copied → an example: inline in SKILL.md when short, a reference file when long or numerous (`steer.md`, Templates and examples, applies)

**Name no file, directory, member, product or domain term of a real repository in any skill file**, tests and references included. A skill set is installed into other repositories, where such a name points at nothing and reads as an instruction to find it. Describe a fixture by its shape ("a package of about 2,000 lines and a 6,000-word explainer about it") or invent one (`example_app/`).

Internal structure follows the same split:

- **Reference files open with one or two lines** stating what the file covers — enough for the agent to confirm it opened the right one. The _when to read it_ condition lives in the SKILL.md pointer; don't repeat it here. Body is plain markdown; fence only blocks meant to be reproduced character-for-character.
- **Template files carry no preamble.** Anything in the file can land verbatim in the deliverable, so an explanatory intro leaks into the output. Ship a bare scaffold with placeholder markers (`{{CLIENT_NAME}}`); usage instructions live next to the SKILL.md pointer, and slot-level guidance rides in comment syntax per `steer.md`, Templates and examples.

## Path conventions

**Give the skill a `## Path conventions` section after its opening paragraph, with one bullet for each kind of path the skill uses and no other.** An agent started in a subfolder resolves a bare repository path from its current directory. A skill that uses none of these kinds gets no section.

```markdown
## Path conventions

- `templates/` and `references/` paths are relative to this skill's folder, the folder holding this file.
- `docs/workflow/` paths, and every path in `docs/workflow/areas.md`, start at the repository root, `git rev-parse --show-toplevel`, not the current directory.
- A path written into a subagent's brief is absolute, because a subagent may resolve a relative one from its own current directory.
```

| The skill | Bullet to include |
| --- | --- |
| Reads a bundled file | The bundled-folder bullet, naming only the bundled folders the skill has |
| Reads or writes files of the repository it runs in | The repository-root bullet, naming only the folders it reads or writes |
| Hands a path to a subagent | The subagent bullet |

**With the section in place, write each path bare in the body:** `templates/report.md`, not "`templates/report.md` in this skill's folder". The rule then sits in one place.

**Name each repository folder in the repository-root bullet.** "Every other path is relative to the repository root" also moves to the root a path the user gives, and the read of a file that an app's folder and the root both have, such as a manifest.

**Write a knowledge doc's path as "the docs folder in your area's row of `docs/workflow/areas.md`", never as a fixed `docs/` path.** In a monorepo of independent apps that folder is the app's own, such as `apps/rca/docs/`, and a fixed root path sends the record to the wrong folder.

**Call a folder of the repository by a name no bundled folder has.** In a test, Codex was told to write into the repository's `templates/` and wrote into the skill's folder, because the skill bundled a `templates/`.

**Put a rule about which area or folder to use in a step, not in Path conventions.** Finding the area is an action; "Procedures several skills share" says where it goes.

## Procedures several skills share

**When several skills need the same procedure, such as finding the area, put it in one skill and have each of the others run that skill, as the first action of the step that first needs it.** A copy in each skill drifts from the others, and a rule in a top section such as Path conventions went unread after compaction in a test.

**Move a procedure into a skill of its own only when it has a branch, a stop or a result to hand back.** A rule of one sentence, such as a Path conventions bullet, stays in each skill that needs it: a call loads a whole file to replace one line.

**Keep the call in each caller as one line that names the skill and what the caller passes in.** The called skill says what it gives back, so the caller's next line can use it.

**Give the called skill no `disable-model-invocation` flag.** Claude Code refuses an agent's call to a flagged skill, so every caller would stop at its first step.

## The description

The description is the skill's top-level pointer and its only triggering mechanism — `steer.md`, Pointers decide reachability, applies in full, plus:

- Put _all_ "when to use" information here, none in the body. The body should assume the skill has already fired.
- Describe triggering conditions and symptoms only — never summarize the skill's workflow. A description that sketches the process gets followed _instead of_ the body; the body becomes documentation the agent skips.
- Agents under-trigger skills. Be a little pushy: name concrete user phrasings, symptoms, and file types, "even if they don't explicitly say X".
- Third person, under 1024 characters, and technology-agnostic unless the skill itself is technology-specific.

Example shapes:

```yaml
# Bad — summarizes workflow; agent may follow this and skip the body
description: Use for TDD — write test first, watch it fail, write minimal code

# Bad — too abstract to ever fire
description: For async testing

# Good — conditions and symptoms only
description: Use when tests have race conditions, timing dependencies, or pass/fail inconsistently
```

## Naming

**Verb-first, active, named for what you do or the core insight:** `condition-based-waiting` beats `async-test-helpers`; `creating-skills` beats `skill-creation`. Letters, numbers, hyphens only.

**Refinements**: when the verb acts on one artifact, name both (`review-changes`, not `review`) so sibling skills stay distinguishable; a caretaker skill takes the name of the artifact or state it owns (`changelog`) — a verb there would misdescribe a skill that answers as often as it acts.

**Citing a skill in prose**: the bare backticked name everywhere, whether the agent invokes the skill or the text tells the human to. The form a human types differs per harness, `/name` in Claude Code and `$name` in Codex, so a skill writes neither. The sentence marks a hand-back to the human: "ask the user to run `setup-workflow`".

## Structuring multi-domain skills

When one skill covers several variants (cloud providers, frameworks), keep the workflow and the selection logic in SKILL.md and give each variant its own reference file, so the agent reads only the branch it's on:

```text
cloud-deploy/
├── SKILL.md            # workflow + which reference to read when
└── references/
    ├── aws.md
    ├── gcp.md
    └── azure.md
```

## Cross-referencing other skills

Name the skill and mark whether it's required ("REQUIRED: use skill-x for the deploy step"). Don't paste its content — that duplicates a source of truth — and don't use force-loading link syntax that pulls the whole file into context before it's needed.
