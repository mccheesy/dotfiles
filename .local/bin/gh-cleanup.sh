#/usr/bin/env bash

repo=$1

# Ensure the repo argument is provided
if [[ -z "$repo" ]]; then
  echo "Usage: gh-cleanup <owner/repo>"
  return 1
fi

# Fetch all workflow runs for the given repository
runs=$(gh api repos/$repo/actions/runs --paginate | jq -r '.workflow_runs[] | select(.conclusion == "failure") | .id')

while IFS= read -r run; do
  echo "Deleting run $run..."
  gh api -X DELETE repos/$repo/actions/runs/$run --silent
done <<< "$runs"

echo "All workflow runs for $repo have been deleted."
