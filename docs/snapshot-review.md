# Snapshot review

The branch `docs/session-snapshot` holds the uncommitted changes of one long session as commit `e829758`, on top of `9f77f7c`. The owner did not review them, so nothing on that branch is settled. This file records, theme by theme, what `v2` decided since and how the snapshot differs, so each theme can be brought onto `v2` or left behind.

Sources: `git diff v2 docs/session-snapshot`, and the decisions of the review session of 2026-12-21.

Delete this file in the commit that gives the last theme its verdict, and delete the branch then.

## How to reconcile a theme

1. Read the files on `v2` first, then the snapshot's diff for the theme: `git diff v2 docs/session-snapshot -- <file>`.
2. Judge the change on its merits before reading the reasons the session gave for it.
3. Ask the owner for one verdict per theme: bring it over, leave it behind, or rework it.
4. Bring an accepted change onto `v2` through the skill that writes the file, when the file is settled.

## Themes

Each theme has the same slots. A theme not listed here has not been compared yet; `git diff --stat v2 docs/session-snapshot` lists every file the snapshot changes.

### Size of a work item

- **Decided on `v2`:** a work item has no size class. It has one or more slices, by the slice rule in `skills/shape/notes.md`, and version 2 has no shortcut for trivial changes. Decided on 2026-12-21.
- **The snapshot says:** the opposite. It keeps "small" and "large" and builds on them. Its `docs/GLOSSARY.md` defines a work item as "small by default and large once **Shaping** finds it needs more than one slice".
- **Evidence:** lines that hold "small" or "large", counted with `git show <ref>:<file> | grep -ciE '\b(small|large)\b'`:

  | File | `v2` at `9f77f7c` | Snapshot |
  | --- | --- | --- |
  | `docs/loop-spec.md` | file absent | 56 |
  | `docs/GLOSSARY.md` | 4 | 6 |
  | `docs/decisions/0002-work-branches-for-large-work-items.md` | 5 | 7 |
  | `docs/workflow/tracker.md` | 4 | 5 |
  | `skills/shape/notes.md` | 9 | 12 |
  | `skills/implement/notes.md` | 2 | 4 |

- **Verdict:** a wrong turn, by the owner on 2026-12-21. Leave behind every snapshot change that rests on the size class.
- **Still to do:** read these files hunk by hunk. The count shows where the size class sits, not which hunks depend on it, and a file may hold changes of another theme that stand on their own.
