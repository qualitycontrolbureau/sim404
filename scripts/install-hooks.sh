#!/bin/sh
# Copies the repo guard into .git/hooks, where the global guard hands over to it.
# Run once after cloning: sh scripts/install-hooks.sh
cd "$(git rev-parse --show-toplevel)" || exit 1
cp .githooks/pre-commit "$(git rev-parse --git-dir)/hooks/pre-commit"
echo "Installed repo pre-commit guard."
