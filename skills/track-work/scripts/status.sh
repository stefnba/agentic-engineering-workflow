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
PRS=$(gh pr list --repo "$repo" --state open --limit 1000 --json number,headRefName,isDraft) ||
  stop "gh could not list the pull requests of $repo"
export BRANCH PRS

# The first branch that holds gives the status.
filter='
  (if type == "array" then .[] else . end) | . as $i
  | if .url | test("/pull/") then error("#\(.number) is a pull request, not an issue") else . end
  | ("^" + ($ENV.BRANCH | gsub("<number>"; $i.number | tostring) | gsub("<slug>"; "[^/]+")) + "$") as $branch
  | [$ENV.PRS | fromjson | .[] | select(.headRefName | test($branch))] as $prs
  | (if .state == "CLOSED" then "Done"
     elif any($prs[]; .isDraft | not) then "Ready to review"
     elif ($prs | length) > 0 then "Building"
     elif (.body | test("(^|\n)## Review\\s+Published on [^\n]*run by the user as approval")) then "Ready to build"
     elif (.assignees | length) > 0 then "Shaping"
     else "Backlog" end) as $status
  | def list: if length > 0 then join(",") else "-" end;
    ["#\(.number)", $status, ([.assignees[].login] | list), ([$prs[] | "#\(.number)"] | list),
     (if .parent then "#\(.parent.number)" else "-" end), .title]
  | @tsv'
fields=number,title,state,body,assignees,parent,url
if [ -n "$n" ]; then
  out=$(gh issue view "$n" --repo "$repo" --json "$fields" --jq "$filter") || stop "gh could not read #$n in $repo"
else
  out=$(gh issue list --repo "$repo" --state open --limit 1000 --json "$fields" --jq "$filter") ||
    stop "gh could not list the issues of $repo"
fi
printf 'number\tstatus\tassignees\tpull request\tparent\ttitle\n'
[ -z "$out" ] || printf '%s\n' "$out"
