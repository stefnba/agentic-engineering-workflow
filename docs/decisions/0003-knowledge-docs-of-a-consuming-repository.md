---
status: Accepted
date: 2026-11-29
---

# D-0003: Knowledge docs of a consuming repository

## Context

Agents need a record of what a repository is and what is settled, and the reference repositories each keep a different set of files for it. GSD's `/gsd-new-project` creates `.planning/PROJECT.md`, `REQUIREMENTS.md`, `ROADMAP.md` and `STATE.md`, as a research report of 2026-11-28 found in [`skills/gsd-new-project/SKILL.md` at e9c3e5407b](https://github.com/open-gsd/gsd-core/blob/e9c3e5407b/skills/gsd-new-project/SKILL.md). The owner chose this workflow's set and the name of its project file during the design, and confirmed both on 2026-11-29.

On 2026-12-31 the owner chose that the skills also set GitHub's own issue status, and had the point on status under Alternatives edited in place on that day.

## Decision

A consuming repository's knowledge docs are `PROJECT.md`, `GLOSSARY.md`, `ARCHITECTURE.md`, `decisions/`, `UNDECIDED.md` and `research/`, in the docs folder that the area's row of `docs/workflow/areas.md` names. The workflow block in `skills/setup-workflow/templates/agents-block.md` names each of them, and no skill writes a requirements file or a status file.

## Alternatives

**GSD's `REQUIREMENTS.md` and `STATE.md`.** Status is derived from the tracker and never stored in a file (D-0001). GitHub's own issue status is set from it, so that the user can filter on github.com, and no skill reads it back. The detailed plan lives in the tracker's issues and milestones. Source: the owner, confirmed 2026-11-29; the point on GitHub's own status, 2026-12-31.

**`PRODUCT.md` or `BRIEF.md` as the name of the project file.** `PROJECT.md` fits a library, a tool or a service as well as an app, and GSD uses the name for the same content. `PRODUCT.md` reads oddly outside apps, and `BRIEF.md` clashed with "work brief". Source: the owner, confirmed 2026-11-29.

## Consequences

Easier:

- No file in the repository repeats the tracker's state, so none goes stale.

Harder:

- `setup-workflow` writes the block naming these docs into every consuming repository, so adding or removing a doc means changing the template and running `setup-workflow` again in each of them. The owner chose on 2026-11-28 that the block names every doc even before it exists.

No other cost was named.
