#!/usr/bin/env bash

set -euo pipefail

# Spec-Kit Commit with Spec Tracking Script
# Commits changes and automatically records them in spec's commit history
# Usage: commit-with-spec.sh [--json] [commit message...]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

# Initialize variables
JSON_MODE=false
COMMIT_MSG=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --json)
            JSON_MODE=true
            shift
            ;;
        *)
            # Remaining args form the commit message
            COMMIT_MSG="$*"
            break
            ;;
    esac
done

# Silence common.sh startup output for JSON mode
if [ "$JSON_MODE" = true ]; then
    exec 3>/dev/null
    exec 1>/dev/null
fi

# Get feature paths and validate git
eval $(get_feature_paths)

# Re-enable output for actual operations
if [ "$JSON_MODE" = true ]; then
    exec 1>&-
    exec 1>&3
    exec 3>&-
fi

# Validate we're on a feature branch
if ! [[ "$CURRENT_BRANCH" =~ ^([0-9]{3})- ]]; then
    echo "ERROR: Not on a feature branch. Current branch: $CURRENT_BRANCH" >&2
    echo "Please run this command from a feature branch (e.g., 001-feature-name)" >&2
    exit 1
fi

FEATURE_NUM="${BASH_REMATCH[1]}"
FEATURE_BRANCH="$CURRENT_BRANCH"

# Check if there are any changes to commit
STAGED_CHANGES=false
UNSTAGED_CHANGES=false

if ! git diff --cached --quiet 2>/dev/null; then
    STAGED_CHANGES=true
fi

if ! git diff --quiet 2>/dev/null; then
    UNSTAGED_CHANGES=true
fi

# If there are unstaged changes but no staged changes, stage everything
if [ "$UNSTAGED_CHANGES" = true ] && [ "$STAGED_CHANGES" = false ]; then
    git add .
elif [ "$UNSTAGED_CHANGES" = false ] && [ "$STAGED_CHANGES" = false ]; then
    if [ "$JSON_MODE" = true ]; then
        printf '{"STATUS":"NO_CHANGES","MESSAGE":"No changes to commit"}\n'
    else
        echo "No changes to commit"
    fi
    exit 0
fi

# Generate commit message if not provided
if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="Implementation update"
fi

# Format commit message with spec prefix
FORMATTED_MSG="[SPEC-$FEATURE_NUM] $COMMIT_MSG"

# Create the commit
if ! git commit -m "$FORMATTED_MSG" 2>/dev/null; then
    # This might fail if there's nothing staged, which is ok
    if [ "$JSON_MODE" = true ]; then
        printf '{"STATUS":"NO_CHANGES","MESSAGE":"Nothing to commit"}\n'
    else
        echo "Nothing new to commit"
    fi
    exit 0
fi

# Get commit metadata
COMMIT_HASH=$(git rev-parse HEAD)
COMMIT_SHORT_HASH=$(git rev-parse --short HEAD)
COMMIT_DATE=$(git log -1 --format=%cd --date=iso HEAD)
FILES_CHANGED=$(git diff-tree --no-commit-id --name-only -r HEAD)
FILES_CHANGED_COUNT=$(echo "$FILES_CHANGED" | grep -c . || echo 0)

# Ensure feature directory exists
mkdir -p "$FEATURE_DIR"

# Update commits.md file
COMMITS_FILE="$FEATURE_DIR/commits.md"

# Create commits.md if it doesn't exist
if [ ! -f "$COMMITS_FILE" ]; then
    cat > "$COMMITS_FILE" << EOF
# Commit History: $FEATURE_BRANCH

Tracking commits related to specification **$FEATURE_BRANCH**.

This file is automatically maintained by \`/speckit.commit\` command.

---

EOF
fi

# Append commit record
cat >> "$COMMITS_FILE" << EOF
## Commit: $COMMIT_SHORT_HASH

**Full Hash**: \`$COMMIT_HASH\`
**Date**: $COMMIT_DATE
**Message**: $COMMIT_MSG
**Files Changed**: $FILES_CHANGED_COUNT

EOF

# Add file list if there are files
if [ "$FILES_CHANGED_COUNT" -gt 0 ]; then
    echo "**Changed Files**:" >> "$COMMITS_FILE"
    echo "$FILES_CHANGED" | sed 's/^/- /' >> "$COMMITS_FILE"
    echo "" >> "$COMMITS_FILE"
fi

# Output results
if [ "$JSON_MODE" = true ]; then
    printf '{"COMMIT_HASH":"%s","COMMIT_FULL_HASH":"%s","FEATURE_NUM":"%s","FEATURE_BRANCH":"%s","SPEC_ID":"%s","COMMITS_FILE":"%s","COMMIT_MESSAGE":"%s","FILES_CHANGED_COUNT":%d,"TIMESTAMP":"%s","STATUS":"SUCCESS"}\n' \
        "$COMMIT_SHORT_HASH" \
        "$COMMIT_HASH" \
        "$FEATURE_NUM" \
        "$FEATURE_BRANCH" \
        "$FEATURE_NUM" \
        "$COMMITS_FILE" \
        "$FORMATTED_MSG" \
        "$FILES_CHANGED_COUNT" \
        "$COMMIT_DATE"
else
    echo "✓ Committed: $COMMIT_SHORT_HASH"
    echo "✓ Spec: $FEATURE_NUM ($FEATURE_BRANCH)"
    echo "✓ Files changed: $FILES_CHANGED_COUNT"
    echo "✓ Message: $FORMATTED_MSG"
    echo "✓ Updated: $COMMITS_FILE"
fi

