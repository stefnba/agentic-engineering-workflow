---
question: "How do the seven reference repositories (obra/superpowers, mattpocock/skills, google/elephant-goldfish-model, github/spec-kit, Fission-AI/OpenSpec, open-gsd/gsd-core, bmad-code-org/BMAD-METHOD) behave when installed into a monorepo with several packages or apps, compared with a single-package repository, if they treat the two differently at all?"
researched: "2026-11-28"
versions: "obra/superpowers 22f0b46 (v7.0.2); mattpocock/skills bbadaa6 (1.3.2); google/elephant-goldfish-model 4693375; github/spec-kit f201054 (1.4.5); Fission-AI/OpenSpec dff0188 (2.2.0); open-gsd/gsd-core 7356d81 (1.23.0); bmad-code-org/BMAD-METHOD e435a22 (v6.12.0 plus the unreleased v7 rework); Claude Code v2.1.332; Codex CLI rust-v0.172.0"
---

# Monorepo handling in seven agent workflow repositories and in Claude Code and Codex

## Answer

- **Most of the seven keep one root-level set of files in a monorepo, the same as in a single repository.** Only spec-kit documents a separate project per package. OpenSpec supports one per package but advises one root. mattpocock/skills changes only its glossary and ADR layout.
- **None reads workspace configuration to route work or commands to a package.** Work is tied to a package by the launch folder, a user-given path, a ticket or the paths a plan names. Per-package commands come from the agent or the user, except EGM's bootstrap and gsd-core's planner.
- **Users report the same fault in spec-kit, OpenSpec and BMAD: every artifact lands at one root, and they want a folder per package.** spec-kit shipped fixes (nearest `.specify/`, `SPECIFY_INIT_DIR`, a monorepo guide). OpenSpec tells users to run `openspec init` per project, and its PR to connect roots is still open. BMAD closed two monorepo PRs unmerged, one as too much complexity. Superpowers and mattpocock/skills have a few issues and PRs set in a monorepo, and none asks for a folder per package.
- **The two harnesses differ on files below the launch folder.** Claude Code loads ancestor `CLAUDE.md` files at launch and subfolder files, rules and skills on demand, a trigger with many open bugs. Codex reads `AGENTS.md` and `.agents/skills` only from the project root down to the launch folder, never below. Inferred, from those two findings: root-level files are the only ones both harnesses load from any launch folder in the repository.
- **The evidence is code and docs read at one commit per repository; nothing was run in a monorepo.** It is thin for BMAD, whose monorepo guidance is unreleased, and for OpenSpec stores, which are beta. It is split inside spec-kit, whose agent-context update ignores its own root resolution.

| Repository                     | Monorepo treated differently                | Where context and work files go                                                                          | How work is tied to a package                  | Per-package commands                                                 |
| ------------------------------ | ------------------------------------------- | -------------------------------------------------------------------------------------------------------- | ---------------------------------------------- | -------------------------------------------------------------------- |
| obra/superpowers               | No                                          | Fixed root paths under `docs/superpowers/` and `.worktrees/`                                             | By subsystem or sub-project, not package       | No; one root test command                                            |
| mattpocock/skills              | Glossary and ADRs only, on monorepo signals | One root instructions file; root `GLOSSARY-MAP.md` pointing to per-context `GLOSSARY.md` and `docs/adr/` | The skill infers the context, else asks        | No                                                                   |
| google/elephant-goldfish-model | Not by name                                 | A `README.md` contract per directory in any tree; drafts in the working directory                        | The path the user gives                        | Bootstrap only: nearest-ancestor manifest                            |
| github/spec-kit                | Yes, documented                             | Per member project: `.specify/`, `specs/`, constitution, skills, context file                            | Launch folder, or `SPECIFY_INIT_DIR`           | No; the agent fills a Testing field                                  |
| Fission-AI/OpenSpec            | Two supported layouts                       | One root `openspec/`, or an unconnected `openspec/` per package                                          | Spec domain folder, nearest root, or `--store` | No; one free-text `context` per root                                 |
| open-gsd/gsd-core              | Only for several git repositories           | One root `.planning/`                                                                                    | Plan file paths; `--paths` for mapping         | Planner writes per-task commands; gates run one project-wide command |
| bmad-code-org/BMAD-METHOD      | Guidance only, unreleased                   | One `_bmad/` and output folder at the root; per-component `AGENTS.md` under strict conditions            | The ticket names its projects                  | From the `AGENTS.md` project-context block                           |

## obra/superpowers, mattpocock/skills and google/elephant-goldfish-model

