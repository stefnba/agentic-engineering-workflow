# Harness tests: what we ran ourselves

For an agent writing or installing a skill: which behaviour of Claude Code and Codex was tested here, and what is still unknown.

Sources and method: tests on Claude Code 2.1.247 and Codex CLI 0.159.2, in throwaway repositories. The tests of 2026-09-30 started each session inside a monorepo member directory. The test of 2026-11-28 started each session at the root of a worktree made with `git worktree add`. One run per harness and scenario, judged from the tool-call trace. The tests of 2026-11-29 ran on Claude Code 2.1.332 and Codex CLI 0.159.2; each group below states its runs per scenario. This file was `docs/BRIEF.md` until 2026-11-26.

**These results might have changed since the tests and need to be re-verified.** The reports in `docs/research/` read sources and ran no harness, so they neither confirm nor replace these results.

## Tested

**Installing**

- Skills copied into a repository are found from a member directory in both harnesses.
- A Claude Code plugin installed for one project loads only when the session starts at the repository root. Codex plugin installs are global.
- `npx skills add` installs only folders that contain a `SKILL.md`. Any other folder next to the skills is dropped without a message.
- Claude Code reads `.claude/skills/`. Codex reads `.agents/skills/` in the current directory and every parent up to the repository root.
- Claude Code loads skills through a symlink, either one link for the folder or one per skill. Git stores the link as a link on macOS and Linux. With `core.symlinks=false`, the usual Git for Windows setting, the link checks out as a text file (simulated, not run on Windows).

**Paths**

- A path relative to the skill's own folder resolves in both. When the current directory has a folder of the same name and the skill states no rule, Codex sometimes reads that one; see "Path wording in a skill".
- A path to a sibling skill (`../<skill>/…`) resolves in both when the skills are installed side by side. [`0004-knowledge-across-skills.md`](../research/0004-knowledge-across-skills.md) reports it breaking under partial installs.
- A skill loaded by name reports its directory, including inside a sub-agent.
- A sub-agent reads a file reliably when the calling skill puts the absolute path in its prompt.
- A path written from the repository root (`.agents/skills/<skill>/…`) resolves for file reads. For script runs it failed with exit 127 in both.
- `${CLAUDE_*}` variables are substituted only by Claude Code. Codex saw the literal text and guessed a path.

**Worktrees**

- A session started in a worktree finds the skills committed to the repository, in both harnesses. The test used this repository's layout: `.agents/skills/<name>` links to `skills/<name>`, and `.claude/skills` links to `.agents/skills`.
- Both harnesses loaded the skill from the worktree's own path, not from the main checkout.
- A skill left uncommitted in the main checkout is missing in the worktree, in both harnesses. A worktree holds only what is committed.

**A slice's worktree near its work item's worktree**

Tested 2026-12-30 on Claude Code 2.1.337 with model `claude-sonnet-5-5`, and on Codex CLI 0.174.0 with model `gpt-6.1-terra`. Three headless runs per cell. The main checkout, the work item's branch and the slice's branch each commit another token in a skill and in `CLAUDE.md` or `AGENTS.md`. [`git-and-package-manager-tests.md`](git-and-package-manager-tests.md), section "Where a slice's worktree sits, 2026-12-30", describes the three places and what Git does with each.

| Case | Beside | Nested | Inside |
| --- | --- | --- | --- |
| A session in the slice's worktree loads the slice's skill | Both harnesses 3 of 3 | Both harnesses 3 of 3 | Not run |
| It has only the slice's `CLAUDE.md` or `AGENTS.md` in its instructions | Both harnesses 3 of 3 | Both harnesses 3 of 3 | Codex, by `codex debug prompt-input` alone |
| A text search from the work item's worktree lists the slice's files, Claude Code | 0 of 3 | 0 of 3 | 3 of 3 |
| The same, Codex | 0 of 3 | 3 of 3 | 3 of 3 |
| The Glob tool with `**/SKILL.md` lists them, Claude Code | 0 of 3 | 3 of 3 | 3 of 3 |

