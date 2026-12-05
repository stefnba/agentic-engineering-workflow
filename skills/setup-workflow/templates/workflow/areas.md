<!-- Fill every slot; delete these comments as you fill. -->

# Areas

Each directory that is built or tested on its own, with its checks. Written by the `setup-workflow` skill; edit by hand or rerun that skill.

<!-- Layout: the user's pick, as one of `single area`, `one product`, `independent apps` or `mixed`,
then one sentence on what the root `docs/` holds. Example:
Layout: independent apps. The root `docs/` folder holds only what binds more than one app or belongs to no app. -->

Layout: {{LAYOUT}}

**Take the area from the files the work touches: the innermost row whose path holds them.** Ask the user which area only when the work touches no row's files, or rows with different docs folders.

**Write every path in this file from the repository root.**

**Run every check of the work item's area, and of every area that uses it, before opening a pull request.** Run each from the directory in its Run from cell. A failing check blocks the pull request. The areas that use it are the chain of the Used by cells: when `shared` is used by `client` and `server`, a change to `shared` runs all three sets of checks, and an area that uses `client` runs too.

**When a change adds or removes an import between areas, update the Used by cell in the same pull request, and the Setup cell of the importing area when the import needs the other area installed.** A stale Used by cell skips the checks of an area that now depends on the change, and a stale Setup cell leaves a fresh worktree unable to build the importing area.

**Stop and suggest rerunning `setup-workflow` when a work item changes a file whose nearest manifest sits in a folder that is no row's path and not on the Not areas line below the table.** A package added without a rerun would fall to the `root` row and run none of its users' checks.

**Read the Docs cell of the row for the folder that holds the area's knowledge docs.** Every row names a folder; the Docs cell is never `none`.

**Run the Setup cell after a worktree is made.** `docs/workflow/git.md` holds the step.

## Duplicate check

**Run this command before opening a pull request, and again when the user approves the merge.** It fetches `origin/<target branch>`, the target named in `docs/workflow/git.md`, and prints each decision, use case, question or assumption ID that this branch and the target branch both added, or that this branch uses twice. It skips `research/` and runs from any folder of the repository. For a slice, set `work=` to the work branch: the command takes the slice's additions relative to that branch and compares them with what the target branch and the work branch added since. Records the work branch already holds are not the slice's to renumber. No output and exit 0 mean no clash.

**When the command exits non-zero with a line "cannot compare with <ref>: ...", it could not compare, which is not "no clash".** A shallow clone, a missing ref or a failed merge base cause it. Ask the user how to get the full history, such as `git fetch --unshallow`, and do not open the pull request on a guess.

**On a clash, renumber your own record and fix every citation of it on this branch, then run the command again.** A record is a draft until it is on the target branch.

```sh
work= sh <<'EOF'
export LC_ALL=C
cd "$(git rev-parse --show-toplevel)" || exit 1
t=$(sed -n 's/^- Target branch: `\([^`]*\)`.*/\1/p' docs/workflow/git.md)
[ -n "$t" ] || { echo "No target branch in docs/workflow/git.md"; exit 1; }
cannot() { echo "cannot compare with $1: $2; ask the user, this is not 'no clash'"; exit 1; }
[ "$(git rev-parse --is-shallow-repository)" = false ] || cannot "origin/$t" "this clone is shallow"
for r in $t $work; do
  git fetch -q origin "+refs/heads/$r:refs/remotes/origin/$r" || cannot "origin/$r" "fetch failed"
  git rev-parse -q --verify "origin/$r^{commit}" >/dev/null || cannot "origin/$r" "ref missing"
done
dirs=$({ echo docs; awk -F'|' '/^\|/ && /`/ { d = $(NF-1); gsub(/[` ]/, "", d); sub(/\/$/, "", d); print d }' docs/workflow/areas.md; } | sort -u)
ids() {
  echo "$dirs" | while read -r d; do
    { git ls-tree -r --name-only "$1" -- "$d/decisions" 2>/dev/null | sed -n 's#.*/\([0-9][0-9][0-9][0-9]\)-[^/]*$#decision-\1#p'
      git show "$1:$d/PROJECT.md" 2>/dev/null | grep -oE '^- UC-[a-z0-9-]*[0-9]+:'
      git show "$1:$d/UNDECIDED.md" 2>/dev/null | grep -oE '[*][*][QA]-[a-z0-9-]*[0-9]+:'
    } | sed "s#^#$d #"
  done
}
w=$(mktemp -d); bad=0
ids HEAD | sort > "$w/here"
twice=$(uniq -d "$w/here")
[ -z "$twice" ] || { echo "Used twice on this branch:"; echo "$twice"; bad=1; }
sort -u "$w/here" > "$w/mine"
if [ -n "$work" ]; then
  wb=$(git merge-base HEAD "origin/$work") || cannot "origin/$work" "no merge base"
  ids "$wb" | sort -u > "$w/wbase"
  comm -13 "$w/wbase" "$w/mine" > "$w/slice"
else
  cp "$w/mine" "$w/slice"
fi
for o in "origin/$t" ${work:+"origin/$work"}; do
  base=$(git merge-base HEAD "$o") || cannot "$o" "no merge base"
  ids "$base" | sort -u > "$w/base"
  ids "$o" | sort -u > "$w/there"
  comm -13 "$w/base" "$w/there" > "$w/b"
  if [ -n "$work" ]; then cp "$w/slice" "$w/a"; else comm -13 "$w/base" "$w/slice" > "$w/a"; fi
  c=$(comm -12 "$w/a" "$w/b")
  [ -z "$c" ] || { echo "Also added on $o:"; echo "$c"; bad=1; }
done
rm -rf "$w"
exit $bad
EOF
```

## Areas

<!-- One row per area. A repository with one app has one row with path `.`; every repository with more
than one row also has a row with path `.`, named `root` with label `area:root`, which owns every
file outside the other rows, such as `.github/` or a root lockfile. An area inside another gets its own
row; a file belongs to its innermost row. Columns:
- Area: a short name the user confirmed; lowercase letters, digits and hyphens, unique in the repository.
- Checks: the commands the user confirmed in setup's confirm step, or `none`.
- Run from: the directory the checks run from, `.` for the root, or `none` without checks.
- Setup: the install command a fresh worktree needs, written to work from the worktree root, such as
  `uv sync --all-packages` for a uv workspace; `none` when the area has nothing to install.
- Used by: the areas that import this one directly, or `none`.
- Docs: the area's docs folder, never `none`, ending in a slash. In one product every row names `docs/`.
  An area that is not an app names the folder that every area in its Used by cell shares, otherwise `docs/`.
Example rows:
| rca | `apps/rca` | `area:rca` | `uv run pytest` | `apps/rca` | `uv sync --all-packages` | none | `apps/rca/docs/` |
| root | `.` | `area:root` | `none` | `none` | `none` | none | `docs/` | -->

| Area | Path | Label | Checks | Run from | Setup | Used by | Docs |
| --- | --- | --- | --- | --- | --- | --- | --- |
| {{AREA}} | `{{PATH}}` | `area:{{AREA}}` | {{CHECKS}} | `{{RUN_FROM}}` | {{SETUP}} | {{USED_BY}} | `{{DOCS}}` |

<!-- Not areas: the folders with a manifest that the user declined as areas, such as `tests/fixtures/`,
separated by commas; `none` when there are none. -->

Not areas: {{NOT_AREAS}}