**obra/superpowers** treats both cases the same.

- Specs go to `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md` ([brainstorming/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/brainstorming/SKILL.md)), and plans to `docs/superpowers/plans/` ([writing-plans/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/writing-plans/SKILL.md)). User preferences override both.
- Worktrees "default to `.worktrees/` at the project root" ([using-git-worktrees/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/using-git-worktrees/SKILL.md)).
- It reads instructions files only as a precedence rule and never writes one ([using-superpowers/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/using-superpowers/SKILL.md)).
- Large work splits by subsystem: "suggest breaking this into separate plans — one per subsystem" (writing-plans/SKILL.md, 22f0b46). Sub-project decomposition dates from v5.0.0, 2026-03-09 ([RELEASE-NOTES.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/RELEASE-NOTES.md)).
- Commands are root-level: "`npm test / cargo test / pytest / go test ./...`" (using-git-worktrees/SKILL.md, 22f0b46). TDD runs "the project's test command … even when your task named only one test file" ([test-driven-development/SKILL.md, 22f0b46](https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/test-driven-development/SKILL.md)).
- No "monorepo" or package-workspace term appears in `skills/` (tested 2026-11-28, grep over a clone).

**mattpocock/skills** changes only its domain docs.

- Setup looks for named signals ([setup-matt-pocock-skills/SKILL.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/setup-matt-pocock-skills/SKILL.md)): "a `pnpm-workspace.yaml`, a `workspaces` field in `package.json`, or a populated `packages/*` with its own `src/`." It claims, without evidence, that their absence covers "almost every repo".
- Single-context is the default. Multi-context, a root `GLOSSARY-MAP.md` pointing to per-context `GLOSSARY.md` files, is offered "only when exploration found monorepo signals" (same source). This gate dates from 1.2.0, PR #502 ([CHANGELOG.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/CHANGELOG.md)).
- The multi-context layout keeps system-wide decisions in a root `docs/adr/` and adds `src/<context>/GLOSSARY.md` and `src/<context>/docs/adr/` ([domain.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/setup-matt-pocock-skills/domain.md)). The examples are `./src/ordering/` and `./src/billing/`, not `packages/` or `apps/` ([GLOSSARY-FORMAT.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/domain-modeling/GLOSSARY-FORMAT.md)).
- The files were `CONTEXT.md` and `CONTEXT-MAP.md` until 1.3.0, and the skills now look only for the `GLOSSARY` names (CHANGELOG.md, 1.3.0 entry, bbadaa6).
- A skill picks the context by inference: "infer which one the current topic relates to. If unclear, ask." (GLOSSARY-FORMAT.md, bbadaa6).
- Setup edits exactly one root instructions file: "If `CLAUDE.md` exists, edit it. Else if `AGENTS.md` exists, edit it." (setup SKILL.md, bbadaa6). Work artifacts go to a root `.scratch/<feature-slug>/` in both layouts ([issue-tracker-local.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/setup-matt-pocock-skills/issue-tracker-local.md)).
- No per-package command discovery exists. `implement` says only to run typechecking, single test files and the full suite ([implement/SKILL.md, bbadaa6](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/implement/SKILL.md)).

**google/elephant-goldfish-model (EGM)** never names a monorepo, but writes files per directory.

