#!/bin/sh
# Builds sim404-skill.zip for uploading in Claude (Customize > Skills > Upload a skill).
# Packs the committed skills/sim404 folder, so commit changes first.
# Usage: sh scripts/package-skill.sh
cd "$(git rev-parse --show-toplevel)" || exit 1
git archive --format=zip -o sim404-skill.zip HEAD:skills sim404 && echo "Built sim404-skill.zip"
