#!/bin/sh
# Prints each decision, use case, question or assumption ID that this branch
# and the target branch both added, or that this branch uses twice.
# Usage: sh check-record-ids.sh [work-branch]
# Exit 0 and no output: no clash. Exit 1: a clash, or "cannot compare".
work=${1-}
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
# ids <commit>, or ids . for the working tree
ids() {
  ref=$1
  echo "$dirs" | while read -r d; do
    if [ "$ref" = . ]; then
      files() { find "$d/decisions" -type f 2>/dev/null; }; doc() { cat "$d/$1" 2>/dev/null; }
    else
      files() { git ls-tree -r --name-only "$ref" -- "$d/decisions" 2>/dev/null; }; doc() { git show "$ref:$d/$1" 2>/dev/null; }
    fi
    { files | sed -n 's#.*/\([0-9][0-9][0-9][0-9]\)-[^/]*$#decision-\1#p'
      doc PROJECT.md | grep -oE '^- UC-[a-z0-9-]*[0-9]+:'
      doc UNDECIDED.md | grep -oE '[*][*][QA]-[a-z0-9-]*[0-9]+:'
    } | sed "s#^#$d #"
  done
}
w=$(mktemp -d); bad=0
# This branch: the working tree, so an uncommitted renumber counts.
ids . | sort > "$w/here"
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
