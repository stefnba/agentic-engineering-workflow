---
question: "How do the seven reference repositories (obra/superpowers, mattpocock/skills, google/elephant-goldfish-model, github/spec-kit, Fission-AI/OpenSpec, open-gsd/gsd-core, bmad-code-org/BMAD-METHOD) carry a piece of work from an approved plan or spec to code that is ready for review, and what mechanisms do Claude Code and Codex offer for it?"
researched: "2026-12-07"
versions: "obra/superpowers v7.0.2 (main 22f0b46); mattpocock/skills v1.3.2, read at main 3e16bfa; google/elephant-goldfish-model v0.2.0, read at main e295575; github/spec-kit v1.4.8 (main be0c8d6); Fission-AI/OpenSpec v2.3.0 (main 7413e41); open-gsd/gsd-core v1.24.0, read at next b9c2760; bmad-code-org/BMAD-METHOD v7.2.1 (main 5b9138e); Claude Code v2.1.337; Codex rust-v0.174.0"
---

# Implementing an approved plan or spec in seven agent workflows, Claude Code and Codex

## Answer

The seven repositories split into two camps:

- **One session writes the code:** spec-kit, OpenSpec, mattpocock `implement` and elephant-goldfish-model's `egm-lite`.
- **An orchestrator hands each unit to a fresh subagent:** superpowers SDD, mattpocock `implement-spec`, gsd-core and BMAD's full route.

No repository documents the user starting separate sessions as the way to implement one item. Elephant-goldfish-model has no implementation step in its full flow at all. The table compares what each one does after approval.

| Repository | Who writes the code | Isolation it creates | Parallel implementers | Test-first | Small-work path | Where the run stops for the user |
| --- | --- | --- | --- | --- | --- | --- |
| superpowers | The session (`executing-plans`) or a fresh subagent per task (SDD) | One worktree and branch per plan, after consent; prefers the harness's tool | Forbidden | Required; a script records a task only when its tests pass | Short design, or none for a fully specified request | Four named cases only; the agent rules on plan defects itself |
| mattpocock/skills (main) | The session (`implement`) or a fresh subagent per ticket (`implement-spec`) | `implement-spec`: an integration branch, plus a worktree and branch per ticket | Yes, on the frontier of the ticket graph; a merger subagent lands each branch | Required in `tdd`, by wording only; `implement` uses it "where possible" | `implement` without `implement-spec`; no size rule | No stop during the run; `tdd` seams are confirmed first |
| elephant-goldfish-model | Full flow: none ("Tell AI to build to the plan"); `egm-lite`: the session, on `exec` | None; `egm-lite` records a starting commit | None; parallel agents only review | Not addressed; tests run after the change | `egm-lite` | `exec` only on command; halts on repeating failures or out-of-checklist work |
| spec-kit | The session (`/implement`) | One branch per feature, through an opt-in extension; no worktree | `[P]` tasks on different files may run together | Optional; tests first only when the spec asks | Opt-in `bug` extension | Once before starting, on unchecked checklists; halts on a failed task |
| OpenSpec | The session (apply) | None; advises the user to branch | None | Not addressed | None; bugs use the same flow | Pauses on unclear tasks, design issues, added scope, errors |
| gsd-core (next) | An orchestrator; a fresh executor subagent per plan | A worktree per plan in a wave; optional phase or milestone branches | Yes within a wave, kept apart by declared `files_modified` | Opt-in `tdd_mode`; a command checks RED evidence | `/gsd:quick`, `/gsd:fast` | Rule 4 (architecture) and typed checkpoints; verification batched at phase end |
| BMAD-METHOD v7 | `bmad-build`: the session (`oneshot`) or one fresh coding subagent (`full`) | None; requires a clean tree and a fitting branch | None within a story; parallel stories as advice only | Not addressed | `oneshot` (100 lines or fewer under `bmad-build-auto`) | `intent_gap` goes to the user; `bmad-build-auto` halts `blocked` instead |

Where the repositories agree, and how strong the evidence is:

