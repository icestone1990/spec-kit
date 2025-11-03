---
description: Commit code changes and automatically track which spec this commit belongs to, creating audit trail for implementation.
scripts:
  sh: scripts/bash/commit-with-spec.sh --json "{ARGS}"
  ps: scripts/powershell/commit-with-spec.ps1 -Json "{ARGS}"
---

## User Input

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

The text the user typed after `/speckit.commit` in the triggering message **is** the commit message. This commit message should briefly describe the changes being committed.

Given that commit message, do this:

1. **Get current feature context**: Run `{SCRIPT}` from repo root to get FEATURE_DIR, CURRENT_BRANCH, and feature number. All file paths must be absolute.

2. **Validate prerequisites**:
   - Verify you are on a feature branch (NNN-feature-name format)
   - Check if there are staged or unstaged changes to commit
   - Ensure feature spec exists (specs/NNN-feature/spec.md)

3. **Generate commit**:
   - If user provided commit message in $ARGUMENTS, use it (clean and format)
   - Otherwise, generate descriptive message based on changed files
   - Automatically prefix message with `[SPEC-NNN]` where NNN is feature number
   - Examples:
     - User input: "Add email validation" → Commit message: "[SPEC-001] Add email validation"
     - User input: "Fix token expiration bug" → "[SPEC-003] Fix token expiration bug"
   - If no message provided and no obvious description exists, use: "[SPEC-NNN] Implementation update"

4. **Execute Git commit**:
   - Stage all changes: `git add .`
   - Create commit with formatted message
   - Capture commit metadata (hash, date, changed files)

5. **Update spec tracking**:
   - Create or append to `specs/NNN-feature/commits.md` file
   - Record commit details in structured format:
     - Commit hash (short and full)
     - Timestamp
     - Commit message
     - List of changed files
     - Brief summary of what changed

6. **Report completion**:
   - Display commit hash (short form)
   - Display spec number
   - Display updated commits.md path
   - Provide Git link format for reference (e.g., if in GitHub)

## Key Rules

- **Spec branch required**: Command MUST fail with clear error if not on a feature branch
- **No empty commits**: If no changes, exit gracefully with message
- **Automatic prefixing**: Always add [SPEC-NNN] prefix regardless of user input
- **Atomic tracking**: Each commit recorded immediately in commits.md
- **File preservation**: Never delete or overwrite commits.md, only append
- **Format consistency**: Maintain consistent formatting in commits.md across all commits

## Output Format

For JSON output (used by AI agents):
```json
{
  "COMMIT_HASH": "a1b2c3d4e5f6",
  "COMMIT_FULL_HASH": "a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1",
  "FEATURE_NUM": "001",
  "FEATURE_BRANCH": "001-feature-name",
  "SPEC_ID": "001",
  "COMMITS_FILE": "/path/to/specs/001-feature-name/commits.md",
  "COMMIT_MESSAGE": "[SPEC-001] User input message",
  "FILES_CHANGED_COUNT": 5,
  "TIMESTAMP": "2025-11-03T14:30:45+0000"
}
```

For human output:
```
✓ Committed: a1b2c3d
✓ Spec: 001 (001-feature-name)
✓ Files changed: 5
✓ Updated: specs/001-feature-name/commits.md
```

