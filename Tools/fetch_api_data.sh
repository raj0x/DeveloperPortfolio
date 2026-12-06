#!/usr/bin/env bash
# Author: Raj Gupta
# Purpose: Fetch real GitHub and JSONPlaceholder API responses.

set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
API_DIR="$ROOT_DIR/API"
GITHUB_USERNAME="${1:-raj0x}"
mkdir -p "$API_DIR"

for command_name in curl jq; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "Error: '$command_name' is required. Install with: sudo apt install curl jq -y" >&2
        exit 1
    fi
done

printf 'Fetching GitHub profile for %s...\n' "$GITHUB_USERNAME"
curl --fail --silent --show-error --location \
    "https://api.github.com/users/${GITHUB_USERNAME}" \
    -o "$API_DIR/github_profile.json"

printf 'Fetching JSONPlaceholder posts...\n'
curl --fail --silent --show-error --location \
    'https://jsonplaceholder.typicode.com/posts' \
    -o "$API_DIR/sample_posts.json"

# Validate that the saved responses contain valid JSON.
jq -e . "$API_DIR/github_profile.json" >/dev/null
jq -e 'type == "array"' "$API_DIR/sample_posts.json" >/dev/null

printf '\nGitHub fields requested in the assignment:\n'
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' "$API_DIR/github_profile.json"
printf '\nNumber of JSONPlaceholder posts: '
jq 'length' "$API_DIR/sample_posts.json"
printf '\nSaved real API responses in %s\n' "$API_DIR"
