#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <source_repo> <ruleset_id> <target_repo>"
  echo "Example: $0 stupenkov/dotnet-yc-webaot-template 7554744 stupenkov/NEW_REPO"
  exit 1
fi

SOURCE_REPO=$1
RULESET_ID=$2
TARGET_REPO=$3

TMP_FILE=$(mktemp)

echo "📥 Exporting ruleset $RULESET_ID from $SOURCE_REPO..."
gh api \
  -H "Accept: application/vnd.github+json" \
  /repos/$SOURCE_REPO/rulesets/$RULESET_ID > "$TMP_FILE"

echo "🧹 Cleaning JSON..."
# Remove fields not allowed in POST
jq 'del(.id, .node_id, .source, .source_type, .created_at, .updated_at, ._links)' "$TMP_FILE" > cleaned_ruleset.json

echo "📤 Importing ruleset into $TARGET_REPO..."
gh api \
  --method POST \
  -H "Accept: application/vnd.github+json" \
  /repos/$TARGET_REPO/rulesets \
  --input cleaned_ruleset.json

echo "✅ Ruleset copied successfully!"
