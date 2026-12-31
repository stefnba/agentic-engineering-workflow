#!/bin/sh
# Sets GitHub's own issue status of every open work item and ticket, or of
# one, to match what status.sh works out. Leaves closed issues alone: GitHub
# sets their status from the reason they were closed with.
# Usage: sh sync-status.sh [<number>]
# Exit 0: prints one line per issue it changed, or that all match.
# Exit 1: prints why a status could not be set.
stop() { echo "STOP: $1"; exit 1; }
here=$(cd "$(dirname "$0")" && pwd) || exit 1
rows=$(sh "$here/status.sh" "$@") || { printf '%s\n' "$rows"; exit 1; }
top=$(git rev-parse --show-toplevel) && cd "$top" || exit 1
repo=$(sed -n 's/^Work items are GitHub issues in `\([^`]*\)`.*/\1/p' docs/workflow/tracker.md)
if [ -n "${1-}" ]; then
  now=$(gh api "repos/$repo/issues/${1#\#}" --jq '"#\(.number)\t\(.status.name // "none")"')
else
  now=$(gh api --paginate "repos/$repo/issues?state=open&per_page=100" \
    --jq '.[] | select(.pull_request | not) | "#\(.number)\t\(.status.name // "none")"')
fi || stop "gh could not read the issues of $repo"

tab=$(printf '\t')
changed=0 failed=0
while IFS=$tab read -r id ours rest; do
  # The mapping. The table in "Where work stands" of docs/walkthrough.md, in
  # the repository this skill comes from, shows it too: change both.
  case $ours in
    status | Done) continue ;;
    Backlog) want=Backlog ;;
    Shaping | "Ready to build") want=Todo ;;
    Building) want="In progress" ;;
    "Ready to review" | "Merged, not closed") want="In review" ;;
    *) stop "no GitHub status for \"$ours\" of $id" ;;
  esac
  have=$(printf '%s\n' "$now" | awk -F '\t' -v id="$id" '$1 == id { print $2 }')
  [ "$have" = "$want" ] && continue
  # Setting a status on a closed issue reopens it, and this one may have been
  # closed since the list was read.
  state=$(gh api "repos/$repo/issues/${id#\#}" --jq .state)
  case $state in
    open) ;;
    closed) continue ;;
    *) echo "FAILED: $id stays $have, because its state could not be read"; failed=1; continue ;;
  esac
  # Read the status back from the answer: GitHub can accept a call and drop a value.
  got=$(gh api -X PATCH "repos/$repo/issues/${id#\#}" -f status="$want" --jq '.status.name // "none"')
  if [ "$got" = "$want" ]; then
    echo "$id: $have -> $want"; changed=1
  else
    echo "FAILED: $id stays $have, not $want"; failed=1
  fi
done <<ROWS
$rows
ROWS
[ $failed = 0 ] || exit 1
[ $changed = 1 ] || echo "all match"
