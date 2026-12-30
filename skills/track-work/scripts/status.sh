#!/bin/sh
# Prints the status of every open work item and ticket, or of one, open or
# closed. Reads GitHub and changes nothing.
# Usage: sh status.sh [<number>]
# Exit 0: prints a header and one tab-separated line per issue.
# Exit 1: prints why no status can be given.
stop() { echo "STOP: $1"; exit 1; }
n=${1-}; n=${n#\#}
case $n in *[!0-9]*) stop "usage: sh status.sh [<number>]" ;; esac
top=$(git rev-parse --show-toplevel 2>/dev/null) || stop "this folder is not inside a git repository"
cd "$top" || exit 1
repo=$(sed -n 's/^Work items are GitHub issues in `\([^`]*\)`.*/\1/p' docs/workflow/tracker.md 2>/dev/null)
[ -n "$repo" ] || stop "no repository in docs/workflow/tracker.md; ask the user to run setup-workflow"
BRANCH=$(sed -n 's/^- Work branch: `\([^`]*<number>[^`]*\)`.*/\1/p' docs/workflow/git.md 2>/dev/null)
[ -n "$BRANCH" ] || stop "no work branch with <number> in docs/workflow/git.md; ask the user to run setup-workflow"
SLICE=$(sed -n 's/^- Slice branch: `\([^`]*<ticket>[^`]*\)`.*/\1/p' docs/workflow/git.md)
[ -n "$SLICE" ] || stop "no slice branch with <ticket> in docs/workflow/git.md; ask the user to copy the Slice branch line and the paragraph on its placeholders from the git.md template of setup-workflow, because a rerun keeps an old line"
PRS=$(gh pr list --repo "$repo" --state open --limit 1000 --json number,headRefName,isDraft,isCrossRepository) ||
  stop "gh could not list the pull requests of $repo"
# The branch names alone: a merged pull request matters only by its branch.
MERGED=$(gh pr list --repo "$repo" --state merged --limit 1000 --json headRefName,isCrossRepository \
  --jq '[.[] | select(.isCrossRepository | not) | .headRefName]') ||
  stop "gh could not list the merged pull requests of $repo"
export BRANCH SLICE PRS MERGED

# The first branch that holds gives the status.
filter='
  (if type == "array" then .[] else . end) | . as $i
  | if .url | test("/pull/") then error("#\(.number) is a pull request, not an issue") else . end
  # An issue with a parent is the ticket of a slice, built on a slice branch.
  | (if .parent then $ENV.SLICE | gsub("<number>"; $i.parent.number | tostring) | gsub("<ticket>"; $i.number | tostring)
     else $ENV.BRANCH | gsub("<number>"; $i.number | tostring) end) as $name
  | ("^" + ($name | gsub("<(slice )?slug>"; "[^/]+")) + "$") as $branch
  # A fork can use the same branch name for other work.
  | [$ENV.PRS | fromjson | .[] | select((.isCrossRepository | not) and (.headRefName | test($branch)))] as $prs
  | (if .state == "CLOSED" then "Done"
     elif any($prs[]; .isDraft | not) then "Ready to review"
     elif ($prs | length) > 0 then "Building"
     elif .stateReason != "REOPENED" and any($ENV.MERGED | fromjson | .[]; test($branch)) then "Merged, not closed"
     # A ticket exists only once the spec of its work item is approved.
     elif .parent then "Ready to build"
     elif (.body | test("(^|\n)## Review\\s+Published on [^\n]*run by the user as approval")) then "Ready to build"
     elif (.assignees | length) > 0 then "Shaping"
     else "Backlog" end) as $status
  | def list: if length > 0 then join(",") else "-" end;
    ["#\(.number)", $status, ([.assignees[].login] | list), ([$prs[] | "#\(.number)"] | list),
     (if .parent then "#\(.parent.number)" else "-" end),
     ([.blockedBy.nodes[] | select(.state == "OPEN") | "#\(.number)"] | list), .title]
  | @tsv'
fields=number,title,state,stateReason,body,assignees,parent,blockedBy,url
if [ -n "$n" ]; then
  out=$(gh issue view "$n" --repo "$repo" --json "$fields" --jq "$filter") || stop "gh could not read #$n in $repo"
else
  out=$(gh issue list --repo "$repo" --state open --limit 1000 --json "$fields" --jq "$filter") ||
    stop "gh could not list the issues of $repo"
fi
printf 'number\tstatus\tassignees\tpull request\tparent\tblocked by\ttitle\n'
[ -z "$out" ] || printf '%s\n' "$out"
