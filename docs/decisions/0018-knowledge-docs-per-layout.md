---
status: Proposed
date: 2026-12-05
---

# D-0018: Where knowledge docs live in each layout

## Context

D-0003 sets the knowledge docs and puts them in the docs folder of the area's row of `docs/workflow/areas.md` (D-0017). This record decides which folder each row names, and what the root keeps when apps keep their own. A client and its server share users, terms and one architecture; independent apps share none of these. The owner settled the split in an interview from 2026-11-30 to 2026-12-05.

## Decision

`setup-workflow` proposes the docs folder of each row, and the user confirms it:

- **Single area and one product:** every row names the root `docs/`, and records keep bare IDs.
- **Independent apps:** each app's row names a folder of its own, such as `apps/rca/docs/`, holding the full set. The root `docs/` keeps `decisions/`, `research/` and `UNDECIDED.md` for what binds more than one app or belongs to no app, a `GLOSSARY.md` only once two apps share a term, an `ARCHITECTURE.md` only for the areas that are not apps, and no `PROJECT.md`.
- **Mixed:** each row inside a product names that product's docs folder, and each product folder gets a row of its own.
- **An area that is not an app,** such as a shared package or `infra/`, names the folder its Used by areas share, otherwise the root `docs/`. No row's Docs cell is `none`.

A skill writes to its row's folder, and to the root only when the user says the point binds more than one app, naming those apps. Every skill reads the root `decisions/`, `research/`, `UNDECIDED.md` and `GLOSSARY.md` beside its row's folder. A record may supersede one in another folder; a record moved between an app and the root gets a new ID, and the old one stays, Superseded. A research report has no ID and is cited by its path.

This binds the Docs cell rules in `skills/setup-workflow/templates/workflow/areas.md`, the Project docs section of `skills/setup-workflow/templates/agents-block.md`, and the Path conventions of `record-decision`, `research`, `update-undecided`, `update-project`, `update-glossary`, `write-architecture`, `describe-project` and `interview-me`.

## Alternatives

**Root docs in every layout.** Users of spec-kit, OpenSpec and BMAD report every artifact landing at one root and ask for a folder per package, as a research report of 2026-11-28 found (`docs/research/0015-monorepo-handling.md` at commit `fa57665`).

**Docs per area inside one product.** A client and its server share users, terms and one architecture, so separate sets would repeat each other. Source: the owner, 2026-12-05.

**A root `PROJECT.md` for independent apps.** The root README already gives each app one line, and a second description would drift from it. Source: the owner, 2026-12-05.

**A docs folder of its own for a shared package.** A choice about it binds every app that uses it, and such a choice goes to the root. Source: the owner, 2026-12-05.

**Docs `none` in a row.** A decision about such an area would have no folder to land in. Source: the owner, 2026-12-05.

**An ID for research reports.** A report's path never changes, so the path cites it. Source: the owner, 2026-12-05.

## Consequences

Easier:

- An agent in an app reads that app's docs and the small root set, not every app's records.
- Single-area and one-product repositories work as before, with one root `docs/`.

Harder:

- Every skill reads two folders, its row's and the root's, to avoid contradicting a root record.
- The rule for a missing `PROJECT.md` reads the Docs cells, not the Layout line, and loses its check in one case: a mixed repository where one product keeps the root `docs/` and another has a folder of its own.
- A decision that later turns out to bind several apps moves to the root as a new record with a new ID.