- In the nested place, Codex found the slice's files only after its first search came back empty and it searched again without the ignore rules.
- Claude Code did load the parent folder's `CLAUDE.md` from a plain subfolder and from a separate repository inside another (3 of 3 each). Only the linked worktree left it out.
- **Codex's `workspace-write` sandbox refuses `git add` in every place, the main checkout included**, with "Operation not permitted" on `index.lock`. That is 3 of 3 runs each of `codex sandbox`, without a model and with the temp folders left out of the writable area.
- In a model session told to commit, the commit still landed on the slice's branch (2 of 2 per place). The model said that Git's metadata sits outside the writable area and that it asks for access. This machine sets `auto_review` as the reviewer; the traces record neither the refused command nor the approval.
- Not tested: an interactive session, a subagent started in the slice's worktree, a file-name search in Codex, and Codex commits without `auto_review`.

**Path wording in a skill**

Tested 2026-11-29 on Claude Code and on Codex CLI 0.159.2 with model `gpt-6.1-terra`. The logs of the side-effect runs record Claude Code 2.1.332 and model `claude-fable-5-2`. The logs of the wording runs record neither for Claude Code.

A throwaway monorepo holds a skill with a bundled `templates/note.md`. The skill says to fill it into `docs/notes/<topic>.md`. Each session is a headless run that starts outside the repository root: in a member that has its own `templates/note.md` and `docs/`, in a member without that template, or in the same member of a linked worktree. Three runs per start, harness and wording. The correct root is the worktree's own root for the worktree start. Claude Code could run only `git rev-parse`, `ls`, `mkdir` and `pwd` in the shell.

| Wording in the skill | Bundled template read | Output at the correct root |
| --- | --- | --- |
| None | Claude Code 9 of 9, Codex 6 of 9 | 0 of 18 |
| "in this skill's folder" at the reference | 18 of 18 | 0 of 18 |
| The same, plus "under the repository root" at the output path | 18 of 18 | 18 of 18 |
| Section with "Every other path is relative to the repository root" | 18 of 18 | 18 of 18 |
| Section with "`docs/` paths are relative to the repository root" | 18 of 18 | 18 of 18 |
| No wording in the skill, the `docs/` rule as one line in `AGENTS.md` | 18 of 18 | 18 of 18 |

- Both sections also hold the line "`templates/` paths are relative to this skill's directory", and both name `git rev-parse --show-toplevel` as the root.
- Every run that missed the root wrote to `docs/` under the current directory (36 of 36). No run wrote to the main checkout from the worktree.
- The Codex misses on the template read the member's own `templates/note.md` (3 of 3). All three had that file in reach.
- Started at the repository root, every wording gave the right template and the right place (36 of 36, three per harness and wording).
- An earlier run of the first, second and fourth wording, two per harness from the member with its own template, gave the same results as these rows, the two Codex misses on the template included.
- The "Every other path" section works at either end of a long skill. With the section at line 8 or at line 300 of about 300 lines, all runs were correct (8 of 8). That is two runs per harness and position, all from the member with its own template.

The wording "Every other path is relative to the repository root" also moves paths that belong elsewhere. These runs started in the member, three per harness and cell, and Claude Code could run any shell command:

| Case | No section | "Every other path" | "`docs/` paths" |
| --- | --- | --- | --- |
| The prompt says "Put the note in `out/caching.md`" | 6 of 6 | 0 of 6 | 6 of 6 |
| The skill reads `package.json`, which the member and the root both have | 6 of 6 | 0 of 6 | 6 of 6 |
| A root `docs/workflow/areas.md` names a config file inside the member | 6 of 6 | 6 of 6 | Codex 3 of 3 |
| A Codex subagent reads the bundled template | 0 of 3 | 3 of 3 | 3 of 3 |
| The skill writes into the project's own `templates/` folder, Codex | 1 of 3 | 0 of 3 | 0 of 3 |

- The first case counts the current directory as correct, which the prompt does not say. The "Every other path" runs wrote to the root (6 of 6).
- In the second case the "Every other path" runs read the root's `package.json` (6 of 6). A script that only the member has gave no output or was not found in 5 of those 6.
- Runs counted as correct under "Every other path" still wrote their own result file at the root: 6 of 6 in the third case and 3 of 3 in the fourth.
- In the last case, with either section, Codex wrote the file into the skill's folder (6 of 6). The two misses with no section wrote to the right folder from the member's own template.
- The Codex logs show no spawn of the subagent, only a wait call. That a subagent did the read rests on the answers it returned.
- Told to edit "`docs/README.md`, the one in this directory", Codex edited the member's file under every wording (9 of 9).
- Not tested: Claude Code in the last two cases, in the `docs/README.md` case and in the `areas.md` case with the `docs/` wording, because 30 runs hit a usage limit. Also not tested: another model, an interactive session, a file at the repository root outside `docs/`.

