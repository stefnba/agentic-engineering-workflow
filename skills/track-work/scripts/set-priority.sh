#!/bin/sh
# Sets GitHub's Priority field on one issue. gh has no flag for issue fields,
# so this looks up the field's ID by name and calls the API.
# Usage: sh set-priority.sh <number> <priority>
# Exit 0: prints the priority GitHub now holds.
# Exit 1: prints why it could not be set.
stop() { echo "STOP: $1"; exit 1; }
n=${1-}; n=${n#\#}
case $n in "" | *[!0-9]*) stop "usage: sh set-priority.sh <number> <priority>" ;; esac
[ -n "${2-}" ] || stop "usage: sh set-priority.sh <number> <priority>"
top=$(git rev-parse --show-toplevel 2>/dev/null) || stop "this folder is not inside a git repository"
repo=$(sed -n 's/^Work items are GitHub issues in `\([^`]*\)`.*/\1/p' "$top/docs/workflow/tracker.md" 2>/dev/null)
[ -n "$repo" ] || stop "no repository in docs/workflow/tracker.md; ask the user to run setup-workflow"
field=$(gh api graphql -F owner="${repo%/*}" -F name="${repo#*/}" -f query='
  query($owner: String!, $name: String!) { repository(owner: $owner, name: $name) {
    issueFields(first: 25) { nodes { ... on IssueFieldSingleSelect { fullDatabaseId name } } } } }' \
  --jq '.data.repository.issueFields.nodes[] | select(.name == "Priority") | .fullDatabaseId') ||
  stop "gh could not read the issue fields of $repo"
[ -n "$field" ] || stop "$repo has no Priority field; the user adds it in the account's settings"
# Read the value back from the answer: GitHub can accept a call and drop a value.
got=$(gh api "repos/$repo/issues/$n/issue-field-values" -F "issue_field_values[][field_id]=$field" \
  -f "issue_field_values[][value]=$2" --jq '.[] | select(.issue_field_name == "Priority") | .single_select_option.name') ||
  stop "GitHub did not set the priority of #$n; its message is above"
[ "$got" = "$2" ] || stop "GitHub kept the priority of #$n as \"$got\""
echo "#$n: $got"