- **Pointers, not pasted content.** Every orchestrated design hands the worker file pointers. Superpowers and gsd-core pair a short status reply from a closed set with a report file. See [Orchestration](#orchestration).
- **Parallel work needs git isolation.** Parallel implementation appears only with worktree isolation (mattpocock, gsd-core). Collisions are prevented by declaring file ownership (gsd-core, spec-kit) or by merging afterwards (mattpocock, gsd-core). See [Isolation](#isolation) and [Slicing and size](#slicing-and-size).
- **The worker's report is not proof.** Superpowers, BMAD and gsd-core check the diff or re-run verification after the worker returns. Test-first has a mechanism behind it only in superpowers and in gsd-core's TDD mode. See [Verification](#verification).
- **Plan defects divide the repositories.** Superpowers rules on them itself. OpenSpec sends them to the user. BMAD and gsd-core let in-scope fixes run and send changes to frozen intent or architecture to the user. See [The user during implementation](#the-user-during-implementation).

The two harnesses offer the pieces, with different defaults:

- **Claude Code.** Subagents start blank or as a fork; forks are on by default since v2.1.302. They run in the background by default and share the checkout unless `isolation: worktree` is set. Worktrees sit on a named `worktree-<name>` branch. Agent teams are experimental.
- **Codex at rust-v0.174.0.** It has two multi-agent tool sets with opposite fork defaults. No per-subagent worktree was found in its tool specs, and its managed worktrees are detached HEADs.
- **Both.** Claude Code removes `AskUserQuestion` from non-fork subagents, though a fork keeps its parent's tools; Codex lets only the root thread call `request_user_input`. Both have `Stop` and `SubagentStop` hooks.

See [Harness mechanisms](#harness-mechanisms-for-subagents-parallel-sessions-teams-and-cloud-tasks).

Reported problems cluster around a few causes:

- workers claiming done after the wrong check;
- orchestrators that lose state or do the work themselves in long sessions;
- worktree setup gaps and destructive cleanup;
- shared state outside the worktree;
- parallel fan-out exhausting usage limits;
- the full machinery spent on tiny changes.

Most are open in late 2026. mattpocock fixed its three on main after v1.3.2; superpowers' verification gaps remain open in v7.0.2. See [Reported problems](#reported-problems) and [Reported problems read in full, and their fix state](#reported-problems-read-in-full-and-their-fix-state).

Where the evidence is thin or split:

- The repository findings come from files at the pinned commits.
- The harness docs pages are undated. The Codex subagents page is at `learn.chatgpt.com/docs/agent-configuration/subagents`; `learn.chatgpt.com/docs/subagents` returns 404.
- Whether Codex subagents get their own checkout is unconfirmed.
- mattpocock's main differs from its v1.3.2 release in `implement` and `implement-spec`.
- The issue searches reach back only to about September 2026.

## Orchestration

**One session does the work in four repositories:**

- spec-kit `/implement` has no subagent dispatch. It reads `tasks.md`, runs phase by phase, marks tasks `[X]` and ends with a completion report ([spec-kit `templates/commands/implement.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/implement.md)).
- OpenSpec apply runs in the session, driven by `openspec instructions apply --change "<name>" --json`. The output lists `contextFiles` and tasks with source path and line ([OpenSpec `apply-change.ts`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/src/core/templates/workflows/apply-change.ts)).
- mattpocock `implement` implements, commits to the current branch, then calls `code-review`, with no subagent and no status format ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)).
- superpowers `executing-plans`: "Execute the plan yourself, task by task, in this session: no implementer subagent per task, no reviewer per task." One fresh-context review of the whole branch follows at the end ([superpowers `executing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/executing-plans/SKILL.md)).

**Elephant-goldfish-model's full flow has no implementation skill:**

- Step 5 of the guide reads: "**Implement**: Tell AI to build to the plan." The guide adds that "EGM is not opinionated here" ([EGM `docs/getting_started.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/docs/getting_started.md)).
- The README ends review with "When you approve the design, ask your coding agent to implement it" ([EGM README, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/README.md)).
- `egm-lite` is the one skill that implements, in the same session, "ONLY when the user explicitly commands **`exec`**" ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)). EGM v0.2.0, announced 2026-12-04, added `egm-lite` ([EGM discussion #612](https://github.com/google/elephant-goldfish-model/discussions/612), title only).
- Fresh subagents in EGM are reviewers only. They get "the checklist (if any), task change inventory, and complete change content", without conversational history. With no fresh-context subagent tool, the skill stops: "a same-context review is not a Goldfish review" (same file).
- EGM names the tool per harness: "Antigravity: `invoke_subagent`; Claude Code: `Agent`; Codex: `spawn_agent`" ([EGM `resources/execution_instructions.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/resources/execution_instructions.md)).

**superpowers subagent-driven development (SDD) dispatches a fresh implementer per task, one at a time:**

- The dispatch is "a fresh implementer subagent per task, a task review (spec compliance + code quality) after each, and a broad whole-branch review at the end". It also says "Never dispatch multiple implementation subagents in parallel (conflicts)" ([superpowers `subagent-driven-development/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/SKILL.md)).
- The worker reads a task brief file extracted by `scripts/task-brief`, plus a short dispatch. The skill says "Never make a subagent read the whole plan file". It warns that one real dispatch "hit 42k chars of which 99% was pasted history" (same file).
- State lives in a per-plan ledger, `.superpowers/sdd/<plan>/progress.md`, because "Conversation memory does not survive compaction" (same file).
- The worker writes a full report file. It replies in under 15 lines with a status of DONE, DONE_WITH_CONCERNS, BLOCKED or NEEDS_CONTEXT, its commits, a one-line test summary and the report path. It may not spawn subagents ([superpowers `implementer-prompt.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/implementer-prompt.md)).
- Fix rounds resume the same implementer by its recorded agent identity ([superpowers SDD `SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/SKILL.md)).

**mattpocock `implement-spec` runs one fresh subagent per ticket in parallel:**

- It says "Delegate all hands-on work, including debugging, to subagents, each started with a fresh context window." Tickets form "a **task graph**", and implementers "should be run in the background where possible for maximum concurrency" ([skills `implement-spec/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement-spec/SKILL.md)).
- Workers get "**context pointers**: to the spec, tickets, research notes, and previous commits". The skill defines no status values or report format (same file).
- Both mattpocock implementation skills are user-invoked only: `disable-model-invocation: true`, and `allow_implicit_invocation: false` for Codex (same folders).

**gsd-core `execute-phase` is a lean orchestrator over executor subagents in waves:**

- It reads: "Orchestrator coordinates, not executes. ... discover plans → analyze deps → group waves → spawn agents → handle checkpoints → collect results." Executors receive earlier waves' SUMMARY.md files and the phase CONTEXT.md and RESEARCH.md ([gsd-core `execute-phase.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase.md)).
- The executor commits each task, writes SUMMARY.md and returns `## PLAN COMPLETE` with a `<worktree_metadata>` block. At a checkpoint it returns `## CHECKPOINT REACHED`, with status blocked, awaiting verification or awaiting decision. "You will NOT be resumed" ([gsd-core `agents/gsd-executor.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-executor.md)).
- Copilot "does not reliably return completion signals". The fallback is to check for commits and SUMMARY.md and "Never block indefinitely waiting for a signal" ([gsd-core `execute-phase.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase.md)).

**BMAD v7 has one implementation skill, `bmad-build`, which hands the full route to one coding subagent:**

- The changelog announces: "**Quick Dev becomes Build, the one official way BMad implements code.**" The `bmad-create-story` → `bmad-dev-story` pair is deprecated ([BMAD CHANGELOG, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/CHANGELOG.md)). No `dev-story` path is tracked at 5b9138e (tested 2026-12-07: `git ls-files | grep -c dev-story` returned 0).
- The default `implementation_handoff` reads: "Launch a subagent with no prior conversation context". The subagent reads the plan and its `context:` files, may delegate only bounded subtasks, and reports "what you changed, how you verified it, and anything left incomplete or risky" ([BMAD `bmad-build/customize.toml`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/customize.toml)).
- The handoff is "the whole execution recipe". An override may route it to a different model or an external coding tool (same file).
- The parent may not pad the dispatch with "goal restatements, file lists, ownership boundaries, ... acceptance criteria". It falls back to implementing directly when no subagents exist ([BMAD `bmad-build/step-03-implement.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-03-implement.md)).
- `bmad-build-auto` runs the handoff synchronously and never in the background. Without subagents it halts `blocked` ([BMAD `bmad-build-auto/workflow.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build-auto/workflow.md)).

**Inferred conclusions:**

- Inferred: every orchestrated design hands the worker file pointers rather than pasted content. This rests on the superpowers brief file, mattpocock's context pointers, gsd-core's SUMMARY files and BMAD's dispatch ban.
- Inferred: only superpowers and gsd-core define a closed status set for a worker's return, and both pair it with a file. This rests on the superpowers and gsd-core findings above.
- Inferred: each orchestrated design keeps a path for hosts without a subagent tool. Superpowers has `executing-plans`, gsd-core runs sequentially, BMAD implements directly, and EGM stops its review. This rests on the findings above and in [Slicing and size](#slicing-and-size).

## Isolation

**Repositories that create isolation themselves:**

- **superpowers: one worktree per plan, not per task.** Both executors call `using-git-worktrees` once at setup ([superpowers `executing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/executing-plans/SKILL.md)).
  - The skill skips creation when already in a linked worktree. Otherwise it asks consent first ([superpowers `using-git-worktrees/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/using-git-worktrees/SKILL.md)).
  - It prefers the harness's own tool. Its reason: "Using `git worktree add` when you have a native tool creates phantom state your harness can't see or manage" (same file).
  - The fallback is `git worktree add "$path" -b "$BRANCH_NAME"` under `.worktrees/`, gitignored. No branch-naming rule is given (same file).
  - Removal goes by provenance. The skill removes only worktrees under `.worktrees/` or `worktrees/` and leaves host-made ones in place. It keeps the worktree on the PR option and never forces removal of a dirty one ([superpowers `finishing-a-development-branch/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/finishing-a-development-branch/SKILL.md)).
  - The consent step fixed "#991 (subagent-driven-development was auto-creating worktrees without consent)" ([superpowers RELEASE-NOTES, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/RELEASE-NOTES.md)).
- **mattpocock `implement-spec`: an integration branch per spec, plus a worktree and branch per ticket.** Each implementer "confirms its worktree is based on the integration branch before starting". A cleanup of all implementer worktrees is the last step. No command, path or naming rule is given ([skills `implement-spec/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement-spec/SKILL.md)). `implement` commits "to the current branch" ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)).
- **gsd-core: two layers.**
  - Optional branches per phase or milestone are set by `git.branching_strategy` (default `none`), with templates such as `gsd/phase-{phase}-{slug}` ([gsd-core `docs/CONFIGURATION.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/docs/CONFIGURATION.md)).
  - Worktrees per plan for parallel waves are on by default (`workflow.use_worktrees`, default `true`). The run "auto-degrades to sequential" when the branch has diverged from `origin/HEAD` (same file).
  - Hooks hard-block edits outside the worktree root and executor dispatches that lack the isolation parameter ([gsd-core `docs/INVENTORY.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/docs/INVENTORY.md)).

**Repositories that create no worktree:**

- spec-kit's git extension makes one branch per feature with `git checkout -q -b` before specifying, named `{number}-{slug}` by default. It never removes the branch ([spec-kit `extensions/git/extension.yml`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/extensions/git/extension.yml); [`create-new-feature-branch.sh`](https://github.com/github/spec-kit/blob/be0c8d6/extensions/git/scripts/bash/create-new-feature-branch.sh)). The extension is opt-in: "upgrades do not install it unless you add it explicitly" ([spec-kit `docs/upgrade.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/docs/upgrade.md)). Worktrees exist only as a community extension in the catalogue.
- OpenSpec "never commits, branches, pushes, or pulls in your project". It advises `git switch -c` by the user before proposing ([OpenSpec `docs/team-workflow.md`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/docs/team-workflow.md)).
- Elephant-goldfish-model has no skill that creates a branch or worktree (tested 2026-12-07: `grep -rn -i "branch\|worktree\|checkout\|git " skills agents`). `egm-lite` instead records "the starting commit and existing working-tree changes in the checklist" and reviews with `git diff <starting-commit>` ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)).
- BMAD `bmad-build` creates nothing. It halts when "the tree is dirty or the branch is an obvious mismatch" ([BMAD `step-01-clarify-and-route.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-01-clarify-and-route.md)). For parallel stories it advises "a separate git worktree or checkout on a short-lived branch per parallel epic/story" ([BMAD `multi-engineer-teams.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmod-method/help/multi-engineer-teams.md)).

**Claude Code worktrees** ([Worktrees docs, code.claude.com, read 2026-12-07, undated](https://code.claude.com/docs/en/worktrees.md)):

- `--worktree`/`-w` creates "`.claude/worktrees/<name>/` at your repository root, on a new branch named `worktree-<name>`". The `EnterWorktree` tool does the same during a session.
- A custom subagent gets its own worktree with `isolation: worktree` in its frontmatter. A clean one can be removed right away; one with work stays until the periodic sweep.
- The default base is the remote default branch (`"fresh"`). `worktree.baseRef: "head"` branches from local HEAD instead, for "subagents that need to operate on in-progress work".
- Edits and git commands that target the main checkout are blocked, for every subagent of the isolated session. The docs name the limit: "a command that writes into the main checkout without running git there, such as `cp` or a shell redirect, isn't refused".
- `.worktreeinclude` copies gitignored files. `WorktreeCreate` and `WorktreeRemove` hooks replace the default logic.
- `-p` runs "have no exit prompt, so Claude doesn't clean up their worktrees".
- The desktop app's Worktree toggle is off by default. Desktop worktrees go under `<project-root>/.claude/worktrees/` with a branch prefix set in Settings ([Desktop docs, read 2026-12-07](https://code.claude.com/docs/en/desktop)).

**Codex worktrees:**

- The app creates worktrees in `$CODEX_HOME/worktrees`. "The worktree isn't checked out as a branch." By default it keeps the 15 most recent and deletes older ones after saving a snapshot ([Git worktrees, learn.chatgpt.com, read 2026-12-07, undated](https://learn.chatgpt.com/docs/environments/git-worktrees)).
- The CLI has `--worktree` for new sessions, `codex fork` and `codex exec` ([`codex-rs/cli/src/main.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/cli/src/main.rs)). The TUI has a `/worktree` command ([`slash_command.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/tui/src/slash_command.rs)).
- The model has a `create_worktree` tool. It defaults to "the repository's remote default branch, not the current branch", and "Uncommitted changes are not copied" ([`managed_worktree_tool_specs.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/tui/src/managed_worktree_tool_specs.rs)).
- Creation runs `git worktree add --detach --no-checkout` at `<root>/<4 hex chars>/<repo name>` ([`codex-rs/worktree/src/lib.rs`](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/worktree/src/lib.rs) for the command, [`paths.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/worktree/src/paths.rs) for the path). "CLI allocation uses the same root without enabling automatic cleanup" ([`settings.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/worktree/src/settings.rs)).
- The app and the tool start from different places. The app starts from the selected branch's HEAD and carries its uncommitted changes; the `create_worktree` tool starts from the remote default branch without them (the two sources above).

**Inferred conclusions:**

- Inferred: per-task worktrees appear only where tasks run in parallel (mattpocock tickets, gsd-core plans in a wave), and each merges back into one branch for the work item. This rests on the mattpocock and gsd-core findings.
- Inferred: a skill that expects a branch to exist after the harness creates a worktree holds in Claude Code (`worktree-<name>`) but not in Codex (detached HEAD). This rests on the two harness findings.
- Inferred: superpowers and gsd-core avoid double ownership of a worktree by deferring creation to the harness when it has a tool and cleaning up only what they made. This rests on the superpowers findings above and the gsd-core findings in [Dispatch per harness and merging parallel work back](#dispatch-per-harness-and-merging-parallel-work-back).

## Slicing and size

**Units, order and parallel rules:**

- **superpowers.** "A task is the smallest unit that carries its own test cycle and is worth a fresh reviewer's gate." Coupling between tasks goes through a per-task Interfaces block ([superpowers `writing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/writing-plans/SKILL.md)). Parallel dispatch is for independent problems such as unrelated test failures, not plan tasks ([superpowers `dispatching-parallel-agents/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/dispatching-parallel-agents/SKILL.md)).
- **mattpocock.** A ticket is a "tracer bullet" vertical slice: "Each slice is sized to fit in a single fresh context window". Work proceeds on "the **frontier**: any ticket whose blockers are all done" ([skills `to-tickets/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/to-tickets/SKILL.md)).
- **elephant-goldfish-model.** The design holds a "**Single Implementation List**" of files, not tasks ([EGM `egm-draft/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-draft/SKILL.md)). The review standard asks for phases that each leave the code "stable, buildable, and testable" ([EGM `implementation-readiness-standard.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/resources/document_standards/implementation-readiness-standard.md)). Its parallel agents serve review and bootstrapping only ([EGM `egm-bootstrap/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-bootstrap/SKILL.md)).
- **spec-kit.** Tasks T001… sit in phases: Setup, Foundational, one per user story, Polish. The `[P]` marker goes only on tasks with "different files, no dependencies on incomplete tasks" ([spec-kit `templates/commands/tasks.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/tasks.md)). `/implement` runs "Tasks affecting the same files ... sequentially" ([spec-kit `implement.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/implement.md)). Sub-agents are a user prompt option ("/speckit.implement delegate each parallel [P] task to a sub-agent") ([spec-kit `docs/how-to/complex-features.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/docs/how-to/complex-features.md)).
- **OpenSpec.** "Tasks should be small enough to complete in one session" and ordered by dependency. Each task "MUST state how to verify completion" ([OpenSpec `schemas/spec-driven/schema.yaml`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/schemas/spec-driven/schema.yaml)). Apply loops over pending tasks in sequence ([OpenSpec `apply-change.ts`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/src/core/templates/workflows/apply-change.ts)).
- **gsd-core.** A plan holds 2–3 tasks: "**ALWAYS split if:** >3 tasks, multiple subsystems, or any task touching >5 files". Each phase plan "LEADS with one `type="tracer"` task" ([gsd-core `agents/gsd-planner.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-planner.md)). Its rule: "No overlap → can run parallel. File in multiple plans → later plan depends on earlier" ([gsd-core `planner-guidance.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/references/planner-guidance.md)). Waves run in sequence, and plans inside a wave run in parallel ([gsd-core `execute-phase.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase.md)).
- **BMAD.** "**A story's slices are the plan's tasks.**" On a large story, the first tasks are usually a tracer bullet, and the slices "never become tickets" ([BMAD `bmad-build/workflow.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/workflow.md)). The guide sizes a session: it "holds about 500 changed lines not counting tests" ([BMAD `bmad-agent-dev/workflow.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-agent-dev/workflow.md)). Implementation is "Sequential execution only" ([BMAD `step-03-implement.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-03-implement.md)).

**Small-work paths:**

- **superpowers.** A fully specified request is done directly: "Do it, and say what you did." A small change gets a short design, and "If it grows mid-task, stop, say so, and step up a size" ([superpowers `brainstorming/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/brainstorming/SKILL.md)).
- **mattpocock.** `implement` skips the integration branch, worktrees and merger subagent of `implement-spec`. No size threshold was found ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)).
- **elephant-goldfish-model.** `egm-lite` is "for small, rapid iterations, specification revisions, code refactors, and bug fixes". It skips the brainstorm, design doc and full review. It keeps a checklist, tests and a fresh-context diff review, and halts between phases for a user command ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)).
- **spec-kit.** The `bug` extension runs assess → fix → test and skips specify, plan, tasks and implement: "You do not need to run the SDD feature workflow first" ([spec-kit `docs/guides/bugfix.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/docs/guides/bugfix.md)).
- **OpenSpec.** "Bug fixes work exactly like features" ([OpenSpec `docs/examples.md`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/docs/examples.md)).
- **gsd-core.** `/gsd:quick` "Skips research, discussion, plan-checker, verifier" by default; flags add them back ([gsd-core `commands/gsd/quick.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/commands/gsd/quick.md)). `/gsd:fast` runs in the current context with no subagents or PLAN.md, for "tasks you could describe in one sentence and execute in under 2 minutes" ([gsd-core `commands/gsd/fast.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/commands/gsd/fast.md)).
- **BMAD.** The routes differ in approval and delegation: "`oneshot` writes a minimal plan and implements in the session, with no approval step. `full` ... waits for the user to approve it, then hands implementation to a subagent" ([BMAD `references/build.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-agent-dev/references/build.md)). `bmad-build-auto` uses "100 lines or fewer: oneshot. Otherwise: full", and oneshot picks one reviewer instead of four ([BMAD `bmad-build-auto/customize.toml`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build-auto/customize.toml)). Oneshot switches to `route: full` when it finds a gap ([BMAD `step-oneshot.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-oneshot.md)).

**Inferred conclusions:**

- Inferred: collisions are handled in two ways. One keeps files apart by declaration (gsd-core `files_modified`, spec-kit `[P]`). The other isolates by git and merges afterwards (mattpocock, gsd-core). gsd-core does both. This rests on the findings above.
- Inferred: the common size rule is the context window or session. mattpocock, OpenSpec, gsd-core and BMAD use it; superpowers sizes by review gate instead. This rests on the findings above.
- Inferred: every small path found keeps a written scope, tests or verification, and some review. Each skips the separate plan approval, the full design or parallel subagents. This rests on the small-path findings.

## Verification

**Test-first:**

- **superpowers requires it.** The rule: "NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST". Exceptions such as throwaway prototypes need the human's approval ([superpowers `test-driven-development/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/test-driven-development/SKILL.md)). Plans come in RED-GREEN order ([superpowers `executing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/executing-plans/SKILL.md)). The plugin's only hook is `SessionStart` (tested 2026-12-07: `cat hooks/hooks.json`).
- **superpowers contradicts itself on subagents.** Its subagent implementer prompt says "Write tests (following TDD if task says to)" ([superpowers `implementer-prompt.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/implementer-prompt.md)).
- **mattpocock requires it in `tdd`, by wording only.** The rule: "**Red before green.**" Tests go only at seams the user confirmed, and refactoring moves to review ([skills `tdd/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/tdd/SKILL.md)). `implement` calls `tdd` "where possible" ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)). Every `implement-spec` implementer calls it ([skills `implement-spec/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement-spec/SKILL.md)).
- **elephant-goldfish-model has no rule.** No skill mentions test-first (tested 2026-12-07: `grep -rn -i "test-first\|tdd\|red-green\|failing test" skills agents`). `egm-lite` implements, then runs "the project's test suite covering affected targets" ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)).
- **spec-kit makes tests optional.** The rule: "**Tests are OPTIONAL**: Only generate test tasks if explicitly requested". When tests are requested, "Write these tests FIRST, ensure they FAIL before implementation" ([spec-kit `tasks.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/tasks.md); [`tasks-template.md`](https://github.com/github/spec-kit/blob/be0c8d6/templates/tasks-template.md)).
- **OpenSpec does not address order.** Apply does not mention tests. The schema asks each task group to "land the tests and documentation its own work calls for" ([OpenSpec `schema.yaml`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/schemas/spec-driven/schema.yaml)).
- **gsd-core makes it opt-in, with a machine check.** `workflow.tdd_mode` defaults to `false` ([gsd-core `CONFIGURATION.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/docs/CONFIGURATION.md)). In TDD mode the executor must "require `RED_EVIDENCE_OK` before GREEN" from `gsd_run check tdd-red-evidence` ([gsd-core `references/tdd.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/references/tdd.md)).
- **BMAD does not address order.** The handoff says only "Read {plan_file} fully and implement it". A grep of `bmad-build` for test-first terms found nothing ([BMAD `bmad-build/customize.toml`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/customize.toml)).

**Checks before the worker reports done:**

- **superpowers.** The rule: "NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE". Its table includes "Agent completed | VCS diff shows changes" ([superpowers `verification-before-completion/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/verification-before-completion/SKILL.md)). `scripts/task-done` appends the ledger line "only if they pass": "A failing run records nothing" ([superpowers `executing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/executing-plans/SKILL.md)). The SDD implementer runs the full suite once before committing and writes RED and GREEN evidence to its report ([superpowers `implementer-prompt.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/implementer-prompt.md)).
- **mattpocock.** `implement` reads: "Run typechecking regularly, single test files regularly, and the full test suite once at the end." It gives no report format ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)).
- **elephant-goldfish-model.** `egm-lite` fixes mechanical failures but must "Never weaken or delete test assertions". It marks items `- [x]`, prints a test summary in chat, then prompts the user to type `review` ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)).
- **spec-kit.** `/implement` ends with "Validate that tests pass and coverage meets requirements", with no evidence format. Registered `after_implement` hooks must run before the report ([spec-kit `implement.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/implement.md)).
- **OpenSpec.** Apply runs no test, lint or build ([OpenSpec `apply-change.ts`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/src/core/templates/workflows/apply-change.ts)). The separate `verify` step searches code and runs no tests, and says "Never score a skipped check as passing" ([OpenSpec `verify-change.ts`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/src/core/templates/workflows/verify-change.ts)).
- **gsd-core.** Every task's `<verify>` holds an automated command ([gsd-core `gsd-planner.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-planner.md)). The executor appends `## Self-Check: PASSED` or `FAILED` after file and commit-ancestry checks ([gsd-core `gsd-executor.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-executor.md)). The phase verifier holds that "SUMMARY.md claims are not evidence" ([gsd-core `gsd-verifier.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-verifier.md)).
- **BMAD.** After the implementer returns, the parent judges "against the diff, not just the implementation subagent's report". It runs the plan's `## Verification` commands and audits that every matrix row has a test that ran and passed ([BMAD `step-03-implement.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-03-implement.md)). The plan prefers "the narrowest tests covering the changed files; the full suite only when the project's instructions ask for it" ([BMAD `plan-template.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/plan-template.md)).

**Harness hooks that run checks:**

- Claude Code: on `Stop`, exit 2 "Prevents Claude from stopping". `SubagentStop` and `TaskCompleted` block the same way. Hooks can be `command`, `http`, `mcp_tool`, `prompt` or an experimental `agent` ([Hooks reference, code.claude.com, read 2026-12-07, undated](https://code.claude.com/docs/en/hooks)).
- Codex: "Hooks are enabled by default". On `Stop`, `decision: "block"` turns the reason into a new prompt and "expects JSON on `stdout` when it exits `0`". `SubagentStop` can keep a subagent running. Codex calls tool hooks "a useful guardrail, not a complete enforcement boundary" ([Hooks, learn.chatgpt.com, read 2026-12-07, undated](https://learn.chatgpt.com/docs/hooks)).

**Inferred conclusions:**

- Inferred: only superpowers (`task-done`) and gsd-core (`check tdd-red-evidence`, in TDD mode) back test-first with anything beyond wording. This rests on the test-first findings.
- Inferred: superpowers, BMAD and gsd-core each put a check between the worker's report and acceptance that does not trust the report. This rests on the check findings.
- Inferred: the repositories disagree on suite size. Superpowers and mattpocock run the full suite once at the end; BMAD prefers the narrowest tests. This rests on the check findings.

## The user during implementation

- **superpowers runs without check-ins.** "Do not pause to check in with your human partner between tasks." Conflicts and plan defects are decided and recorded as `Ruling: <what you decided> — <why> — <what it costs if wrong>`. Only four things stop the run: "an irreversible or destructive operation; a security-sensitive action; a side effect outside this worktree ...; and a plan so broken that every path forward is a guess" ([superpowers SDD `SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/SKILL.md)). The user's last choice is the execution method, asked after the plan ([superpowers `writing-plans/SKILL.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/writing-plans/SKILL.md)).
- **mattpocock has no stop during the run.** `implement` asks only about an ambiguous ticket reference ([skills `implement/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement/SKILL.md)). `implement-spec` says nothing about stopping for the user ([skills `implement-spec/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement-spec/SKILL.md)). The one human gate is `tdd`'s rule "No test is written at an unconfirmed seam" ([skills `tdd/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/tdd/SKILL.md)). Neither skill says what to do when a ticket is wrong.
- **elephant-goldfish-model `egm-lite` runs only on command.** It halts "if an error repeats, if fixing one failure introduces a new failure, if convergence stalls, or if a fix requires actions or targets outside the approved checklist". It ends with a halt for the `review` command ([EGM `egm-lite/SKILL.md`, e295575](https://github.com/google/elephant-goldfish-model/blob/e295575/skills/egm-lite/SKILL.md)).
- **spec-kit asks once, before any code.** The question is "Do you want to proceed with implementation anyway? (yes/no)", asked on unchecked checklists. After that it reports progress and halts on a failed non-parallel task ([spec-kit `implement.md`, be0c8d6](https://github.com/github/spec-kit/blob/be0c8d6/templates/commands/implement.md)).
- **OpenSpec pauses on listed conditions.** Its list: "Task is unclear → ask for clarification; Implementation reveals a design issue → suggest updating artifacts; A task needs work beyond what the spec and tasks describe ... → surface the added scope and ask" ([OpenSpec `apply-change.ts`, 7413e41](https://github.com/Fission-AI/OpenSpec/blob/7413e41/src/core/templates/workflows/apply-change.ts)).
- **gsd-core classifies deviations.** Rules 1–3 auto-fix bugs, missing critical functionality and blockers. Rule 4 stops: "**Ask about architectural changes** ... **User decision required.**" A tie goes to Rule 4 ([gsd-core `gsd-executor.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/agents/gsd-executor.md)). Human verification is batched at phase end by default (#3309) ([gsd-core `references/checkpoints.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/references/checkpoints.md)).
- **gsd-core `yolo` mode.** `mode: yolo` "auto-approves decisions" ([gsd-core `CONFIGURATION.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/docs/CONFIGURATION.md)). Even then, "`gate="blocking-human"` is never auto-approved". A decision with no `auto_select` "escalates to a human instead of guessing" ([gsd-core `checkpoints.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/references/checkpoints.md)).
- **BMAD offers two choices at plan approval.** They are "**Approve and continue**" and "**Approve and stop**", and after approval `<frozen-after-approval>` "only the human can change" ([BMAD `step-02-plan.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-02-plan.md)).
- **BMAD review findings decide who acts.** An `intent_gap` reverts the code and loops "back to the human". A `bad_plan` is amended by the agent with a change-log entry. More than 5 loops escalate to the human ([BMAD `step-04-review.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build/step-04-review.md)).
- **BMAD `bmad-build-auto` never asks.** It halts with status `blocked` on an intent gap: "do not guess" ([BMAD `bmad-build-auto/step-03-implement.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build-auto/step-03-implement.md)).

**What the harnesses offer for questions and steering:**

- Claude Code removes `AskUserQuestion` from every non-fork subagent; forks "skip both filters and receive their parent conversation's exact tool pool". Background subagents surface permission prompts in the main session and name the subagent asking. The user stops a subagent from `/tasks` or types into its transcript, and Claude resumes it with `SendMessage` ([Sub-agents docs, code.claude.com, read 2026-12-07, undated; newest version cited v2.1.319](https://code.claude.com/docs/en/sub-agents)).
- In Claude Code, "A message from an agent doesn't count as your approval for a pending permission prompt" (same page).
- Codex `request_user_input` "can only be used by the root thread" ([`request_user_input.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/core/src/tools/handlers/request_user_input.rs)). It works only in Plan mode unless `default_mode_request_user_input`, an under-development flag that is off by default, is on ([`features/src/lib.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/features/src/lib.rs)).
- Codex subagent "approval requests can surface from inactive agent threads". Non-interactively, such an action fails back to the parent. `/subagents` switches threads in the CLI, and the web sidebar has no per-subagent stop or steer ([Subagents, learn.chatgpt.com, read 2026-12-07, undated](https://learn.chatgpt.com/docs/agent-configuration/subagents)).

**Inferred conclusions:**

- Inferred: superpowers is the only one that tells the agent to resolve plan defects without the user. This rests on the superpowers, OpenSpec, gsd-core and BMAD findings.
- Inferred: BMAD and gsd-core draw the same line. Fixes inside the approved intent or architecture run alone; changes to it go to the user. This rests on the BMAD review and gsd-core Rule 4 findings.
- Inferred: a non-fork subagent's question must travel back to the top-level agent as a status, which asks the user. That holds in both harnesses, except for a Claude Code fork, which keeps `AskUserQuestion`. This rests on the Claude Code and Codex findings above.

## Reported problems

The searches sorted by newest, so they reach back to about September 2026 only.

**Workers claiming done after the wrong check:**

- superpowers #2660, open, 2026-11-04: audit fixes were applied without the verification skill, and the summary claimed completion. A second user reported "checked, 0 issues" rounds while features had been lost. A collaborator asked whether it reproduces on v7.0.2 ([obra/superpowers#2660](https://github.com/obra/superpowers/issues/2660)).
- superpowers #2697, open, 2026-11-13: tests were picked by grepping changed paths, which missed a backend test, and CI failed ([obra/superpowers#2697](https://github.com/obra/superpowers/issues/2697)).
- mattpocock #1517, closed 2026-12-01: every Go test skipped, and the run was read as green ([mattpocock/skills#1517](https://github.com/mattpocock/skills/issues/1517)).

**Long orchestrator sessions:**

- mattpocock #1340, open, 2026-10-28: one `implement-spec` chat ran about 12 hours. Near the end, the orchestrator "invented 'safe defaults'". Status lived in chat, so a stop could not be resumed ([mattpocock/skills#1340](https://github.com/mattpocock/skills/issues/1340)).
- mattpocock #1377, closed: in Codex, the parent implemented tickets itself and compacted three times. The owner's triage says #1341 and #1342 fixed it ([mattpocock/skills#1377](https://github.com/mattpocock/skills/issues/1377)).
- superpowers #2696, open, 2026-11-13: an executor given ten items died on a rate limit and left nothing recoverable ([obra/superpowers#2696](https://github.com/obra/superpowers/issues/2696)).
- superpowers #2751, open, 2026-11-26: an SDD run spent most of 2h13m waiting, because the orchestrator polled with sleep loops ([obra/superpowers#2751](https://github.com/obra/superpowers/issues/2751)).

**Worktrees and shared state:**

- superpowers #2706, open, 2026-11-15: "merge and clean up" deleted never-committed worktree files in 24 of 24 runs. `executing-plans` committed to main without consent in 21 of 21 runs ([obra/superpowers#2706](https://github.com/obra/superpowers/issues/2706)).
- gsd-core #6917, open, 2026-11-30: a refused wave merge can reset unrelated uncommitted files to HEAD. A collaborator reproduced it on `next` ([open-gsd/gsd-core#6917](https://github.com/open-gsd/gsd-core/issues/6917)).
- mattpocock #1417, closed 2026-11-11: each worktree started with no `node_modules` or gitignored `.env.local`, and the skill had no setup step ([mattpocock/skills#1417](https://github.com/mattpocock/skills/issues/1417)).
- BMAD #3411, open, 2026-12-05: `tickets.py` writes without a lock, so parallel agents lose entries. A collaborator called it "definitely a real problem" ([BMAD-METHOD#3411](https://github.com/bmad-code-org/BMAD-METHOD/issues/3411)).
- BMAD #3324, closed 2026-12-03: a worktree nested in `.claude/worktrees/<name>` picked up the main checkout. The fix, #3326, is merged to `dev`; whether it is in v7.2.1 was not checked ([BMAD-METHOD#3324](https://github.com/bmad-code-org/BMAD-METHOD/issues/3324)).

**Merge-back and check scope in mattpocock `implement-spec`:**

- #1446, open, 2026-11-18, filed by the owner: all 10 merger subagents in a ten-ticket run found no conflicts. The triage brief says implementers should fast-forward and a merger should be spawned only on failure ([mattpocock/skills#1446](https://github.com/mattpocock/skills/issues/1446)).
- #1447, open, 2026-11-18: implementers and mergers ran the full check suite. The triage brief says to run the pre-commit hook plus the touched tests and leave the full suite to CI ([mattpocock/skills#1447](https://github.com/mattpocock/skills/issues/1447)).

**Size mismatch:**

- superpowers #2753, open, 2026-11-27, asks for a fast-track mode for single-file changes ([obra/superpowers#2753](https://github.com/obra/superpowers/issues/2753)).
- mattpocock #1512, open, 2026-11-30: a 6-line change still started two review subagents, at about 43k tokens ([mattpocock/skills#1512](https://github.com/mattpocock/skills/issues/1512)).

**Plan amendment without the user:**

- BMAD #2999, open, 2026-09-29, asks that `bmad-build` halt for approval rather than amend a bad plan itself. A collaborator points to PR #3281, merged to `dev` ([BMAD-METHOD#2999](https://github.com/bmad-code-org/BMAD-METHOD/issues/2999)).

**Elephant-goldfish-model:**

- A search for `tdd` found no issue (tested 2026-12-07: `gh issue list -R google/elephant-goldfish-model --state all --search "tdd sort:created-desc"`). A search for `implement code` found #436, open, "Check an implementation against its approved design" ([google/elephant-goldfish-model#436](https://github.com/google/elephant-goldfish-model/issues/436), title only).
- #295, open, 2026-11-04, asks for code review before commits, because "EGM's review loop focuses on documents" ([google/elephant-goldfish-model#295](https://github.com/google/elephant-goldfish-model/issues/295)).

**Claude Code** (none of the reports opened has a maintainer reply):

- #109707, open, 2026-11-13: "parallel agents on one tree need exclusive file ownership" ([anthropics/claude-code#109707](https://github.com/anthropics/claude-code/issues/109707)).
- #114527, open, 2026-12-06: 12 background agents launched at once hit the usage limit ([anthropics/claude-code#114527](https://github.com/anthropics/claude-code/issues/114527)).
- #113451, open, 2026-12-02, on 2.1.332: with about 30 background agents, the model sometimes ignored completion notifications ([anthropics/claude-code#113451](https://github.com/anthropics/claude-code/issues/113451)).
- #113624, open, 2026-12-02: on Linux every `isolation: "worktree"` Agent call fails before the subagent starts ([anthropics/claude-code#113624](https://github.com/anthropics/claude-code/issues/113624)).
- #113772, open, 2026-12-03, Desktop: a recycled worktree branches from a stale local `main` ([anthropics/claude-code#113772](https://github.com/anthropics/claude-code/issues/113772)).

**Codex** (none of the reports opened has a maintainer reply):

- #66097, open, 2026-12-07: deleting a managed worktree from the CLI can discard untracked files ([openai/codex#66097](https://github.com/openai/codex/issues/66097)).
- #65766, open, 2026-12-04, on 0.172.0: three subagents exhausted the 5-hour allowance in 4 minutes ([openai/codex#65766](https://github.com/openai/codex/issues/65766)).
- #64539, open, 2026-11-29: in MultiAgentV2, `spawn_agent` takes `task_name`, but its validation error names `agent_name` ([openai/codex#64539](https://github.com/openai/codex/issues/64539)).

**Practitioners, March–April 2026:**

- Addy Osmani: "Never let two agents edit the same file," and "Don't run more agents than you can meaningfully review" ([The Code Agent Orchestra, 2026-03-26](https://addyosmani.com/blog/code-agent-orchestra/)).
- Batty: nothing merges until tests pass in the agent's worktree. The author says this cut "agent broke something" incidents by about 80% ([dev.to, 2026-04-04](https://dev.to/battyterm/5-lessons-from-running-ai-coding-agents-in-parallel-53on)).
- Dustin: subagents work "best as researchers, not implementers" ([dev.to, March 2026](https://dev.to/duske/agentic-engineering-lessons-learned-vol-2-7mh)).

**Inferred conclusions:**

- Inferred: the "claims done" reports share one mechanism: the check that ran was not the check that mattered. This rests on superpowers #2660 and #2697 and mattpocock #1517.
- Inferred: the worktree reports concern setup, destructive cleanup and state outside the worktree. None of the reports opened says agents in separate worktrees overwrote each other's code. This rests on the worktree reports above.

## Harness mechanisms for subagents, parallel sessions, teams and cloud tasks

**Claude Code** (CHANGELOG at v2.1.337; docs live and undated, read 2026-12-07):

- Subagents are Markdown files with YAML frontmatter, spawned through the Agent tool with `subagent_type`. Frontmatter fields include `tools`, `model`, `permissionMode`, `hooks`, `maxTurns`, `skills`, `background` and `isolation` ([Sub-agents docs](https://code.claude.com/docs/en/sub-agents)).
- A non-fork subagent starts blank: "It doesn't see your conversation history". It gets its own system prompt, the task message, CLAUDE.md and a git status snapshot. "only the relevant summary returns to your main conversation" (same page).
- A fork (`subagent_type: "fork"`) "sees the same system prompt, tools, model, and message history as its parent". "Fork mode is on by default from Claude Code v2.1.302, and in an interactive terminal session from v2.1.232" (same page).
- "With nothing configured, a subagent ... starts in the background." Its results arrive "as a completion notification in a later turn". In interactive, VS Code and desktop sessions, Claude can wait for a subagent only with fork mode off (same page).
- The cap on concurrent subagents is 20 by default, since v2.1.217 ([CHANGELOG, v2.1.337](https://github.com/anthropics/claude-code/blob/v2.1.337/CHANGELOG.md)). Subagents nest "up to three layers below the main conversation" ([Sub-agents docs](https://code.claude.com/docs/en/sub-agents)).
- "A subagent starts in the main conversation's current working directory." Without `isolation: worktree` it shares the checkout (same page).
- Agent teams are "experimental and disabled by default", enabled with `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`. Teammates share a task list and mailboxes, and "The lead's conversation history does not carry over" ([Agent teams docs](https://code.claude.com/docs/en/agent-teams)).
- The teams page advises: "Two teammates editing the same file leads to overwrites. Break the work so each teammate owns a different set of files." Single sessions or subagents suit "sequential tasks, same-file edits, or work with many dependencies" better. Teams do not spawn under `-p` (same page).
- Each cloud session runs "in an isolated, Anthropic-managed VM". It clones "your current directory's GitHub remote at your current branch, not your local checkout, so push first", and pushes its changes to a branch ([Cloud docs](https://code.claude.com/docs/en/claude-code-on-the-web)).
- Since v2.1.326, `ExitWorktree` refuses removal while a background subagent may run in the worktree ([CHANGELOG, v2.1.337](https://github.com/anthropics/claude-code/blob/v2.1.337/CHANGELOG.md)).

**Codex at rust-v0.174.0** (source at commit 2d42293, committed 2026-12-03):

- There are two multi-agent tool sets ([`features/src/lib.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/features/src/lib.rs)):
  - `multi_agent` (v1) is `Stage::Deprecated, default_enabled: true`.
  - `multi_agent_v2` is `Stage::Stable, default_enabled: false`.
- The two `spawn_agent` versions have opposite fork defaults ([`multi_agents_spec.rs`, rust-v0.174.0](https://github.com/openai/codex/blob/rust-v0.174.0/codex-rs/core/src/tools/handlers/multi_agents_spec.rs)):
  - v1 `fork_context`: "false or omitted starts with only the initial prompt".
  - v2 `fork_turns`: "Defaults to `all`; use `none` to start without parent history".
- The v2 child "will have the same tools as you and the ability to spawn its own subagents", and "its final answer will be provided to you when it finishes" (same file).
- The v1 description bars spawning unless asked: "Do not spawn sub-agents unless the user or applicable AGENTS.md/skill instructions explicitly ask". For code edits it says "decompose work so each delegated task has a disjoint write set" (same file).
- No multi-agent page exists in `codex-rs/docs/` at the tag (tested 2026-12-07: `grep -rln -i "subagent\|spawn_agent\|multi_agent" docs`). `learn.chatgpt.com/docs/subagents` returned 404 (tested 2026-12-07); the subagents page is at `learn.chatgpt.com/docs/agent-configuration/subagents`, cited in [The user during implementation](#the-user-during-implementation).
- Cloud: "Each task has its own workspace and can keep working while your computer is asleep" ([Codex Cloud docs, learn.chatgpt.com, read 2026-12-07, undated](https://learn.chatgpt.com/docs/cloud)).

**Third-party sources on the Codex fork default:**

- superpowers says the v2 default `"all"` "copies your entire transcript into the child" ([superpowers `codex-tools.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/using-superpowers/references/codex-tools.md)).
- mattpocock says forking is what "some harnesses (Codex) do by default" ([skills PR #1341](https://github.com/mattpocock/skills/pull/1341)).
- Both agree with the v2 spec. The v1 default, which is the one enabled by default, starts fresh.

**Inferred conclusions:**

- Inferred: a skill text that says "hand the slice to a subagent" gets different starting context in Codex depending on which multi-agent flag the user has on. This rests on the two `spawn_agent` defaults.
- Inferred: no per-subagent worktree was found in the Codex tool specs read. The v1 text's "forked workspace" could not be tied to a separate checkout, so Codex subagents should be taken to share the working tree. This rests on the tool specs and the missing docs page.
- Inferred: with fork mode on by default, a Claude Code interactive or desktop session cannot block on a subagent. It gets the result as a later-turn notification. This rests on the fork and background findings.

## Dispatch per harness and merging parallel work back

**gsd-core selects dispatch by declared isolation, not by runtime name** ([gsd-core `executor-isolation-dispatch.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase/steps/executor-isolation-dispatch.md)). The fragment says: "**never add a `RUNTIME = "codex"` test to the scheduler.**" The three modes:

| `ISOLATION` | Runtimes | What happens |
| --- | --- | --- |
| `harness-worktree` | Claude Code, Cursor | GSD passes `isolation="worktree"` (Claude Code); the harness creates the worktree and "GSD runs no git" |
| `orchestrator-worktree` | Codex, opencode, Kimi | GSD creates the worktree and process-spawns `codex exec --cd <worktree>`; "the orchestrator performs every git operation" |
| `none` | Any, when `use_worktrees` is false | Plans run "inline, sequentially" |

- The Codex mapping comes from its capability file: `"orchestratorExec": {"command": "codex", "args": ["exec"], "cwdFlag": "--cd", ...}` ([gsd-core `capabilities/codex/capability.json`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/capabilities/codex/capability.json)). The dispatch fragment gives the reason as "the Codex `workspace-write` sandbox constraint".
- An unknown or undeclared isolation "degrades to `none`, never to an unsafe parallel path". Worktrees are created "**one plan at a time** (`git worktree add` races on `.git/config.lock`)" (dispatch fragment).
- GSD names its own worktrees `${ORCH_ROOT}/.claude/worktrees/agent-p<plan>-<epoch>`, on branch `worktree-agent-p<plan>-<epoch>` (dispatch fragment).
- The Codex child gets the executor instructions inlined verbatim, because "the process-spawned child has NO host subagent machinery". It must not update STATE.md or ROADMAP.md (dispatch fragment).
- Each wave merges before the next wave forks, through `gsd_run query worktree.cleanup-wave` ([gsd-core `execute-phase.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase.md)). The code merges each entry with `--no-ff`. On failure it aborts, marks the entry `merge_failed` and continues, unless the repo is still mid-merge ([gsd-core `src/worktree-safety.cts`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/src/worktree-safety.cts)).
- The prose disagrees with that code. The dispatch fragment says the merge loop "stops the wave and retains the worktree on conflict", while the code isolates the failed entry and goes on. The fragment last changed 2026-12-05 and the code 2026-12-06.
- A post-merge build and test gate catches semantic conflicts, since "add/add conflicts in shared files ... can silently drop code" ([gsd-core `execute-phase.md`, b9c2760](https://github.com/open-gsd/gsd-core/blob/b9c2760/gsd-core/workflows/execute-phase.md)).
- The `files_modified` scope check at merge "is advisory and never blocks". The `files_deleted` check is not advisory (dispatch fragment).

**mattpocock `implement-spec` gives the merger no procedure:**

- Step 5 is the whole merger instruction: "merge its work to the integration branch with a **merger subagent**". Nothing else mentions conflicts (tested 2026-12-07: grep for `merger|conflict` across `skills/`) ([skills `implement-spec/SKILL.md`, 3e16bfa](https://github.com/mattpocock/skills/blob/3e16bfa/skills/engineering/implement-spec/SKILL.md)).
- The changelog says each implementer "merges the integration tip into its own branch before reporting done, so each merge is a fast-forward" ([skills CHANGELOG, #1120](https://github.com/mattpocock/skills/blob/3e16bfa/CHANGELOG.md)).

**BMAD carries parallelism only at the level of whole runs:**

- `bmad-build-auto` is "an internal single-ticket worker" ([BMAD `help/unattended-builds.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmad-build-auto/help/unattended-builds.md)). It "never picks the next story on its own or loops across a backlog" ([BMAD `docs/build/autonomous-development-loops.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/docs/build/autonomous-development-loops.md)).
- For parallel runs, the help page advises capping "concurrent parallel epics around 2–4" or using `bmad-loop`. `bmad-loop` is not in the repository; its README lists it as a separate repository, [bmad-code-org/bmad-loop](https://github.com/bmad-code-org/bmad-loop) (README at 5b9138e, line 66) ([BMAD `multi-engineer-teams.md`, 5b9138e](https://github.com/bmad-code-org/BMAD-METHOD/blob/5b9138e/skills/method/bmod-method/help/multi-engineer-teams.md)).

**superpowers prevents collisions by planning, with no merge-back:**

- A pre-flight scan runs "once, before dispatching Task 1". Its output is a table with "One row for every pair of tasks that share a file or an interface". Each finding gets a ruling, with "the spec is the binding authority" ([superpowers `references/preflight.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/references/preflight.md)).
- Report handling depends on status ([superpowers `references/handling-reports.md`, 22f0b46](https://github.com/obra/superpowers/blob/22f0b46/skills/subagent-driven-development/references/handling-reports.md)):
  - DONE_WITH_CONCERNS: concerns about correctness or scope are fixed before review.
  - NEEDS_CONTEXT: the controller adds context and re-dispatches.
  - BLOCKED: more context, a more capable model, a smaller task, or a ruled plan correction.
  - All three: "**Never** ignore an escalation or force the same model to retry without changes".

**Inferred conclusions:**

- Inferred: for a workflow that must run in both harnesses, gsd-core is two dispatch paths over one merge path. The harness owns worktree creation on Claude Code; the orchestrator owns it on Codex. This rests on the ISOLATION table and the capability files.
- Inferred: mattpocock moves conflict resolution into each ticket's worktree. The skill does not say what happens when the integration branch moves between an implementer's merge-in and the merger's merge. This rests on the step-4 text and the #1120 changelog line.

## Reported problems read in full, and their fix state

**spec-kit:**

- #5632, open, 2026-11-30, no comments: `/speckit-tasks` treats tests as optional even when the constitution requires test-first. "Those local edits are overwritten on the next `specify init` or upgrade" ([github/spec-kit#5632](https://github.com/github/spec-kit/issues/5632)). The rule is unchanged at the v1.4.8 head, line 148: "**Tests are OPTIONAL**" (tested 2026-12-07: `gh api --method GET "repos/github/spec-kit/contents/templates/commands/tasks.md?ref=main"` piped to `grep -n OPTIONAL`).
- #5431, open, 2026-11-15, proposes a `fresh-eyes` preset built on elephant-goldfish-model, where fresh subagents judge and `/speckit.implement` stays in the main session. A collaborator replied on 2026-11-16 that "you can already do a fresh command execution inside of your coding agent" and invited an externally hosted preset ([github/spec-kit#5431](https://github.com/github/spec-kit/issues/5431)).

**Precedents and fixes** ("in the release" means v1.3.2 for mattpocock, v7.0.2 for superpowers, v2.1.337 for Claude Code):

| Item | State | What it names or changes | In the release? |
| --- | --- | --- | --- |
| [mattpocock #1341](https://github.com/mattpocock/skills/pull/1341) | PR merged 2026-10-29 10:24 UTC | Every subagent starts with a fresh context window, not a fork | Yes |
| [mattpocock #1342](https://github.com/mattpocock/skills/pull/1342) | PR merged 2026-10-29 10:42 UTC | A fresh implementer per ticket and for review fixes; mergers stay reusable | No; main only |
| [mattpocock #1478](https://github.com/mattpocock/skills/pull/1478) | PR merged 2026-11-30 | `implement` commits first, then reviews | No; main only |
| [superpowers #2186](https://github.com/obra/superpowers/issues/2186) | Open since 2026-08-21 | Verification has no positive control; reported is not verified | No |
| [superpowers #2286](https://github.com/obra/superpowers/issues/2286) | Open since 2026-09-11 | Verification never asks where evidence came from | No |
| [superpowers #2451](https://github.com/obra/superpowers/issues/2451) | Open since 2026-10-03 | The final report should come from a plan-to-diff mapping | No |
| [claude-code #97129](https://github.com/anthropics/claude-code/issues/97129) | Closed not planned by a bot, 2026-12-06 | A dozen parallel subagents exhausted the usage limit | No fix |
| [claude-code #97139](https://github.com/anthropics/claude-code/issues/97139) | Closed not planned by a bot, 2026-12-05 | An unverified claim was passed to subagents as fact | No fix |

- mattpocock v1.3.2 was published 2026-10-29 10:27:41 UTC, between the #1341 and #1342 merges. Its notes cite only #1341 (tested 2026-12-07: `gh release list -R mattpocock/skills -L 4`; `gh release view v1.3.2 -R mattpocock/skills --json body`).
- At tag v1.3.2, `implement` still reviews before committing: line 15 "call the Skill tool with "code-review"", line 17 "Commit your work". At main `3e16bfa` it commits first (tested 2026-12-07: `gh api --method GET ".../implement/SKILL.md?ref=v1.3.2"` and `ref=3e16bfa`).
- superpowers maintainers keep #2186 open as a tracker. "wording for this skill is written by the maintainers with eval gating, so no PR is needed" ([obra/superpowers#2186, arittr, 2026-10-21](https://github.com/obra/superpowers/issues/2186)). At v7.0.2, `verification-before-completion` has no provenance or positive-control text (tested 2026-12-07: `gh api` on the file at `ref=v7.0.2` piped to `grep -iE 'provenance|plan-to-diff|positive control|diff'`).

**Discussions** (newest 100 threads per repository; superpowers has Discussions disabled):

- **elephant-goldfish-model #367**, 2026-11-08: "nothing in the flow runs the result". One user's only post-code check was the drift report, which "didn't run anything". There is no maintainer reply ([EGM discussion #367](https://github.com/google/elephant-goldfish-model/discussions/367)).
- **spec-kit #4775**, 2026-09-28: the maintainer said "Spec Kit does not default to stopping `implement` midway through `tasks.md` for a design decision". He pointed to scoping one task or using an implement preset ([spec-kit discussion #4775, mnriem, 2026-09-29](https://github.com/github/spec-kit/discussions/4775)).
- **gsd-core #276** and **#2616**: worktree subagents miss plan updates, because only the primary checkout carries a gitignored `.planning/` ([gsd-core #276, 2026-05-25](https://github.com/open-gsd/gsd-core/discussions/276); [#2616, 2026-08-22](https://github.com/open-gsd/gsd-core/discussions/2616)).
- **mattpocock #1091**, 2026-09-17: on 173 headless sessions, "`mattpocock-skills:tdd` was called 0 times". "The bare `code-review` resolved to the built-in review in 36 sessions" ([mattpocock/skills discussion #1091](https://github.com/mattpocock/skills/discussions/1091)).
- **mattpocock #1023**, 2026-09-03: `implement` commits "straight onto `main`/`master`". At main `3e16bfa` it still commits "to the current branch" ([mattpocock/skills discussion #1023](https://github.com/mattpocock/skills/discussions/1023)).
- **mattpocock #1136** runs `/implement` per ticket "in a fresh headless Claude Code session, in its own worktree", from an outer loop ([mattpocock/skills discussion #1136](https://github.com/mattpocock/skills/discussions/1136)). **BMAD #1259** answers the same question with an outside script ([BMAD discussion #1259](https://github.com/bmad-code-org/BMAD-METHOD/discussions/1259)).

**Inferred conclusions:**

- Inferred: a user on the released mattpocock v1.3.2 still gets `implement` reviewing an empty diff, and an `implement-spec` that does not ask for a fresh implementer per ticket. This rests on the tag reads.
- Inferred: fan-out size and the truth of a subagent's brief are left to skill text, since Claude Code closed both reports without a fix. This rests on #97129 and #97139.

## Open questions

- **Codex subagent isolation.** Whether a Codex subagent can get its own worktree or checkout at rust-v0.174.0 was not confirmed. The Codex subagents docs page was not read for isolation, and `multi_agents/spawn.rs` was not read for sandbox or workspace handling. The answer could change the harness row of the Answer.
- **Codex cloud tasks.** How cloud tasks name branches, and whether they can be steered or ask questions mid-run, was not found. The cloud page did not cover it, and `codex-rs/cloud-tasks*` was not read.
- **Harness fixes.** Whether any Claude Code or Codex issue cited above is fixed in v2.1.337 or rust-v0.174.0 was not checked against changelogs. The Claude Code hooks and sub-agents pages are undated and cite versions up to v2.1.319, not v2.1.337.
- **BMAD fixes.** Whether BMAD fixes #3326 and #3281, merged to `dev`, are in v7.2.1 was not checked.
- **BMAD parallel runs.** `bmad-loop`, the orchestrator BMAD names for parallel unattended runs, is a separate repository, `bmad-code-org/bmad-loop`, that was not read.
- **gsd-core sequential gate.** gsd-core's `per-plan-worktree-gate.md` and `post-merge-gate.md` were not read in full, so exactly when a plan is forced sequential is unconfirmed.
- **mattpocock merge.** The merger subagent's merge command, its conflict handling and whether merges are serialized were looked for and not found in `implement-spec`, its Codex metadata or the changelog.
- **Older reports.** Issue searches sorted by newest and reach back to about 2026-09. Older reports, and discussion bodies beyond title filters, were not reached.

## Method

- The user confirmed the brief. Sub-questions 7 to 9 were added after confirmation and ran as a second round.
- Nine researchers ran on the `opus` model in Claude Code, because the project's model table (`docs/workflow/models.md`) has no row for research.
- Notes 1 to 6 answer sub-questions 1 to 6: orchestration, isolation, slicing and size, verification, the user during implementation, and reported problems.
- Notes 7 covers the first-party Claude Code and Codex docs, CHANGELOG and source. Notes 8 covers dispatch per harness and merge-back in BMAD, gsd-core, mattpocock and superpowers. Notes 9 covers the reported problems read in full, their fix state, and the Discussions.
- The repositories were read from shallow or blob-filtered clones at the commits in the frontmatter, on 2026-12-07. Codex source was read from a clone at tag `rust-v0.174.0`. Issues, pull requests, releases and Discussions were read with `gh`. All access was read-only, and the clones were deleted afterwards.
- Nothing in Claude Code or Codex was run. Harness mechanisms come from docs, changelogs, source and issues.
- mattpocock/skills, elephant-goldfish-model and gsd-core were read at default-branch heads ahead of their latest release. Release tags were read only where the notes say so.
- A checker on 2026-12-07 confirmed the latest releases match `versions`, reran the repository quotes at the pinned commits, the Codex source at the tag, the Claude Code and Codex docs pages, and the issue states and dates. It narrowed the `AskUserQuestion` claims to non-fork subagents, corrected the gsd-core change dates and the Codex worktree citation, and replaced the not-found claims on the Codex subagents page, `bmad-loop` and EGM issues. It did not reread practitioner posts, Discussions, the Claude Code CHANGELOG or cloud docs, or issue bodies and comments.
