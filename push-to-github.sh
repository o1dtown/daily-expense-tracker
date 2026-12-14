#!/usr/bin/env bash
# Push this repository to a new PUBLIC GitHub repository.
# Requires GitHub CLI (gh) to be installed and authenticated.
# Run from this directory: bash push-to-github.sh <repo-name>

set -e

REPO_NAME="${1:-daily-expense-tracker}"

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) is required. Install it first:"
  echo "  Windows:  winget install --id GitHub.cli"
  echo "  macOS:    brew install gh"
  echo "  Linux:    see https://github.com/cli/cli#installation"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "Not logged in to GitHub. Authenticate with:"
  echo "  gh auth login"
  exit 1
fi

echo "Creating public repository: $REPO_NAME"
gh repo create "$REPO_NAME" --public --source=. --remote=origin --push

echo "Done. Repository URL:"
gh repo view --json url -q .url
