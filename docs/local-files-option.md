# Local-files option

The first draft's design for tracking work in local files under `work/`, kept in case the option is reopened. It is not built, and nothing in this file is decided: D-0001 chose GitHub issues for work tracking. Ask the owner before building on any of it.

The skills that exist would keep working, since they say "the work item" and read `docs/workflow/tracker.md` for the commands. The option would add the `capture`, `triage` and `status` skills and the claim commit.

What support would add:

- `tracker.md` would describe the file operations for create, list, claim and close.
- `setup-workflow` would write `work/` and the `.gitattributes` entries, and the CI check for IDs and bundle limits.
- The claim commit and the `status` skill would make bundles visible to other developers.

## Principles of this option

- **Knowledge and work state are separate.** `docs/` says what the project is. `work/` says what is undecided and what is next.
- **References go one way.** Work state may reference docs. Docs never reference work state. Nothing outside a bundle references into it.
- **Agents capture, humans commit.** Agents may append to the inbox. Only triage puts something in the backlog.

## The `work/` folder (not planned for now)

```text
work/                      work state: churns constantly
  BACKLOG.md               Next and Later
  INBOX.md                 raw one-line notes from agents
  OPEN_QUESTIONS.md        open questions (Q-n) and working assumptions (A-n)
  bundles/<id>-<slug>/     one folder per piece of work in progress
    SPEC.md                problem, acceptance criteria, out of scope
    tickets/               vertical slices of the spec
```

Each file evolves in its own way:

| Artifact | How it evolves |
| --- | --- |
| `OPEN_QUESTIONS.md` | A question or assumption leaves when you decide it. It becomes a decision record if it passes the bar for one, and is removed otherwise. |
| `BACKLOG.md` | Later: one line each, uncapped. Next: a paragraph each, at most about 10. |
| `INBOX.md` | Empty after every triage. |
| `bundles/` | Exists only while the work is in progress. At most about 5 at once. |

"Now" is not a list. It is whatever folders exist in `work/bundles/`, so there is no shared index to keep in sync. A monorepo has one `work/` at the root.

Each assumption gets an `ASSUMPTION(A-n)` marker at its site in code. A new bundle that touches an area with assumptions makes you confirm or change them first.

## Steps of this option

The option adds these steps around the loop:

| Step | Trigger | What happens | Output |
| --- | --- | --- | --- |
| capture | any time, by agents | Append one line about a side issue. No fixing outside scope, no slice. | line in `INBOX.md` |
| triage | regularly, by you | Each inbox line is deleted (the default), moved to Later or Next with a UC link, or turned into an open question. | empty inbox |
| kickoff | when a Next item starts | Claim the bundle, then shape it as [`design-notes.md`](design-notes.md) describes. | bundle, decision records |
| close | in the merging PR | Distill lasting knowledge into `docs/`. Delete the bundle, or archive it if the section "Ship" of the design notes decides so. Run the ID check. | updated docs, no bundle |

## Visibility for several developers

A bundle that exists only on your machine or your branch is invisible to everyone else, unlike a GitHub issue. The proposed solution is to announce first, then work:

1. **Claim commit.** The first act of kickoff is a small commit pushed straight to `main`, the one exception to work items touching the target only when complete, or an auto-merged PR if the branch is protected. It contains only `work/bundles/<id>-<slug>/SPEC.md` as a stub with front matter: `owner`, `started`, `uc`, `status: claimed`.
2. **Draft PR.** The work branch opens a draft PR at once. The spec evolves on the branch, so the PR shows its latest state, and the PR list is the live board.
3. **Status check.** A `status` skill runs `git fetch` and lists the bundles on `origin/main` with owner and age. Kickoff runs it first and stops if a new bundle overlaps an active one.
4. **Collision-free IDs.** Use `YYMMDD-slug` or owner initials, not sequential numbers, since two developers would pick the same next number.
5. **Fewer merge conflicts.** `INBOX.md` and `BACKLOG.md` are line-based and use `merge=union` in `.gitattributes`.
6. **Removal.** The final PR deletes the bundle, including the stub on `main`, when it merges.

The trade-off: `main` shows that a bundle exists and who owns it, but the current spec is on the branch. That is acceptable for one to a few developers. An earlier idea, one thin issue per bundle holding only title, owner and bundle ID, remains if the PR list proves too weak as a board.

Checks in CI:

- every `UC-`, `Q-`, `A-` and `D-` ID that is referenced exists, including the `ASSUMPTION(A-n)` markers;
- nothing in `docs/` links into `work/`;
- no more than about 5 bundles, and none older than an agreed age.

## Terms of this option

A fresh-context subagent reviewed the terms. Its verdicts on the terms only this option uses:

| Term | Verdict | Recommendation | Status |
| --- | --- | --- | --- |
| `work/` | keep | keep | settled |
| `bundles/` | change to `active/`, call the unit an "item" | keep `bundles/`: distinctive, easy to search, and it collides with nothing in GitHub or Claude Code | **open** |
| `BACKLOG.md`, `INBOX.md`, `OPEN_QUESTIONS.md` | keep | keep | settled |
| Now / Next / Later | keep | keep, with Now derived from bundles | settled |
| promote (Next to Now) | change to `kickoff` | adopt, or `refine` if you prefer the Scrum word | **open** |
| capture, triage, close | keep | keep | settled |
| "temporary docs", "horizon" | change to "work state", "backlog section" | adopt | settled |

It also found two collisions: "bundle" versus build bundles, and "Now item" versus "bundle" as two names for one thing.

## Open questions of this option

1. `bundles/`, `active/` or `changes/`, the OpenSpec term.
2. Claim commit straight to `main`, or always through an auto-merged PR.
3. The bundle ID format.