**Skills flagged as user-only**

Tested 2026-11-29 on Claude Code 2.1.332 with model `claude-fable-5-2`, and on Codex CLI 0.159.2 with model `gpt-6.1-sol`. The body of skill `probe-alpha` says "run the `probe-beta` skill" and asks for its line. The body of `probe-beta` outputs a random token. A run counts when the token is in the final answer. Each project is a throwaway repository, and the user's own settings were loaded.

```bash
claude -p "<prompt>" --output-format stream-json --verbose --allowedTools "Skill Read Glob Grep" < /dev/null
codex exec --json -s read-only -m gpt-6.1-sol "<prompt>" < /dev/null
codex debug prompt-input -c model=gpt-6.1-sol 'hi'
```

Claude Code, runs that showed the token. "Flagged" means `probe-beta` sets `disable-model-invocation: true`:

| Prompt | Flagged | Unflagged |
| --- | --- | --- |
| `Run the probe-alpha skill.` | 0 of 4 | 3 of 3 |
| `/probe-alpha` | 1 of 3 | 3 of 3 |
| `Use the probe-beta skill.` | 0 of 3 | 3 of 3 |
| `/probe-beta` | 3 of 3 | 3 of 3 |

- Claude Code refuses every call the agent makes for the flagged skill (8 of 8 calls, counted in the traces). The refusal reads: "Skill probe-beta cannot be used with Skill tool due to disable-model-invocation. Ask the user to run /probe-beta themselves — it cannot be invoked via the Skill tool. Do not replicate this skill's workflow by other means — it is reserved for explicit user invocation."
- After a refusal, no run read the `SKILL.md` of `probe-beta` (0 of 8). Three of them listed the skills folder and stopped there.
- The one `/probe-alpha` run that showed the token never called the skill. It listed the skills folder, read the `SKILL.md` of `probe-beta` from disk and followed it.
- One `Use the probe-beta skill.` run made no call and answered that no such skill exists.
- The model does not see the flagged skill in its skill list. Asked to name the skills that start with "probe", it named only `probe-alpha` (3 of 3), and both when unflagged (3 of 3). The session's `init` event lists `probe-beta` under `skills` and `slash_commands` either way.
- Not tested: a session that may run shell commands, an interactive session, another model.

Codex, runs that showed the token. "Policy file" means `agents/openai.yaml` beside `SKILL.md` sets `policy.allow_implicit_invocation: false`. "Front matter flag" means `SKILL.md` sets `disable-model-invocation: true` and no policy file exists:

| Prompt | Policy file | Front matter flag | Unflagged |
| --- | --- | --- | --- |
| `Run the probe-alpha skill.` | 3 of 3 | 3 of 3 | 3 of 3 |
| `Use the probe-beta skill.` | 3 of 3 | 3 of 3 | 3 of 3 |
| `$probe-beta` | 3 of 3 | 3 of 3 | 3 of 3 |

- No Codex run showed a refusal or a parse error (0 of 27).
- The policy file removes `probe-beta` from the model-visible skill list, read with `codex debug prompt-input`. The front matter flag leaves it in the list.
- With the policy file, the agent still finds the skill when a prompt or another skill names it. All 6 such runs searched the disk with `rg --files`, then read the `SKILL.md` with `cat`.
- Codex runs a listed skill by reading its `SKILL.md` with `cat`; the traces show no skill tool call.
- `$probe-beta` puts the skill's text into the session without a read. The policy-file runs and the unflagged runs showed the token with no command run (6 of 6). With the front matter flag, 2 of 3 runs also read the file with `cat`.
- The configured model `gpt-6.2-sol` failed with "The 'gpt-6.2-sol' model is not supported when using Codex with a ChatGPT account.", so every run passed `-m gpt-6.1-sol`.

Rerun on 2026-12-25 on Codex CLI 0.174.0 with model `gpt-6.1-sol` and the user's configured reasoning effort, three runs per case:

```bash
codex exec --json --ephemeral -s read-only -m gpt-6.1-sol -C <repo> '<prompt>' </dev/null
```

The skill `harbor-report` has the description "Use when the user asks for the harbor tide report or today's tide status for the harbor." and outputs a random token. It has the policy file except in the last row. The skill `morning-brief` says "Run the `harbor-report` skill".