- `egm-bootstrap` writes "directory README.md files across a repository subtree": leaf "Peanuts" contracts and parent "Hay" indexes, with a root roll-up. The file name is configurable, for example `EGM.md` ([egm-bootstrap/SKILL.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/46933754e63c0424daa9c270d7e0734245d79560/skills/egm-bootstrap/SKILL.md)).
- It finds boundaries by walking the tree for build manifests, not by reading workspace config (same source).
- Per directory it uses "the manifest in `D` or nearest ancestor" for the verification command, and Bazel targets `//[package_path]/...` (same source).
- Scope is the user-given `path` input, or the target directory the user confirms when drafting. No skill infers a package from the task (egm-bootstrap and egm-draft SKILL.md, 4693375).
- Design docs go to a probed folder: "`docs/designs/`, or `<project>/docs/designs/`", defaulting to `docs/designs/` ([egm-draft/SKILL.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/46933754e63c0424daa9c270d7e0734245d79560/skills/egm-draft/SKILL.md)).
- Briefs, drafts and reports go to the working directory unless an instructions file has a line `EGM artifact directory: <path>` ([docs/claude.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/46933754e63c0424daa9c270d7e0734245d79560/docs/claude.md); [docs/codex.md, 4693375](https://github.com/google/elephant-goldfish-model/blob/46933754e63c0424daa9c270d7e0734245d79560/docs/codex.md)).
- Inferred, from the two findings above: a session started inside a package puts EGM drafts in that package, and one started at the root puts them at the root. Not tested.

## github/spec-kit and Fission-AI/OpenSpec

**spec-kit** documents several projects in one repository.

- "A monorepo can hold several independent Spec Kit projects under one repository root, each with its own `.specify/`, `specs/`, constitution, and feature numbering" ([docs/how-to/monorepo.md, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/docs/how-to/monorepo.md)). Each is set up with `specify init apps/web --integration claude` (same source).
- Root resolution prefers the nearest `.specify/` over the Git toplevel. `get_repo_root` checks `SPECIFY_INIT_DIR`, then walks up from `pwd` (tested 2026-11-28: `gh api --method GET repos/github/spec-kit/contents/scripts/bash/common.sh`, lines 6–25 and 56–73).
- From the root, `SPECIFY_INIT_DIR` selects a member project. An invalid path "errors and does not fall back" (monorepo.md, f201054). The guide warns that whether an exported variable reaches an agent's shell tool "is agent-specific" (same source).
- Two limits are documented: the Git branch namespace is shared by the whole monorepo, and constitutions have no "built-in base/inheritance mechanism" (monorepo.md, f201054).
- No command template names a package, workspace, lint, build or test command. The plan template has a `**Testing**` field for the agent to fill, and asks for real paths such as `apps/admin` (tested 2026-11-28: `gh api --method GET repos/github/spec-kit/contents/templates/plan-template.md` and `templates/commands/<file>`, then grep).

**OpenSpec** supports two layouts and advises the single root.

- Fixed paths sit under one `openspec/` folder: `config.yaml`, `specs`, `changes` and `changes/archive` (tested 2026-11-28: `gh api --method GET repos/Fission-AI/OpenSpec/contents/src/core/openspec-root.ts`).
- "Without `--store`, the nearest ancestor containing `openspec/` wins" ([root-selection.ts, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/src/core/root-selection.ts)).
- The docs advise "one `openspec/` directory at the repo root, with domains that map to your packages or services" ([docs/existing-projects.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/docs/existing-projects.md)). For packages "you treat as separate", they point to the beta stores feature, a standalone planning repository (same source; [stores-beta/user-guide.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/docs/stores-beta/user-guide.md)).
- Nested spec paths such as `specs/<area>/<capability>/spec.md` are discovered since 1.7.0, released 2026-07-29 ([CHANGELOG.md, #1475, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/CHANGELOG.md)).
- Project context now lives in `openspec/config.yaml`, and OpenSpec markers in `CLAUDE.md` and `AGENTS.md` are "No longer needed" ([docs/migration-guide.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/docs/migration-guide.md)).
- Test tools appear only as free text in the root's `context`, such as "Testing: Jest + React Testing Library" ([docs/customization.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/docs/customization.md)).
- Stores replaced the earlier workspace and initiative model in 1.5.0, released 2026-06-28, with "rough edges and breaking changes" expected (CHANGELOG.md, #1267, dff0188; release dates tested 2026-11-28: `gh api --method GET "repos/Fission-AI/OpenSpec/releases?per_page=100"`).

## open-gsd/gsd-core and bmad-code-org/BMAD-METHOD

**gsd-core** keeps one `.planning/` per project, and its special mode covers several git repositories.

- The codebase mapper writes "directly to `.planning/codebase/`" ([gsd-codebase-mapper.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/agents/gsd-codebase-mapper.md)). Its tech step reads only root manifests (same source).
- With `planning.sub_repos`, `.planning/` sits in a parent folder above several git repositories and "acts as cross-repo coordination". Files go to a repository by path prefix, with one commit per repository ([git-integration.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/references/git-integration.md)).
- The feature doc's scope names "monorepos and multi-repo setups", but its requirements cover only multi-repo detection ([multi-repo-workspace-support.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/docs/features/multi-repo-workspace-support.md)).
- The project root is found by an ancestor walk. A folder's own `.planning/` wins first, and a plain subfolder anchors to the nearest ancestor `.planning/` ([CONTEXT.md, Project-Root Resolution Module, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/CONTEXT.md)).
- Workstreams give several planning sets inside one `.planning/`, named by concern, not by package ([work-in-parallel-with-workstreams.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/docs/how-to/work-in-parallel-with-workstreams.md)).
- Mapping can be limited to package paths: "`/gsd:map-codebase --paths apps/accounting,packages/ui`" ([map-codebase.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/workflows/map-codebase.md)).
- Workspace detection (pnpm, npm or yarn `workspaces`, Lerna) exists only in the docs module, which writes a README per package ([src/docs.cts, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/src/docs.cts); [dispatch-monorepo-packages.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/workflows/docs-update/steps/dispatch-monorepo-packages.md)).

**BMAD-METHOD** at HEAD installs once at the monorepo root.

- "Install BMad once at the repository root. `_bmad` and the output folder sit at the root, and one session reaches every package." ([help/monorepo-and-polyrepo.md, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/skills/method/bmod-method/help/monorepo-and-polyrepo.md)).
- For a poly repo, install and output go to a workspace root above the repositories. Project-context rules go in "each project's own `AGENTS.md`", and shared rules in a workspace-root `AGENTS.md` (same source).
- "A ticket names the projects it touches. `bmad-build` runs from the workspace root" (same source). The help file states this for poly repos.
- Inside one repository, a component gets its own rules file only when its rules are subtree-exclusive and substantial, loading "is verified for every harness in use", and the user approves ([bmad-project-context/SKILL.md, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/skills/method/bmad-project-context/SKILL.md)). Its reason: "a nested file is invisible to the session that later edits into that subtree" in several harnesses ([best-practices.md, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/skills/method/bmad-project-context/references/best-practices.md)).
- Commands come from the project-context block's "Running and verifying" section (bmad-project-context/SKILL.md, e435a22). A grep for workspace tools found no detection code (tested 2026-11-28: `grep -rniE 'monorepo|…|pnpm|turborepo|nx\b|cargo|go\.work' skills docs src tools README.md CHANGELOG.md`).
- The root finder ranks `_bmad/` above `.git` at every depth, so a nested repository resolves to the outer BMAD root ([resolve_customization.py, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/skills/core-tools/bmad/scripts/resolve_customization.py)). The installer refuses a second install below an existing one (#1735) ([CHANGELOG.md, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/CHANGELOG.md)).
- This guidance is in the Unreleased section, above the changelog's latest entry, v6.12.0 (2026-09-03). It drops `planning_artifacts` and `implementation_artifacts` (CHANGELOG.md, Unreleased, e435a22).

## Monorepo reports and maintainer responses

Searches ran on 2026-11-28 with `gh search issues --repo <repo> "<q>" --include-prs --limit 30` for `monorepo`, `workspace`, `"multiple packages"`, `subproject`, `nested`, `packages/` and `sub-project`, plus a GraphQL discussion search.

**github/spec-kit** received the most reports and shipped fixes.

- Specs were written at the repository root instead of the sub-project: #516 (2025-09-23) and #581 (2025-09-25), where commenters patched `get_repo_root` ([#516](https://github.com/github/spec-kit/issues/516), [#581](https://github.com/github/spec-kit/issues/581)). #1026 (2025-10-24) asked to run commands from the monorepo root ([#1026](https://github.com/github/spec-kit/issues/1026)). #516 and #1026 were closed by the stale bot with no fix linked.
- PR #1933, merged 2026-03-24, made the nearest `.specify` win over the parent git repository ([PR #1933](https://github.com/github/spec-kit/pull/1933)).
- PR #2892, merged 2026-06-19, added `SPECIFY_INIT_DIR` after discussion #2834. The maintainer first wrote "I am not sure this should be the responsibility of the CLI" ([PR #2892](https://github.com/github/spec-kit/pull/2892); [discussion #2834, 2026-06-03](https://github.com/github/spec-kit/discussions/2834)). PR #3084 added the monorepo guide on 2026-06-23 ([PR #3084](https://github.com/github/spec-kit/pull/3084)).
- #3081 (2026-06-21) reported the shared branch namespace. PR #3293, merged 2026-07-06, closed it with namespaced branch templates (tested 2026-11-28: GraphQL `ClosedEvent.closer` on issue 3081).
- A maintainer closed #581 on 2026-09-10: "Mono repo support has been delivered by disconnecting Git and features from each other." ([#581](https://github.com/github/spec-kit/issues/581)).
- #2654 (2026-05-21) reports that generated Claude skills exhaust the skill-listing budget in monorepos with many skills ([#2654](https://github.com/github/spec-kit/issues/2654)).

**Fission-AI/OpenSpec** has open requests for per-package roots.

- #1942 asked for `openspec/` per project rather than at the root ([#1942, 2026-09-21](https://github.com/Fission-AI/OpenSpec/issues/1942)). #2193, open since 2026-11-02, asks for changes next to each app's `package.json` ([#2193](https://github.com/Fission-AI/OpenSpec/issues/2193)). #1729, open since 2026-08-27, asks for connected spec roots per package ([#1729](https://github.com/Fission-AI/OpenSpec/issues/1729)).
- PR #1355, merged 2026-07-17, made spec discovery recursive and closed #594 and #662 ([#662](https://github.com/Fission-AI/OpenSpec/issues/662); tested 2026-11-28: `gh pr view 1355 --repo Fission-AI/OpenSpec`).
- PR #1992 "connect roots in monorepos", open since 2026-09-28, links roots through relative `references` in `config.yaml` ([PR #1992](https://github.com/Fission-AI/OpenSpec/pull/1992)). #1729 and #2193 have no maintainer reply.
- A contributor in discussion #176 wrote on 2025-10-14 that monorepos "are a bit of a challenge not just for a lightweight framework like openspec" ([discussion #176](https://github.com/Fission-AI/OpenSpec/discussions/176)).

**bmad-code-org/BMAD-METHOD** declined per-package routing in the core.

- #980 (2025-11-26) asked for a workflow space per package. It was closed by backlog cleanup with no fix ([#980](https://github.com/bmad-code-org/BMAD-METHOD/issues/980)).
- PRs #1691 and #2009 routed output to per-project folders and were closed unmerged in March 2026. A collaborator wrote on #2009: "For BMAD proper it's too much extra complexity for what it's worth." ([PR #2009](https://github.com/bmad-code-org/BMAD-METHOD/pull/2009)).
- #2597, closed 2026-07-18, reported that nested checkouts silently adopted an ancestor's `_bmad` ([#2597](https://github.com/bmad-code-org/BMAD-METHOD/issues/2597)).

**open-gsd/gsd-core** reports concern its multi-repo mode and Cargo workspaces, not a `packages/` monorepo.

- #5867, fixed by PR #6085 (merged 2026-11-09), reported that commit gates halted in `planning.sub_repos` workspaces ([#5867](https://github.com/open-gsd/gsd-core/issues/5867)).
- #5801, open, asks for per-repository codebase maps. The triage confirms that `/gsd-map-codebase` writes one `.planning/codebase/` ([#5801, 2026-10-29](https://github.com/open-gsd/gsd-core/issues/5801)). Triage comments there are marked as AI-generated.
- #5181, open, reports that the TDD gate misses nested test folders, so Cargo workspaces trip on every task ([#5181](https://github.com/open-gsd/gsd-core/issues/5181)).
- Discussion #2542 (2026-07-22) reports that a shared `.planning/` makes `STATE.md` and `ROADMAP.md` conflict between parallel developers in a monorepo, with no maintainer reply read ([discussion #2542](https://github.com/open-gsd/gsd-core/discussions/2542)).

**The other three** have issues and PRs that mention a monorepo, but none asks for per-package roots.

- Superpowers PR #1562, open, reproduced a worktree setup failure on a pnpm monorepo and makes setup lockfile-aware ([PR #1562](https://github.com/obra/superpowers/pull/1562)). PR #448, closed, came from a monorepo-style parent repository and namespaced `docs/plans` by project ([PR #448](https://github.com/obra/superpowers/pull/448)).
- mattpocock/skills #1417, closed, reports a Bun monorepo where each implementer works out a fresh worktree's setup alone ([#1417](https://github.com/mattpocock/skills/issues/1417)). #321, closed, notes that monorepo signals and domain boundaries are not the same thing ([#321](https://github.com/mattpocock/skills/issues/321)).
- In EGM the only `monorepo` hit is a Dependabot PR quoting an upstream commit (tested 2026-11-28: `gh search issues --repo <repo> monorepo --include-prs`, then the bodies).

- Superpowers #710 is about one request spanning several repositories. The owner wrote it was fixed on `dev` by commit f072884, but `main` does not contain that commit (tested 2026-11-28: `compare/f072884...main` reports `diverged`) ([#710](https://github.com/obra/superpowers/issues/710)).
- Superpowers #1991 asked to make the hardcoded `.superpowers/` root configurable and was closed into tracking issue #2398 ([#1991](https://github.com/obra/superpowers/issues/1991)). EGM #110, open, asks for a dedicated output folder because files accumulate at the root ([#110](https://github.com/google/elephant-goldfish-model/issues/110)).

## How Claude Code and Codex load nested context files and skills

**Claude Code v2.1.332** loads upward at launch and downward on demand.

- "CLAUDE.md and CLAUDE.local.md files in the directory hierarchy above the working directory are loaded at launch. Files in subdirectories load on demand." ([Claude Code docs, memory, read 2026-11-28](https://code.claude.com/docs/en/memory)).
- All files are joined, ordered from the filesystem root down, and none overrides another. "If two instructions contradict each other, Claude may pick one arbitrarily." (same source).
- A subfolder file loads "once Claude reads, writes, or edits another file in that subdirectory", including a single-file `cat` or `head` (same source).
- `AGENTS.md` is read only "when you have no `CLAUDE.md` in your working directory or above it", from v2.1.277 on (same source). Claude Code does not read `AGENTS.override.md` or anything under `.agents/` (same source).
- Skills load from `.claude/skills/` in the launch folder and each parent up to the repository root. Skills below the launch folder load the first time Claude reads or edits a file there, and until then "you can't invoke them by name" ([Claude Code docs, skills, read 2026-11-28](https://code.claude.com/docs/en/skills)). With the Bash sandbox on, they load only if Claude Code starts or `/cd`s there (CHANGELOG 2.1.319, [anthropics/claude-code CHANGELOG](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)).
- Started from the root, a session gathers "skills from every subdirectory Claude touches during the session, which can accumulate into the hundreds", and some lose their descriptions ([Claude Code docs, large-codebases, read 2026-11-28](https://code.claude.com/docs/en/large-codebases)).
- The docs advise a root `CLAUDE.md` for what applies everywhere and "one per package" in a monorepo. `claudeMdExcludes` drops irrelevant ancestor files ([large-codebases](https://code.claude.com/docs/en/large-codebases); [memory](https://code.claude.com/docs/en/memory)).
- After `/compact`, only the project-root `CLAUDE.md` is re-injected. Nested files and path-scoped rules "load again on demand" ([memory](https://code.claude.com/docs/en/memory)).
- Files that load on demand are cut off after 40,000 characters with a 200K context window (same source).
- Open reports show the on-demand trigger failing, among them in auto mode when Claude uses Bash or Grep (#93403), on a new file from Write (#96361) and on Windows drive letters (#98835) (tested 2026-11-28: `gh search issues --repo anthropics/claude-code "nested CLAUDE.md" --sort created --order desc --limit 15`). Fixes for some of these triggers shipped in 2.1.288 to 2.1.293 ([CHANGELOG](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md)).

**Codex CLI rust-v0.172.0** reads only from the project root down to the launch folder.

- It collects "every `AGENTS.md` found from the project root down to the current working directory (inclusive)" and does "not walk past the project root" ([agents_md.rs, rust-v0.172.0](https://github.com/openai/codex/blob/rust-v0.172.0/codex-rs/core/src/agents_md.rs)). The root is the nearest `.git` by default ([defaults.toml, rust-v0.172.0](https://github.com/openai/codex/blob/rust-v0.172.0/codex-rs/config/defaults.toml)).
- Each folder gives one file, `AGENTS.override.md` before `AGENTS.md` (agents_md.rs, rust-v0.172.0).
- All files share one `project_doc_max_bytes` budget of 32768 bytes, and the file that crosses it is cut (agents_md.rs and defaults.toml, rust-v0.172.0). Issue #36371 (2026-07-31, open) reports that one docs page calls the limit per file ([#36371](https://github.com/openai/codex/issues/36371)).
- Skills come from `.agents/skills` in each folder from the launch folder up to the project root, and nothing below ([host_roots.rs, rust-v0.172.0](https://github.com/openai/codex/blob/rust-v0.172.0/codex-rs/ext/skills/src/host_roots.rs)).
- The initial skill list is limited to 2% of the context window, and descriptions are shortened first when many skills are installed ([ChatGPT Learn, Build skills, undated, read 2026-11-28](https://learn.chatgpt.com/docs/build-skills)).
- #12115, open since 2026-02-18, asks to load nested `AGENTS.md` on demand. Its last comment states that from the root "`packages/web/AGENTS.md` is never seen" ([#12115](https://github.com/openai/codex/issues/12115)). #9836 asked the same and was closed as not planned on 2026-01-25 ([#9836](https://github.com/openai/codex/issues/9836)).

## Where spec-kit and OpenSpec write context files and skills per package

**spec-kit** writes everything into the member project, and its context update uses the shell's folder.

- `specify init apps/web` makes `apps/web` the project path ([command_init.py, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/src/specify_cli/command_init.py)). Skills go to `project_path / <agent_folder> / "skills"` ([`__init__.py`, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/src/specify_cli/__init__.py)): `.claude/skills` for Claude Code and `.agents/skills` for Codex ([integrations/claude, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/src/specify_cli/integrations/claude/__init__.py); [integrations/codex, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/src/specify_cli/integrations/codex/__init__.py)).
- The agent-context scripts set the project root to the current folder: `PROJECT_ROOT="$(pwd)"` in Bash, `Get-Location` in PowerShell and `os.getcwd()` in Python ([update-agent-context.sh, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/scripts/bash/update-agent-context.sh); [update-agent-context.ps1](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/scripts/powershell/update-agent-context.ps1); [update_agent_context.py](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/scripts/python/update_agent_context.py)). Without `.specify/extensions/agent-context/` config in that folder, the Bash script reports "nothing to do".
- The default file is `CLAUDE.md` for Claude Code and `AGENTS.md` for Codex. Paths with `..` are rejected ([agent-context-defaults.json, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/agent-context-defaults.json); [agent-context-config.yml](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/agent-context-config.yml)). The update runs as optional hooks after specify and plan ([extension.yml, agent-context 1.0.3](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/extensions/agent-context/extension.yml)).
- Inferred, from the `$(pwd)` and `get_repo_root` findings: run from `apps/web/src`, or from the root with `SPECIFY_INIT_DIR=apps/web`, the core commands target `apps/web` while the context update writes nothing. A package's context file can only sit in the package folder. The scripts were not run.

**OpenSpec** has no context key scoped to a path, and `openspec init` nests freely.

- `config.yaml` has one `context` string "injected into all artifact instructions" and `rules` keyed by artifact ID. No key takes a path, package or glob ([project-config.ts, 2.2.0](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/src/core/project-config.ts)).
- `openspec init` in a package below a root `openspec/` creates an independent nested root. It refuses only when the ancestor is a config-only pointer to a store ([src/core/init.ts, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/src/core/init.ts)). The install guide says init "creates `openspec/` wherever it runs, including inside a monorepo package" ([docs/installation.md, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/docs/installation.md)).
- A maintainer replied on #1942 on 2026-10-27: "This works today: run `openspec init` inside each project … Connecting those roots so they share context is tracked in #1729." ([#1942](https://github.com/Fission-AI/OpenSpec/issues/1942)). The docs' single-root advice and this reply describe two supported layouts.
- Since 2.1.0, `openspec init --tools claude` installs skills globally by default, and `--scope project` keeps them in the project ([CHANGELOG.md 2.1.0, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/CHANGELOG.md)). The skill folders are `.claude` for Claude Code and `.agents` for Codex ([src/core/config.ts, dff0188](https://github.com/Fission-AI/OpenSpec/blob/dff0188f8bfb526cd19390331fc3dfb10381fb88/src/core/config.ts)).
- Inferred, from the schema, init and root-selection findings: a package root does not inherit the repository root's `context`, and one change cannot span both.

## How gsd-core picks test commands and where BMAD's initiative store puts artifacts

**gsd-core** targets packages only through the commands its planner writes.

- Every task's `<verify>` must hold an `<automated>` command. The planner is told to "reuse `prior_verify_commands` verbatim, prefer `npm --prefix <dir> run <script>`, ground every path you author" ([gsd-planner.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/agents/gsd-planner.md)).
- The grounding rule requires a `cd` or `--prefix` target to exist and hold the matching manifest. It says nothing about non-npm stacks ([planner-verify-command-grounding.md, last commit 77fa202 2026-11-22](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/references/planner-verify-command-grounding.md)). A gate flags `cd nowhere && npm test` (`tests/gate-verify-command-paths.unit.test.cjs`, 7356d81).
- The phase gates resolve one command: "project config > Makefile > language sniff" ([regression-gate-run.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/workflows/execute-phase/steps/regression-gate-run.md)). `workflow.test_command` and `workflow.build_command` are single strings ([planning-config.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/gsd-core/references/planning-config.md)).
- Auto-detection "looks in the directory the gate runs from, so a workspace-root lockfile is not consulted from a sub-package" ([CHANGELOG.md 1.20.0, 2026-11-03](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/CHANGELOG.md)).
- The verifier runs "the full workspace test command at most once per verification" ([gsd-verifier.md, 7356d81](https://github.com/open-gsd/gsd-core/blob/7356d81d7de96c80e968f471279a47b4c5ff3642/agents/gsd-verifier.md)).
- Inferred, from the findings above: package choice rests on the planner model and on commands inherited from earlier phases. No code maps touched paths to a package.

**BMAD** PR #2968 changed the layout inside the output folder, not where the folder sits.

- PR #2968, merged 2026-09-26, made every document skill write into the active initiative under `output_folder`, as `<type>-<slug>/<type>-<slug>.md`. It also removed the repository's `CLAUDE.md` shim "since Claude Code reads `AGENTS.md` natively" (tested 2026-11-28: `gh pr view 2968 --repo bmad-code-org/BMAD-METHOD --json title,mergedAt,mergeCommit,body`).
- At HEAD, `active_initiative` is a `[core]` setting in `_bmad/custom/config.user.toml`, per user ([initiative.md, e435a22](https://github.com/bmad-code-org/BMAD-METHOD/blob/e435a22574fe55722841086e5566420178b98df3/skills/core-tools/bmad/references/initiative.md)).
- The monorepo help file was added on 2026-09-20 (35d39c3e, #2916), edited through 2026-10-15 and moved on 2026-11-11 (#3181). PR #2968 did not edit it (tested 2026-11-28: `git log --follow --name-status` in a clone).
- Inferred, from the PR and the help file: BMAD keeps one root-level store in a monorepo, organised by initiative, not by package.

## Open questions

- **No repository was run in a monorepo.** Every behaviour comes from code and docs at the commits above. The spec-kit context-update gap and OpenSpec's nested init are inferred from code.
- **Whether an exported `SPECIFY_INIT_DIR` reaches the shell tool of Claude Code or Codex was not checked.** spec-kit calls it agent-specific. Discussion #2834 recorded on 2026-06-20 that the Python CLI ignored it; CHANGELOG 0.12.4 (2026-07-02) later says the CLI honours it ([spec-kit CHANGELOG.md, f201054](https://github.com/github/spec-kit/blob/f2010547121b3351e4923fe467205079e4593a32/CHANGELOG.md)). The newer entry was not confirmed in code.
- **OpenSpec with `--scope project` was not traced to the skill-writer code.** Whether skills land in `packages/x/.claude/skills/` is inferred from `projectPath`.
- **Open proposals could change OpenSpec's row.** PR #1992 (connected roots), #1729 and #2193 are unresolved.
- **BMAD's guidance is unreleased.** A user on v6.12.0 gets the older `planning_artifacts` layout. Whether `bmad-build` scopes work to one package inside a monorepo was not verified.
- **Claude Code reloading after compaction was not tested.** The docs say nested files load again on demand, and the open trigger bugs leave that uncertain.
- **A newer BMAD release exists than the one the report names.** GitHub lists v6.12.4 (2026-10-14) as the latest release. It diverges from e435a22 and has no monorepo help file (tested 2026-11-28: `gh api --method GET repos/bmad-code-org/BMAD-METHOD/compare/v6.12.4...e435a22`).
- **Codex has pre-releases newer than rust-v0.172.0.** The newest is rust-v0.174.0-alpha.9 (2026-11-27), and rust-v0.172.0 is still the latest stable release. The pre-releases were not read.
- **The issue searches used English keywords only.** The `sub-project` query was not rerun on OpenSpec, gsd-core and BMAD-METHOD after a rate limit, and discussions found only by title were not opened.

## Method

- **Brief:** confirmed by the user. Sub-questions 6 and 7 were added after confirmation.
- **Notes 1:** obra/superpowers, mattpocock/skills and google/elephant-goldfish-model, from shallow clones and grep (sub-question 1).
- **Notes 2:** github/spec-kit and Fission-AI/OpenSpec docs and code through `gh api` (sub-question 2).
- **Notes 3:** open-gsd/gsd-core and bmad-code-org/BMAD-METHOD from shallow clones (sub-question 3).
- **Notes 4:** issues, pull requests and discussions of all seven repositories through `gh search` and GraphQL (sub-question 4).
- **Notes 5:** Claude Code docs, changelog and issues, and Codex source at rust-v0.172.0, docs and issues (sub-question 5).
- **Notes 6:** spec-kit's agent-context scripts and `specify init`, and OpenSpec's config schema and `openspec init` (sub-question 6).
- **Notes 7:** gsd-core's planner, verifier and gates, and BMAD PR #2968 and the help file history (sub-question 7).
- **Check:** a second reader opened the cited sources for the Answer and most findings, reran the issue searches for Superpowers, mattpocock/skills and EGM, and checked each tool's latest release. Changed: the BMAD PR wording, the no-monorepo-report claim, the BMAD release wording, and two open questions. Not reached: notes-level detail of the Superpowers grep, spec-kit's agent-context scripts and OpenSpec's `init.ts`.
- **Not done:** nothing was run from any clone or installed into a test monorepo. All checks were read-only.
