#!/bin/sh
# Applies to a repository the GitHub settings that no file carries. Safe to run again.
# Usage: tools/github.sh [owner/name], by default the repository of this folder.
set -eu
cd "$(dirname "$0")/.."
repo=${1:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}

# Squash only: the title of the pull request becomes the commit, its description stays on GitHub.
gh api --silent -X PATCH "repos/$repo" \
  -F allow_squash_merge=true -F allow_merge_commit=false -F allow_rebase_merge=false \
  -f squash_merge_commit_title=PR_TITLE -f squash_merge_commit_message=BLANK \
  -F allow_auto_merge=true -F delete_branch_on_merge=true \
  -F has_projects=false -F has_wiki=false

# A workflow asks for the rights it needs, and never opens or approves a pull request.
gh api --silent -X PUT "repos/$repo/actions/permissions/workflow" \
  -f default_workflow_permissions=read -F can_approve_pull_request_reviews=false

if [ "$(gh api "repos/$repo" --jq .private)" = true ]; then
  echo "$repo: merges and workflows are set. It is private: main is NOT protected. Run this again once it is public."
  exit
fi

gh api --silent -X PATCH "repos/$repo" --input - <<'JSON'
{ "security_and_analysis": {
  "secret_scanning": { "status": "enabled" },
  "secret_scanning_push_protection": { "status": "enabled" }
} }
JSON

id=$(gh api "repos/$repo/rulesets" --jq '.[] | select(.name == "default") | .id')
if [ -n "$id" ]; then
  gh api --silent -X PUT "repos/$repo/rulesets/$id" --input .github/ruleset.json
else
  gh api --silent -X POST "repos/$repo/rulesets" --input .github/ruleset.json
fi
echo "$repo: merges, workflows, secrets and main are set. See https://github.com/$repo/rules"