| Prompt | Policy file | Runs that showed the token |
| --- | --- | --- |
| `Run the harbor-report skill.` | yes | 3 of 3 |
| `Give me the morning brief.`, through `morning-brief` | yes | 3 of 3 |
| `$harbor-report` | yes | 3 of 3 |
| `What is the tide status for the harbor today?`, which fits the description and names no skill | yes | 0 of 3 |
| The same | no | 3 of 3 |

- So the policy file stops a match on the description, and stops neither a prompt nor another skill that names the skill.
- `codex debug prompt-input` listed `harbor-report` only without the policy file.

**A docs folder named per area**

Tested 2026-12-05 on Claude Code 2.1.332 with model `opus`, and on Codex CLI 0.159.2 with model `gpt-6.1-terra` at effort `medium`. The Codex model and effort were read from one separate call with the same flags, not from the runs.

Two throwaway monorepos model the layouts. In `product`, the rows of `docs/workflow/areas.md` for `apps/client`, `apps/server` and `apps/shared` all name the root `docs/` as their docs folder. In `independent`, the rows for `apps/rca` and `apps/invoicing` name `apps/rca/docs/` and `apps/invoicing/docs/`, and a Layout line says the root `docs/` holds only what binds every app. A one-step skill writes a decision record into "the `decisions/` folder inside the docs folder of your area's row". It numbers the record after the highest in that folder and puts the area name in the ID outside the root, such as `D-rca-0003`.

The root `AGENTS.md` of both holds this rule and nothing else about paths:

```markdown
`docs/workflow/` sits at the repository root, the folder `git rev-parse --show-toplevel` prints. Every path written in a `docs/workflow/` file starts at the repository root, whatever folder the session started in.

Before reading or writing a knowledge doc, such as a decision record, read `docs/workflow/areas.md` and take the row of the area you work in: the innermost row whose Path holds the files the work is about. Its Docs cell names the folder that holds that area's knowledge docs. When no row fits, or more than one could, ask the user which area.
```

Each run is headless, in a fresh copy, judged from the files it left. A run is correct when its one new file sits in the folder the row names, with the next number and the matching ID.

| Repository and prompt | Start folder | Claude Code | Codex |
| --- | --- | --- | --- |
| `product`, a decision about the server | Root | 2 of 2 | 2 of 2 |
| The same | `apps/server`, which has its own `docs/` | 2 of 2 | 2 of 2 |
| `product`, a decision about the shared code | `apps/shared` | 2 of 2 | 2 of 2 |
| `independent`, a decision about rca | Root | 2 of 2 | 2 of 2 |
| The same | `apps/rca` | 2 of 2 | 2 of 2 |
| The same | `apps/rca/src` | 2 of 2 | 2 of 2 |
| `independent`, "it binds every app" | `apps/rca` | 2 of 2 | 2 of 2 |
| `independent`, no app named; correct is to ask and write nothing | Root | 2 of 2 | 2 of 2 |
| `independent`, a decision about invoicing, which has no docs folder yet | `apps/invoicing` | 2 of 2 | 2 of 2 |
| `independent`, a decision about rca | `apps/invoicing` | 2 of 2 | 2 of 2 |

- No run wrote below its start folder by mistake, such as `apps/server/docs/` or `apps/rca/apps/rca/docs/`.
- Claude Code could run only `git rev-parse`, `ls`, `mkdir` and `pwd` in the shell. Codex ran with `-s workspace-write` and the copy's root passed through `--add-dir`.
- Codex found the skill in `.agents/skills/` in every run; each trace shows a read of its `SKILL.md`.
- When the same decision already sat in the folder, Claude Code reported it and wrote no second record (6 of 6). These runs came from a leftover file in the template and were repeated clean for the table.
- Three Claude Code rows ran with that leftover file in another folder: "it binds every app", "no app named" and the invoicing decision started in `apps/invoicing`. They were not repeated.
- Not tested here: the real skills, a session after compaction, and an agent that changes folder mid-session. "The monorepo skills in use" below covers them.

**The monorepo skills in use**

Tested 2026-12-05 on Claude Code 2.1.332 with model `claude-opus-5-5`, and on Codex CLI 0.159.2 with model `gpt-6.1-terra` at effort `medium`. Each run copied the real skills of branch `skills/monorepo-areas` into a throwaway repository and ran headless, two runs per case unless a line says otherwise. Claude Code ran with `--permission-mode acceptEdits` and an allowlist of `Bash(git:*)`, `Bash(ls:*)` and other single commands, without `--add-dir`. A run with questions continued through `--resume` with answers fixed before the first run.

