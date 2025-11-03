#!/usr/bin/env pwsh
# Initialize project context file for Spec Kit
# This script helps users create their project-context.md with a guided setup

[CmdletBinding()]
param(
    [switch]$Json
)

$ErrorActionPreference = 'Stop'

# Get script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir '../..')

$ProjectContext = Join-Path $RepoRoot '.specify/memory/project-context.md'
$Template = Join-Path $RepoRoot '.specify/templates/project-context-template.md'

if (-not $Json) {
    Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Blue
    Write-Host "║  Spec Kit - Project Context Setup     ║" -ForegroundColor Blue
    Write-Host "╚════════════════════════════════════════╝" -ForegroundColor Blue
    Write-Host ""
}

# Check if project context already exists
if (Test-Path $ProjectContext) {
    if (-not $Json) {
        Write-Host "⚠ Project context file already exists at:" -ForegroundColor Yellow
        Write-Host "  $ProjectContext"
        Write-Host ""
        $response = Read-Host "Do you want to overwrite it? (y/N)"
        if ($response -notmatch '^[Yy]$') {
            Write-Host "✓ Keeping existing project context" -ForegroundColor Green
            exit 0
        }
    } else {
        # In JSON mode, output existing file and exit
        $result = @{
            PROJECT_CONTEXT = $ProjectContext
            TEMPLATE = $Template
            STATUS = "exists"
        }
        Write-Output ($result | ConvertTo-Json -Compress)
        exit 0
    }
}

# Check if template exists
if (-not (Test-Path $Template)) {
    if (-not $Json) {
        Write-Host "✗ Template not found at: $Template" -ForegroundColor Red
    } else {
        $error = @{ ERROR = "Template not found at: $Template" }
        Write-Output ($error | ConvertTo-Json -Compress)
    }
    exit 1
}

# Create memory directory if it doesn't exist
$memoryDir = Split-Path -Parent $ProjectContext
New-Item -ItemType Directory -Path $memoryDir -Force | Out-Null

# Interactive mode (only in non-JSON mode)
if (-not $Json) {
    Write-Host "Let's set up your project context!" -ForegroundColor Green
    Write-Host "(Press Enter to skip any field)" -ForegroundColor Yellow
    Write-Host ""

    # Language/Version
    $lang = Read-Host "Language/Version (e.g., Python 3.11, TypeScript 5.x)"
    if ([string]::IsNullOrWhiteSpace($lang)) { $lang = "<!-- TODO: Fill in -->" }

    # Framework
    $framework = Read-Host "Primary Framework (e.g., FastAPI, Next.js, Actix-web)"
    if ([string]::IsNullOrWhiteSpace($framework)) { $framework = "<!-- TODO: Fill in -->" }

    # Database
    $database = Read-Host "Database (e.g., PostgreSQL 15, MongoDB, SQLite, N/A)"
    if ([string]::IsNullOrWhiteSpace($database)) { $database = "N/A" }

    # Project Type
    $projectType = Read-Host "Project Type (e.g., Web API, CLI tool, Microservice)"
    if ([string]::IsNullOrWhiteSpace($projectType)) { $projectType = "<!-- TODO: Fill in -->" }

    # Dependencies
    $dependencies = Read-Host "Primary Dependencies (e.g., SQLAlchemy, Prisma)"
    if ([string]::IsNullOrWhiteSpace($dependencies)) { $dependencies = "<!-- TODO: Fill in -->" }
} else {
    # In JSON mode, use defaults
    $lang = "<!-- TODO: Fill in -->"
    $framework = "<!-- TODO: Fill in -->"
    $database = "N/A"
    $projectType = "<!-- TODO: Fill in -->"
    $dependencies = "<!-- TODO: Fill in -->"
}

# Framework
$framework = Read-Host "Primary Framework (e.g., FastAPI, Next.js, Actix-web)"
if ([string]::IsNullOrWhiteSpace($framework)) { $framework = "<!-- TODO: Fill in -->" }

# Database
$database = Read-Host "Database (e.g., PostgreSQL 15, MongoDB, SQLite, N/A)"
if ([string]::IsNullOrWhiteSpace($database)) { $database = "N/A" }

# Project Type
$projectType = Read-Host "Project Type (e.g., Web API, CLI tool, Microservice)"
if ([string]::IsNullOrWhiteSpace($projectType)) { $projectType = "<!-- TODO: Fill in -->" }

