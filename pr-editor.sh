#!/usr/bin/env bash
set -euo pipefail

PR_IDENTIFIER="$1"

shift

if [ -z "$PR_IDENTIFIER" ]; then
    echo "Error: The Pull Request identifier (number, URL, or branch) is required." >&2
    echo "Usage: $0 <PR_IDENTIFIER> [GH_PR_EDIT_FLAGS]" >&2
    exit 1
fi

if [ -z "$@" ]; then
    echo "Warning: No edit flags were provided. The PR '$PR_IDENTIFIER' will be referenced, but nothing will be changed."
fi

echo "Editing Pull Request '$PR_IDENTIFIER' in repository '$GITHUB_REPOSITORY' with the flags: $@"

gh pr edit "$PR_IDENTIFIER" \
    --repo "$GITHUB_REPOSITORY" \
    "$@"

echo "Editing of Pull Request '$PR_IDENTIFIER' completed."