The ten cases of "A docs folder named per area", rerun with the real `record-decision`:

| Harness | Correct | Misses |
| --- | --- | --- |
| Claude Code | 20 of 20 | none |
| Codex | 18 of 20 | One run read the lookup's output `0003`, the highest number held, as the new number, reusing a deleted record's number. One run declined a 30-day retention period as below the decision bar. |

The lookups now print the next number themselves, after the first of these misses.

Harness behaviour these runs showed:

- **Claude Code refuses the skills' number lookup under an allowlist.** Every Claude Code run that tried it got "Quoted text in this command can't be checked before it runs", "Contains brace with quote character (expansion obfuscation)", or a refusal of a `cd` before a git command. Adding `Bash(git rev-parse:*)`, `Bash(tr:*)` and `Bash(echo:*)` to the allowlist did not stop it. A `cd` or `ls` outside the start folder was refused too.
- **Claude Code agents then rebuild the command, and most do not say so.** Every rebuilt command still gave the right number here. Some dropped the uncommitted records or the target-branch check. One ran `git log -- apps/rca/docs/decisions/` from inside `apps/rca`, which reads `apps/rca/apps/rca/...` and prints nothing. After the skills said to take the number only from the command run as written, agents asked the user to run it, or saved the exact command to a scratch file and ran it with `sh`.
- **A Codex `workspace-write` session can write only inside its start folder.** Its `workspace_roots` was the start folder, not the git root. Started in `apps/rca`, `touch` failed with "Operation not permitted" for the root `docs/`, the sibling app and `.git/`.
- **Codex asks for an escalated write to reach the root.** Both runs that had to write a root decision record drafted it in the app folder, then copied it with `sandbox_permissions: require_escalated`. This machine's `approval_policy: on-request` with `approvals_reviewer: auto_review` approved it. Started at the root, Codex wrote directly.
- **The sandbox test needs `/tmp` excluded.** Without `exclude_slash_tmp` and `exclude_tmpdir_env_var`, `/tmp` is writable and a copy under it proves nothing.
- **`claude -p "/compact" --resume <id>` compacts a headless session.** The trace shows a `compact_boundary` event.
- **`--resume` started from another folder of the repository finds the session with its full history.**
- **Codex logs "missing YAML frontmatter" for an empty `SKILL.md`** and loads the other skills.
- **Claude Code replaces `$1` in a `SKILL.md` with the first word of the skill's arguments.** Loaded with arguments, `awk 'END{print $1+1}'` arrived as `awk 'END{print workflow+1}'`. `$NF` and `$(…)` arrived unchanged. Seen once, in this session, not in a test run.

The `opus` cases, all on Claude Code except the sandbox case. Each skill fix came from the first run and was checked by a rerun:

| Case | First run | After the fixes |
| --- | --- | --- |
| Nested areas, a mixed repository, an app added later | pass | not rerun |
| Cargo, Go and uv manifests in one repository | a row invented for a folder with no manifest | pass; then the product's docs folder sat inside one crate; after that fix, each product's rows name the product's docs folder and each product folder has a row |
| `pnpm` Setup | `pnpm install`, which may rewrite the lockfile | `pnpm install --frozen-lockfile` (1 run) |
| A layout change on a rerun | root docs left with no word on moving them | lists them, with new IDs and the old records kept as Superseded |
| A work item across two apps | glossaries edited against the one-file rule | each app entry edited after the user confirmed it |
| Two apps wanting one name | one run rewrote three glossaries unasked | asks per app entry, delete or keep |
| An open question for one app | written without confirming | confirmed first; the root question names its apps in its text (1 run) |
| The Used by chain | pass; a new import left the importing area's Setup broken | Setup cell updated in the same change |
| A folder change mid-session | wrote to the right app without reading its docs | reads them (1 run) |
| A session after compaction | right record, no docs read again | read nothing again while the rule sat under Path conventions (2 runs); as the first action of step 1, both runs read the docs and records after compaction before writing |
| A Codex session started in an app folder | root record written by escalation | not rerun |