# Dependencies
$dependencies = Read-Host "Primary Dependencies (e.g., SQLAlchemy, Prisma)"
if ([string]::IsNullOrWhiteSpace($dependencies)) { $dependencies = "<!-- TODO: Fill in -->" }

# Get current date
$currentDate = Get-Date -Format "yyyy-MM-dd"

# Create the file from template with filled values
$content = @"
# Project Context

> **Purpose**: This file stores existing project information to provide consistent context for all Spec Kit operations. Update this file as your technology stack evolves.

---

## Current Technology Stack

**Language/Version**: $lang

**Primary Framework**: $framework

**Database**: $database

**Project Type**: $projectType

**Primary Dependencies**: $dependencies

---

## Development Environment

### Build Commands

<!-- Example:
- Build: ``cargo build --release``
- Test: ``cargo test``
- Lint: ``cargo clippy``
-->

### Environment Setup

<!-- Example:
- Use ``pyenv`` to manage Python versions
- Run ``uv sync`` to install dependencies
- Set ``DATABASE_URL`` environment variable before running tests
-->

### Common Commands

<!-- Example:
- Start dev server: ``uvicorn app.main:app --reload``
- Run migrations: ``alembic upgrade head``
- Format code: ``ruff format .``
-->

---

## Project Structure

<!-- Example:
``````
src/
  app/
    api/
    models/
    services/
tests/
docs/
``````
-->

---

## Code Style Guidelines

<!-- Example:
- Follow PEP 8 for Python code
- Use type hints for all function signatures
- Maximum line length: 100 characters
- Use descriptive variable names (no single-letter vars except loop counters)
-->

---

## Testing Guidelines

<!-- Example:
- All new features must have unit tests
- Integration tests for API endpoints
- Minimum coverage: 80%
- Test files should mirror source structure
-->

---

## Repository Etiquette

<!-- Example:
- Branch naming: ``feature/description``, ``fix/description``, ``chore/description``
- Commit messages: Use conventional commits format
- Always rebase before merge
- Squash commits for cleaner history
-->

---

## Known Issues & Workarounds

<!-- Example:
- SQLite doesn't support ALTER COLUMN - use migrations carefully
- asyncpg requires uvloop on Linux for optimal performance
- Mock AWS services with localstack in tests
-->

---

## Architecture Decisions

<!-- Example:
- Use repository pattern for data access
- Keep business logic in service layer
- Controllers should only handle HTTP concerns
- Dependency injection via FastAPI's Depends()
-->

---

## Important Notes

<!-- Any other context that AI agents should know about this project -->

---

**Last Updated**: $currentDate
"@

Set-Content -Path $ProjectContext -Value $content

# Output results
if ($Json) {
    # For AI agent consumption
    $result = @{
        PROJECT_CONTEXT = $ProjectContext
        TEMPLATE = $Template
        STATUS = "created"
    }
    Write-Output ($result | ConvertTo-Json -Compress)
} else {
    # Human-readable output
    Write-Host ""
    Write-Host "✓ Project context created successfully!" -ForegroundColor Green
    Write-Host "  Location: $ProjectContext"
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Blue
    Write-Host "  1. Edit $ProjectContext to fill in remaining details"
    Write-Host "  2. Run /speckit.plan - it will automatically use this context"
    Write-Host "  3. Update the file as your project evolves"
    Write-Host ""
    Write-Host "Benefits:" -ForegroundColor Green
    Write-Host "  ✓ No need to re-enter tech stack for every feature"
    Write-Host "  ✓ Consistent architecture across all features"
    Write-Host "  ✓ AI agents understand your project conventions"
    Write-Host ""
}
Write-Host "Next steps:" -ForegroundColor Blue
Write-Host "  1. Edit $ProjectContext to fill in remaining details"
Write-Host "  2. Run " -NoNewline
Write-Host "/speckit.plan" -ForegroundColor Yellow -NoNewline
Write-Host " - it will automatically use this context"
Write-Host "  3. Update the file as your project evolves"
Write-Host ""
Write-Host "Benefits:" -ForegroundColor Green
Write-Host "  ✓ No need to re-enter tech stack for every feature"
Write-Host "  ✓ Consistent architecture across all features"
Write-Host "  ✓ AI agents understand your project conventions"
Write-Host ""

