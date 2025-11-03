#!/usr/bin/env pwsh

<#
.SYNOPSIS
    Commit spec-related code changes and track them in commit history

.DESCRIPTION
    This script commits code changes to the current feature branch and automatically
    records the commit in specs/NNN-feature/commits.md with full tracking information.

.PARAMETER Json
    Output results in JSON format for programmatic consumption

.PARAMETER CommitMessage
    The commit message (remaining arguments after flags)

.EXAMPLE
    .\commit-with-spec.ps1 "Add user authentication endpoints"
    .\commit-with-spec.ps1 -Json "Fix token validation bug"
#>

param(
    [switch]$Json,
    [Parameter(ValueFromRemainingArguments=$true)]
    [string[]]$CommitMessageArgs
)

$ErrorActionPreference = "Stop"

# Source common functions
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $scriptDir "common.ps1")

# Get feature paths
$paths = Get-FeaturePaths

# Extract feature number from branch name
$featureNum = $null
$currentBranch = $paths.CURRENT_BRANCH

if ($currentBranch -match '^(\d{3})-') {
    $featureNum = $matches[1]
} else {
    Write-Error "ERROR: Not on a feature branch. Current branch: $currentBranch"
    Write-Error "Please run this command from a feature branch (e.g., 001-feature-name)"
    exit 1
}

$featureBranch = $currentBranch
$featureDir = $paths.FEATURE_DIR

# Validate we're in a git repo
if (-not (Test-Path (Join-Path $featureDir ".git" -Resolve -ErrorAction SilentlyContinue))) {
    # Git check is done implicitly, just proceed
}

# Check for changes
$stagedChanges = $false
$unstagedChanges = $false

try {
    $gitStatus = git status --porcelain 2>$null
    if ($gitStatus) {
        $unstagedChanges = $true
    }

    $diffCached = git diff --cached --quiet 2>$null
    if ($LASTEXITCODE -ne 0) {
        $stagedChanges = $true
    }
} catch {
    $unstagedChanges = $true
}

# If there are unstaged changes but no staged changes, stage everything
if ($unstagedChanges -and -not $stagedChanges) {
    git add . 2>$null
} elseif (-not $unstagedChanges -and -not $stagedChanges) {
    if ($Json) {
        @{
            STATUS = "NO_CHANGES"
            MESSAGE = "No changes to commit"
        } | ConvertTo-Json
    } else {
        Write-Output "No changes to commit"
    }
    exit 0
}

# Join commit message arguments
$commitMsg = ""
if ($CommitMessageArgs -and $CommitMessageArgs[0]) {
    $commitMsg = ($CommitMessageArgs -join " ").Trim()
}

# Generate default message if not provided
if ([string]::IsNullOrEmpty($commitMsg)) {
    $commitMsg = "Implementation update"
}

# Format message with spec prefix
$formattedMsg = "[SPEC-$featureNum] $commitMsg"

# Create the commit
try {
    git commit -m $formattedMsg 2>$null
} catch {
    if ($Json) {
        @{
            STATUS = "NO_CHANGES"
            MESSAGE = "Nothing to commit"
        } | ConvertTo-Json
    } else {
        Write-Output "Nothing new to commit"
    }
    exit 0
}

# Get commit metadata
$commitHash = git rev-parse HEAD
$commitShortHash = git rev-parse --short HEAD
$commitDate = git log -1 --format=%cd --date=iso HEAD
$filesChanged = @(git diff-tree --no-commit-id --name-only -r HEAD)
$filesChangedCount = $filesChanged.Count

# Ensure feature directory exists
if (-not (Test-Path $featureDir)) {
    New-Item -ItemType Directory -Path $featureDir -Force | Out-Null
}

# Update commits.md file
$commitsFile = Join-Path $featureDir "commits.md"

# Create commits.md if it doesn't exist
if (-not (Test-Path $commitsFile)) {
    @"
# Commit History: $featureBranch

Tracking commits related to specification **$featureBranch**.

This file is automatically maintained by `/speckit.commit` command.

---

"@ | Out-File -FilePath $commitsFile -Encoding utf8 -NoNewline
}

# Append commit record
$fileList = ""
if ($filesChangedCount -gt 0) {
    $fileList = ($filesChanged | ForEach-Object { "- $_" }) -join "`n"
}

$commitEntry = @"

## Commit: $commitShortHash

**Full Hash**: ``$commitHash``
**Date**: $commitDate
**Message**: $commitMsg
**Files Changed**: $filesChangedCount

"@

if ($filesChangedCount -gt 0) {
    $commitEntry += @"
**Changed Files**:
$fileList

"@
}

Add-Content -Path $commitsFile -Value $commitEntry -Encoding utf8

# Output results
if ($Json) {
    @{
        COMMIT_HASH = $commitShortHash
        COMMIT_FULL_HASH = $commitHash
        FEATURE_NUM = $featureNum
        FEATURE_BRANCH = $featureBranch
        SPEC_ID = $featureNum
        COMMITS_FILE = $commitsFile
        COMMIT_MESSAGE = $formattedMsg
        FILES_CHANGED_COUNT = $filesChangedCount
        TIMESTAMP = $commitDate
        STATUS = "SUCCESS"
    } | ConvertTo-Json
} else {
    Write-Output "✓ Committed: $commitShortHash"
    Write-Output "✓ Spec: $featureNum ($featureBranch)"
    Write-Output "✓ Files changed: $filesChangedCount"
    Write-Output "✓ Message: $formattedMsg"
    Write-Output "✓ Updated: $commitsFile"
}