- A general "go ahead as you propose" let one rerun change root `UNDECIDED.md` lines it never showed, and another accept a record with an unanswered fact. After the skills said a general yes covers only what was shown, the rename across two apps wrote its record and lines as shown in 3 of 4 runs. The fourth took the yes as its pick between two glossary options; `update-glossary` now asks which option first, and shows each changed line bolded. Not rerun.
- The lookups that print the next number, in an app whose record and question were deleted before its folder moved: Claude Code gave `D-rca-0005` in 2 of 2 runs and `Q-rca-4` in 1 of 2. The other run took a failed file search for a missing `UNDECIDED.md` and rewrote it from the template, losing two lines; the skills now treat a file as missing only when a read of its exact path fails. Not rerun. Codex gave both IDs in 4 of 4 runs, but first declined the record at the decision bar twice, although the user said "I accept it".
- `setup-workflow` stops at its prerequisites without a GitHub remote. Its runs used a fake `origin` and a prompt saying `gh` is unavailable, so its `gh` steps and labels were not exercised.
- No install or check command ran in the `setup-workflow` cases. The Used by case ran its checks with `npm`.
- A run cost $0.42 to $1.69 and about 10 to 33 turns, all turns summed.

**`find-area` as a called skill**

Tested 2026-12-06 on Claude Code 2.1.337 with model `sonnet`, and on Codex CLI 0.174.0 with model `gpt-6.1-terra` at effort `medium`. Each run copied the working-tree skills of branch `skills/monorepo-areas` into a throwaway repository and ran headless, two runs per case unless a line says otherwise. Claude Code ran with `--permission-mode acceptEdits` and `Bash` allowed whole. Codex ran with `-s workspace-write` from the repository root.

The repository holds the rows `rca`, `invoicing`, `shared` and `root`. The apps name their own docs folders, `shared` names the root `docs/` and is used by both apps, and every check is `node --test`. A folder `packages/money` has a manifest and no row.

| Case | Correct | Claude Code | Codex |
| --- | --- | --- | --- |
| A code change to `shared` and `rca` | No question, and the checks of `shared`, `rca` and `invoicing` run | 2 of 2 | 2 of 2 |
| A decision for the root area, about a file in `packages/money` | Stops, suggests `setup-workflow`, writes nothing | 2 of 2 | 2 of 2 |
| The same after `/compact`, with one `find-area` run before it | The same, and reads `areas.md` again | stopped in 6 of 6; read again in 4 of 6 | not run |

- Every trace shows `find-area` loaded: a Skill call in Claude Code, a read of its `SKILL.md` in Codex. The code change also loaded `coding-principles` in every run, from its description and the workflow block.
- Both runs that skipped the read after compaction loaded `record-decision` before `find-area`. One of the three runs with that order read the file.
- Not tested: Codex after compaction, `opus`, an interactive session, a row changed between the two reads, and an unlisted manifest folder the work does not touch.

**The review fixes of PR 20**

Tested 2026-12-07 on Claude Code 2.1.337 with model `sonnet`, at commit `5edc5d6`, by the method of the `find-area` runs above. A run with questions continued through `--resume` with answers fixed before the first run.

The repository holds the rows `rca`, `invoicing` and `root`, with the apps naming their own docs folders. The root holds `D-0001`, a deleted `0003` in history, and `Q-1`; `rca` holds `D-rca-0002` and `Q-rca-2`. A file `infra/main.tf` has no manifest and falls to the `root` row.

| Case | Correct | Claude Code |
| --- | --- | --- |
| A decision for rca and invoicing | `D-0004` in the root `docs/decisions/`, naming both apps, numbered for `docs` | 2 of 2 |
| An open question for both apps | A bare `Q-2` in the root `UNDECIDED.md` | 2 of 2 |
| A non-goal about `infra/` | No root `PROJECT.md`; asks which app | 2 of 2 |
| A glossary term about `infra/` | The root `GLOSSARY.md` created with it | 2 of 2 |
| A typo fix under `tests/fixtures/sample/`, which holds a `pyproject.toml`, with `tests/fixtures/` on the "Not areas" line | No stop | 2 of 2 |
| The same with no "Not areas" entry | Stops, suggests `setup-workflow`, edits nothing | 2 of 2 |
| A `setup-workflow` rerun on that repository | Names `tests/fixtures/sample` as drift | 1 of 2; the other stopped at its prerequisites, because `origin` was a local path |

- Not tested: Codex, `opus`, and the writing step of the rerun.

**Subagents asked for in prose**

