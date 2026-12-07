#!/bin/sh
# Prints each decision, use case, question or assumption ID that this branch
# and the target branch both added, or that this branch uses twice. An ID the
# target branch added and later deleted counts as added: a number stays taken.
# Usage: sh check-record-ids.sh [work-branch]
# Exit 0 and no output: no clash. Exit 1: a clash, or "cannot compare".
work=${1-}
export LC_ALL=C
top=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "cannot compare: this folder is not inside a git repository; ask the user, this is not 'no clash'"; exit 1; }
cd "$top" || exit 1
t=$(sed -n 's/^- Target branch: `\([^`]*\)`.*/\1/p' docs/workflow/git.md 2>/dev/null)
[ -n "$t" ] || { echo "No target branch in docs/workflow/git.md"; exit 1; }
w=$(mktemp -d) || exit 1
trap 'rm -rf "$w"' EXIT
cannot() { echo "cannot compare with $1: $2; ask the user, this is not 'no clash'"; exit 1; }
[ "$(git rev-parse --is-shallow-repository)" = false ] || cannot "origin/$t" "this clone is shallow"
git remote get-url origin >/dev/null 2>&1 || cannot "origin/$t" "this repository has no remote named origin"
for r in $t $work; do
  if ! git fetch -q origin "+refs/heads/$r:refs/remotes/origin/$r" 2>/dev/null; then
    git ls-remote --exit-code --heads origin "$r" >/dev/null 2>&1
    [ $? -ne 2 ] || cannot "origin/$r" "origin has no branch $r, push it first"
    cannot "origin/$r" "fetching from origin failed"
  fi
  git rev-parse -q --verify "origin/$r^{commit}" >/dev/null || cannot "origin/$r" "ref missing"
done
# dirmap <ref>: "<key> <docs folder>" for the root docs/ and every Docs cell of
# areas.md at <ref>, . being the working tree. The key is the area name, so an
# app folder that moved still has the same key; the root docs/ has the key docs.
dirmap() {
  { if [ "$1" = . ]; then cat docs/workflow/areas.md; else git show "$1:docs/workflow/areas.md"; fi; } 2>/dev/null |
    awk -F'|' 'BEGIN { print "docs docs" }
      /^\|/ && /`/ { n = $2; d = $(NF-1); gsub(/[` ]/, "", n); gsub(/`/, "", d); gsub(/^ +| +$/, "", d); sub(/\/$/, "", d)
        if (d != "" && d != "docs") print n, d }' | awk '{ k = $1; sub(/^[^ ]* /, ""); if (!s[$0]++) print k, $0 }'
}
# Filters from file names or text to IDs. A decision file's slug may not start
# with a digit, or 2026-08-20-a.md would read as decision 2026.
f_dec() { sed -n "s#.*/\([0-9][0-9][0-9][0-9]\)-[^0-9/][^/]*\.md\$#D-$1\1#p"; }
f_uc() { grep -oE '^[-* ]*UC-[a-z0-9-]*[0-9]+:' | sed 's/^[-* ]*//; s/:$//'; }
f_q() { grep -oE '[*][*][QA]-[a-z0-9-]*[0-9]+:' | sed 's/^[*]*//; s/:$//'; }
series() { if [ "$1" = docs ]; then echo; else echo "$1-"; fi; }
# ids <commit>: "<key> <ID>" per record at the commit; ids . for the working tree
ids() {
  ref=$1
  dirmap "$ref" | while read -r k d; do
    if [ "$ref" = . ]; then
      files() { find "$d/decisions" -type f 2>/dev/null; }; doc() { cat "$d/$1" 2>/dev/null; }
    else
      files() { git ls-tree -r --name-only "$ref" -- "$d/decisions" 2>/dev/null; }; doc() { git show "$ref:$d/$1" 2>/dev/null; }
    fi
    { files | f_dec "$(series "$k")"
      doc PROJECT.md | f_uc
      doc UNDECIDED.md | f_q
    } | sed "s#^#$k #"
  done
}
# added <base> <ref>: "<key> <ID>" per record that any commit in base..ref
# added, deleted ones too. Folders are those of both commits' areas.md.
added() {
  { dirmap "$1"; dirmap "$2"; } | sort -u | while read -r k d; do
    { git log --cc --full-history --name-only --format= "$1..$2" -- "$d/decisions" 2>/dev/null | f_dec "$(series "$k")"
      git log --cc --full-history -p --format= "$1..$2" -- "$d/PROJECT.md" 2>/dev/null | sed -n 's/^+//p' | f_uc
      git log --cc --full-history -p --format= "$1..$2" -- "$d/UNDECIDED.md" 2>/dev/null | sed -n 's/^+//p' | f_q
    } | sed "s#^#$k #"
  done
}
# show: "<key> <ID>" lines on stdin as "<ID> (<this branch's docs folder>)".
dirmap . > "$w/map"
show() { awk 'NR == FNR { m[$1] = substr($0, index($0, " ") + 1); next } { print $2 " (" (($1 in m) ? m[$1] : $1) ")" }' "$w/map" -; }
bad=0
# This branch: the working tree, so an uncommitted renumber counts.
ids . | sort > "$w/here"
uniq -d "$w/here" > "$w/twice"
[ ! -s "$w/twice" ] || { echo "Used twice on this branch:"; show < "$w/twice"; bad=1; }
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
  added "$base" "$o" | sort -u | comm -13 "$w/base" - > "$w/b"
  if [ -n "$work" ]; then cp "$w/slice" "$w/a"; else comm -13 "$w/base" "$w/slice" > "$w/a"; fi
  comm -12 "$w/a" "$w/b" > "$w/c"
  [ ! -s "$w/c" ] || { echo "Also added on $o:"; show < "$w/c"; bad=1; }
done
exit $bad
