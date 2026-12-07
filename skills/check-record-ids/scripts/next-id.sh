#!/bin/sh
# Prints the next free number for a decision, use case, question or
# assumption in one docs folder: one above the highest the folder has ever
# held on this branch, the target branch or the working tree.
# Usage: sh next-id.sh decision|use-case|question|assumption <docs-folder>
# Exit 0: prints the full ID, such as D-0008 or Q-rca-3.
# Exit 1: prints why no number can be given; number nothing.
kind=${1-}; docs=${2-}
export LC_ALL=C
stop() { echo "STOP: $1"; exit 1; }
[ -n "$kind" ] && [ -n "$docs" ] || stop "usage: sh next-id.sh decision|use-case|question|assumption <docs-folder>"
top=$(git rev-parse --show-toplevel 2>/dev/null) || stop "this folder is not inside a git repository"
cd "$top" || exit 1
# Take the folder as the repository-root path areas.md holds: an absolute path
# inside the repository and a leading ./ are cut back to it.
case $docs in
  /*) r=$(cd "$docs" 2>/dev/null && pwd -P); docs=${r:-$docs} ;;
esac
case $docs in
  "$top"/*) docs=${docs#"$top"/} ;;
  /*) stop "$docs is outside the repository; pass the docs folder as areas.md names it" ;;
esac
while :; do case $docs in ./*) docs=${docs#./} ;; *) break ;; esac; done
docs=${docs%/}
t=$(sed -n 's/^- Target branch: `\([^`]*\)`.*/\1/p' docs/workflow/git.md 2>/dev/null)
[ -n "$t" ] || stop "no target branch in docs/workflow/git.md"
[ "$(git rev-parse --is-shallow-repository)" = false ] || stop "this clone is shallow; ask the user to run git fetch --unshallow"
git remote get-url origin >/dev/null 2>&1 || stop "this repository has no remote named origin"
if ! git fetch -q origin "+refs/heads/$t:refs/remotes/origin/$t" 2>/dev/null; then
  git ls-remote --exit-code --heads origin "$t" >/dev/null 2>&1
  [ $? -ne 2 ] || stop "origin has no branch $t; ask the user to push it"
  stop "fetching origin/$t failed; ask the user to check the network and access"
fi
git rev-parse -q --verify "origin/$t^{commit}" >/dev/null || stop "origin/$t is missing"
if [ "$docs" != docs ]; then
  awk -F'|' -v d="$docs" '/^\|/ && /`/ { x = $(NF-1); gsub(/`/, "", x); gsub(/^ +| +$/, "", x); sub(/\/$/, "", x); if (x == d) f = 1 }
    END { exit !f }' docs/workflow/areas.md 2>/dev/null || stop "$docs is not a docs folder in docs/workflow/areas.md"
fi

# The series carries the name of the innermost row whose path holds the docs
# folder, except in the root docs/.
area=
if [ "$docs" != docs ]; then
  area=$(awk -F'|' -v d="$docs/" '/^\|/ && /`/ {
      a = $2; p = $3; gsub(/[` ]/, "", a); gsub(/`/, "", p); gsub(/^ +| +$/, "", p); sub(/\/$/, "", p)
      if (p == ".") p = ""; else p = p "/"
      if (index(d, p) == 1 && length(p) >= best) { best = length(p); name = a }
    } END { print name }' docs/workflow/areas.md)
  [ -n "$area" ] || stop "no row of docs/workflow/areas.md holds $docs"
  area="$area-"
fi

case $kind in
  decision) prefix=D; file=decisions/ ;;
  use-case) prefix=UC; file=PROJECT.md ;;
  question) prefix=Q; file=UNDECIDED.md ;;
  assumption) prefix=A; file=UNDECIDED.md ;;
  *) stop "unknown kind '$kind'" ;;
esac
id="$prefix-$area"
# The root keeps its exact path, so a glob cannot read an app's IDs. An app's
# path is a glob, so history from before a moved app folder counts; shipped
# templates hold example IDs, so they never count.
if [ -z "$area" ]; then
  set -- "docs/$file"
else
  case $file in decisions/) g='**/decisions/*.md' ;; *) g="**/$file" ;; esac
  set -- ":(glob)$g" ':(exclude,glob)**/templates/**'
fi
# hist <option> <path>...: the history of this branch and the target branch.
hist() { o=$1; shift; git log --cc --full-history --format= "$o" HEAD "origin/$t" -- "$@"; }

if [ "$kind" = decision ]; then
  # File names come from this folder only; headings carry the series, so the
  # glob may read every folder.
  { hist --name-only "$docs/decisions/" | sed -nE 's#^([^ ]*/)?([0-9]{4})-[^0-9/ ][^/ ]*\.md$#\2#p'
    ls "$docs/decisions" 2>/dev/null | sed -nE 's#^([0-9]{4})-[^0-9/ ][^/ ]*\.md$#\1#p'
    { hist -p "$@"; cat "$docs"/decisions/*.md 2>/dev/null; } | sed -nE "s/^[-+ ]*# $id([0-9]{4}):.*/\1/p"
  } | sort | tail -1 | awk -v id="$id" 'END { printf "%s%04d\n", id, $NF + 1 }'
else
  case $kind in use-case) pat="$id[0-9]+:" ;; *) pat="[*][*]$id[0-9]+:" ;; esac
  { hist -p "$@"; cat "$docs/$file" 2>/dev/null; } |
    grep -oE "$pat" | grep -oE '[0-9]+:' | tr -d : | sort -n | tail -1 |
    awk -v id="$id" 'END { print id ($NF + 1) }'
fi