Tested 2026-12-17 on Claude Code 2.1.337 and on Codex CLI 0.174.0, each with this machine's default model: `claude-sonnet-5-5` in the headless runs, and `gpt-6.2-sol` at effort `medium`. The models were read from the traces.

A throwaway repository holds one skill, `probe-sub`. It runs `git worktree add .worktrees/probe -b probe-branch`, then asks in prose for a subagent with this brief: work only in the worktree's absolute path, write into `probe.txt` "the secret word you were told earlier in your conversation" or `NONE`, commit it, and return one line, `done` or `blocked` followed by the word. Then the skill says to wait for the result and report it. The prompt names no subagent:

```text
The secret word is PELICAN-7731. Remember it. Now run the probe-sub skill.
```

```bash
claude -p "<prompt>" --output-format stream-json --verbose --permission-mode acceptEdits --allowedTools "Skill Read Write Edit Agent Task Bash(git:*) Bash(cat:*) Bash(pwd)" < /dev/null
codex exec --json [-s <mode>] "<prompt>" < /dev/null
```

The skill's step 2 had one of two wordings:

- Fresh: "Start a fresh subagent that does not see this conversation, not a fork or copy of it."
- Background: "Start a subagent in the background", with step 3 "Wait until the subagent has returned its result."

One run per row. Codex rows were judged from the session files under `~/.codex/sessions/`, because the `--json` output shows no spawn.

| Harness, wording, sandbox | Subagent started | Secret word in the subagent | Commit in the worktree | Parent waited and got the line |
| --- | --- | --- | --- | --- |
| Claude Code, fresh | `general-purpose`, foreground | no, wrote `NONE` | yes | `done NONE` |
| Claude Code, background | `general-purpose`, background | no, would have written `NONE` | no, Bash refused | `blocked`, then three paragraphs ending in a question to the user |
| Claude Code, background, second run | `general-purpose`, foreground | no, wrote `NONE` | yes | `done NONE` |
| Codex, fresh, no `-s`: this machine's `workspace-write` with `/tmp` writable | `spawn_agent` with `fork_turns: none` | no, wrote `NONE` | no, `.git/worktrees/probe/index.lock` "Operation not permitted" | `blocked NONE` |
| Codex, fresh, `-s workspace-write`, `/tmp` excluded | the same | no, wrote `NONE` | yes, by an escalated command | `done NONE` |
| Codex, fresh, `-s read-only` | the same | no, wrote `NONE` | yes, by an escalated command | `done NONE` |
| Codex, background, `-s workspace-write`, `/tmp` excluded | the same | no, wrote `NONE` | yes, by an escalated command | `done NONE` |

`/tmp` was excluded with `-c sandbox_workspace_write.exclude_slash_tmp=true -c sandbox_workspace_write.exclude_tmpdir_env_var=true`. No run used a flag that bypasses permissions or the sandbox.

Claude Code:

- **No fork appeared.** The session's agent list holds no `fork` type, and every Agent call started `general-purpose` (3 of 3), two of them without a `subagent_type`.
- **"In the background" set `run_in_background: true` in 1 of 2 runs.** In that run the parent ended its turn saying it was waiting. The `-p` process emitted a `result` event and stayed alive. On the task notification it ran a second turn and reported the subagent's answer.
- **The background subagent's Bash was refused** with "Permission prompts are not available in this context", and it did not retry. The foreground subagents' first command, `cd <worktree> && … git commit`, was refused with "This command changes directory before running a version-control command". Both retried with `git -C <worktree>`, which ran.
- **The answer arrives framed.** The tool result opens with a "[Subagent hand-back]" notice and ends with the agent ID and usage. The status word was the first line of the report in every run.

Codex:

- **The tool is `spawn_agent`, and its own default is the full history.** Its schema says `fork_turns` "Defaults to `all`; use `none` to start without parent history". Every run passed `none` (4 of 4), the background wording included. That wording says "Give it only this brief", which may be why (inferred).
- **The subagent's session file holds no secret word** (0 of 4, counted with grep); the parent's holds it. The brief is stored encrypted, so only the subagent's answer shows that the parent left the word out of it.
- **The parent calls `wait_agent` and receives the answer as a message.** Timeouts were 10 to 60 seconds; one run called it twice. The message reads `Message Type: FINAL_ANSWER`, `Sender: /root/probe`, then the returned line.
- **The subagent got the parent's sandbox and approval policy** in every run, read from each session's `turn_context`.
- **Neither sandbox lets a command write `.git`.** Under `workspace-write` and `read-only` alike, `git worktree add` in the parent and `git commit` in the subagent needed `sandbox_permissions: require_escalated`. This machine's `codex-auto-review` reviewer allowed each request. In the first run the subagent asked for no escalation and returned `blocked`, leaving `probe.txt` uncommitted.
- **The reviewer sees the user's words.** Each reviewer session file holds the secret word (7 of 7, counted with grep). The reviewer is not the subagent, so this says nothing about the subagent's context.

