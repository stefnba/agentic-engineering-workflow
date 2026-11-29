# Harness tests: what we ran ourselves

For an agent writing or installing a skill: which behaviour of Claude Code and Codex was tested here, and what is still unknown.

Sources and method: tests on Claude Code 2.1.247 and Codex CLI 0.159.2, in throwaway repositories. The tests of 2026-09-30 started each session inside a monorepo member directory. The test of 2026-11-28 started each session at the root of a worktree made with `git worktree add`. One run per harness and scenario, judged from the tool-call trace. The test of 2026-11-29 ran on Claude Code 2.1.332 and Codex CLI 0.159.2, with three or more runs per scenario. This file was `docs/BRIEF.md` until 2026-11-26.

**These results might have changed since the tests and need to be re-verified.** The reports in `docs/research/` read sources and ran no harness, so they neither confirm nor replace these results.

## Tested

**Installing**

- Skills copied into a repository are found from a member directory in both harnesses.
- A Claude Code plugin installed for one project loads only when the session starts at the repository root. Codex plugin installs are global.
- `npx skills add` installs only folders that contain a `SKILL.md`. Any other folder next to the skills is dropped without a message.
- Claude Code reads `.claude/skills/`. Codex reads `.agents/skills/` in the current directory and every parent up to the repository root.
- Claude Code loads skills through a symlink, either one link for the folder or one per skill. Git stores the link as a link on macOS and Linux. With `core.symlinks=false`, the usual Git for Windows setting, the link checks out as a text file (simulated, not run on Windows).

**Paths**

- A path relative to the skill's own folder resolves in both.
- A path to a sibling skill (`../<skill>/…`) resolves in both when the skills are installed side by side. [`0004-knowledge-across-skills.md`](../research/0004-knowledge-across-skills.md) reports it breaking under partial installs.
- A skill loaded by name reports its directory, including inside a sub-agent.
- A sub-agent reads a file reliably when the calling skill puts the absolute path in its prompt.
- A path written from the repository root (`.agents/skills/<skill>/…`) resolves for file reads. For script runs it failed with exit 127 in both.
- `${CLAUDE_*}` variables are substituted only by Claude Code. Codex saw the literal text and guessed a path.

**Worktrees**

- A session started in a worktree finds the skills committed to the repository, in both harnesses. The test used this repository's layout: `.agents/skills/<name>` links to `skills/<name>`, and `.claude/skills` links to `.agents/skills`.
- Both harnesses loaded the skill from the worktree's own path, not from the main checkout.
- A skill left uncommitted in the main checkout is missing in the worktree, in both harnesses. A worktree holds only what is committed.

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

**Testing a setup**

- An agent whose skill did not load often searches the disk, finds the files, and reports success. Judge a probe by its tool trace, never by its answer.
- A read chained with a listing of a missing directory exits non-zero and looks like a failed read. Check that a path exists before reading or listing it.

## From earlier research, not retested

- An install or update replaces a skill's folder, so a script must write state elsewhere.

## Untested

Do not build on these without testing them first.

- A Claude Code project plugin in a worktree. Such a plugin loads only at the root it was installed for, and a worktree has its own root.
- How Codex treats the Claude-only front matter keys `context: fork` and `hooks`. For `disable-model-invocation`, see "Skills flagged as user-only" under Tested.
- Whether Codex needs its own plugin manifest. Two reference repositories report opposite results.
- Whether Codex keeps symlinks when it copies a plugin into its cache. One reference repository reports that it drops them.
- `npx skills update` from a git source, and what it does to a locally edited copy.