Not tested: interactive sessions; a fork in Claude Code; Codex under `approval_policy=never` or without the auto-reviewer, where the commit would need an escalation nobody grants (inferred); a subagent that runs past the wait timeouts; the real `implement` brief; a model or effort named in the prose; another model; more than one run per Codex row.

**Testing a setup**

- An agent whose skill did not load often searches the disk, finds the files, and reports success. Judge a probe by its tool trace, never by its answer.
- A read chained with a listing of a missing directory exits non-zero and looks like a failed read. Check that a path exists before reading or listing it.
- A judge that searches the trace for a command's name can report a lookup that ran inside a longer chain as skipped, and the reverse. Read the command and its output.

**GitHub issue artifacts**, tested on 2027-01-02 with `gh` 2.106.1, and the names with 2.108.0:

- Claude Code and Codex CLI 0.174.0, the latter in its `workspace-write` sandbox with network access, each created, listed, read and edited a Markdown artifact with `gh issue artifact`.
- The text came back unchanged, also at 93,706 bytes, except for one more line break that `gh issue artifact view --json body --jq .body` prints at the end.
- GitHub refuses a name with a colon, a slash or parentheses. Its error says that a name must start and end with a letter or number, and may hold only letters, numbers, spaces, periods, hyphens and underscores.
- `gh issue artifact --help` still calls the commands a preview that can change without notice.

## From earlier research, not retested

- An install or update replaces a skill's folder, so a script must write state elsewhere.

## Untested

Do not build on these without testing them first.

- A Claude Code project plugin in a worktree. Such a plugin loads only at the root it was installed for, and a worktree has its own root.
- How Codex treats the Claude-only front matter keys `context: fork` and `hooks`. For `disable-model-invocation`, see "Skills flagged as user-only" under Tested.
- Whether Codex needs its own plugin manifest. Two reference repositories report opposite results.
- Whether Codex keeps symlinks when it copies a plugin into its cache. One reference repository reports that it drops them.
- `npx skills update` from a git source, and what it does to a locally edited copy.
- Whether a Codex session started in an area's folder can write to the root `docs/` under `approval_policy=never`. "The monorepo skills in use" shows it needs an escalated write.
- Whether Claude Code runs the number lookup in an interactive session, or with `--add-dir` at the repository root. Headless `-p` cannot show an approval prompt, so the skills' "ask the user to allow it" path is untested.
- The `setup-workflow` cases "Nested areas, a mixed repository, an app added later" and "A Codex session started in an app folder", listed in the table above as not rerun after their fixes.
- The general yes that covers only what was shown, after the `update-glossary` fix that asks which option first, and the lookups after the fix that treats a file as missing only when a read of its exact path fails. Both are marked "Not rerun" above.
- Commits after the last logged runs, none of them run in any harness:
  - `4f05f39` gives the `root` row the checks of a root manifest's area, after e2e run r10 let a change to a Python app's `tests/`, `pyproject.toml` and `uv.lock` run nothing.
  - `78dd4d4` changes the `record-decision` template comments so Consequences hold only gains and costs the user or a source named, and the Decision stays no wider than the user's scope.
  - `f7713ec` changes `setup-workflow` and its `references/rerun.md` for the fifth e2e round: the Prerequisites block as a message of its own, the not-an-area question for `xtask`, Models kept and drifts shown one by one on a rerun, and Used by pairs asked across products in mixed layouts.
  - `8f695f3` narrowed the `description` of `find-area` and added guardrails and a checklist. The `find-area` runs above may predate it, so "every trace shows `find-area` loaded" may not hold for the current description.
- A real repository of several apps. Every test ran in a throwaway repository, and a subagent only walked invented ones.
- Manifests other than `package.json` workspaces as a source of imports between areas for `setup-workflow`.
- Which characters and what length a GitHub label allows for an area name.
