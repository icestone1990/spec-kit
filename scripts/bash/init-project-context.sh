#!/usr/bin/env bash
# Initialize project context file for Spec Kit
# This script helps users create their project-context.md with a guided setup

set -e

# Parse command line arguments
JSON_MODE=false
ARGS=()

for arg in "$@"; do
    case "$arg" in
        --json)
            JSON_MODE=true
            ;;
        --help|-h)
            echo "Usage: $0 [--json]"
            echo "  --json    Output results in JSON format"
            echo "  --help    Show this help message"
            exit 0
if ! $JSON_MODE; then
    echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║  Spec Kit - Project Context Setup     ║${NC}"
    echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
    echo ""
fi
    esac
done

    if ! $JSON_MODE; then
        echo -e "${YELLOW}⚠ Project context file already exists at:${NC}"
        echo -e "  $PROJECT_CONTEXT"
        echo ""
        read -p "Do you want to overwrite it? (y/N): " -n 1 -r
        echo ""
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo -e "${GREEN}✓ Keeping existing project context${NC}"
            exit 0
        fi
    else
        # In JSON mode, output existing file and exit
        printf '{"PROJECT_CONTEXT":"%s","TEMPLATE":"%s","STATUS":"exists"}\n' \
            "$PROJECT_CONTEXT" "$TEMPLATE"
else
    RED=''
    GREEN=''
    YELLOW=''
    BLUE=''
    NC=''
    if ! $JSON_MODE; then
        echo -e "${RED}✗ Template not found at: $TEMPLATE${NC}"
    else
        printf '{"ERROR":"Template not found at: %s"}\n' "$TEMPLATE"
    fi

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

PROJECT_CONTEXT="$REPO_ROOT/.specify/memory/project-context.md"
# Interactive mode (only in non-JSON mode)
if ! $JSON_MODE; then
    echo -e "${GREEN}Let's set up your project context!${NC}"
    echo -e "${YELLOW}(Press Enter to skip any field)${NC}"
    echo ""

    # Language/Version
    read -p "Language/Version (e.g., Python 3.11, TypeScript 5.x): " LANG
    LANG=${LANG:-"<!-- TODO: Fill in -->"}

    # Framework
    read -p "Primary Framework (e.g., FastAPI, Next.js, Actix-web): " FRAMEWORK
    FRAMEWORK=${FRAMEWORK:-"<!-- TODO: Fill in -->"}

    # Database
    read -p "Database (e.g., PostgreSQL 15, MongoDB, SQLite, N/A): " DATABASE
    DATABASE=${DATABASE:-"N/A"}

    # Project Type
    read -p "Project Type (e.g., Web API, CLI tool, Microservice): " PROJECT_TYPE
    PROJECT_TYPE=${PROJECT_TYPE:-"<!-- TODO: Fill in -->"}

    # Dependencies
    read -p "Primary Dependencies (e.g., SQLAlchemy, Prisma): " DEPENDENCIES
    DEPENDENCIES=${DEPENDENCIES:-"<!-- TODO: Fill in -->"}
else
    # In JSON mode, use defaults or try to infer from repository
    LANG="<!-- TODO: Fill in -->"
    FRAMEWORK="<!-- TODO: Fill in -->"
    DATABASE="N/A"
    PROJECT_TYPE="<!-- TODO: Fill in -->"
    DEPENDENCIES="<!-- TODO: Fill in -->"
fi
fi

# Create memory directory if it doesn't exist
mkdir -p "$(dirname "$PROJECT_CONTEXT")"

# Interactive mode
echo -e "${GREEN}Let's set up your project context!${NC}"
echo -e "${YELLOW}(Press Enter to skip any field)${NC}"
echo ""

# Language/Version
read -p "Language/Version (e.g., Python 3.11, TypeScript 5.x): " LANG
LANG=${LANG:-"<!-- TODO: Fill in -->"}

# Framework
read -p "Primary Framework (e.g., FastAPI, Next.js, Actix-web): " FRAMEWORK
FRAMEWORK=${FRAMEWORK:-"<!-- TODO: Fill in -->"}

# Database
read -p "Database (e.g., PostgreSQL 15, MongoDB, SQLite, N/A): " DATABASE
DATABASE=${DATABASE:-"N/A"}

# Project Type
read -p "Project Type (e.g., Web API, CLI tool, Microservice): " PROJECT_TYPE
PROJECT_TYPE=${PROJECT_TYPE:-"<!-- TODO: Fill in -->"}

# Dependencies
read -p "Primary Dependencies (e.g., SQLAlchemy, Prisma): " DEPENDENCIES
DEPENDENCIES=${DEPENDENCIES:-"<!-- TODO: Fill in -->"}

# Create the file from template with filled values
cat > "$PROJECT_CONTEXT" << EOF
# Project Context

> **Purpose**: This file stores existing project information to provide consistent context for all Spec Kit operations. Update this file as your technology stack evolves.

---

## Current Technology Stack

**Language/Version**: $LANG

**Primary Framework**: $FRAMEWORK

**Database**: $DATABASE

**Project Type**: $PROJECT_TYPE

**Primary Dependencies**: $DEPENDENCIES

---

## Development Environment

### Build Commands

<!-- Example:
- Build: \`cargo build --release\`
- Test: \`cargo test\`
- Lint: \`cargo clippy\`
-->

### Environment Setup

<!-- Example:
- Use \`pyenv\` to manage Python versions
- Run \`uv sync\` to install dependencies
- Set \`DATABASE_URL\` environment variable before running tests
-->

### Common Commands

<!-- Example:
- Start dev server: \`uvicorn app.main:app --reload\`
- Run migrations: \`alembic upgrade head\`
- Format code: \`ruff format .\`
-->

---

## Project Structure

<!-- Example:
\`\`\`
src/
  app/
    api/
    models/
    services/
tests/
docs/
\`\`\`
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
- Branch naming: \`feature/description\`, \`fix/description\`, \`chore/description\`
- Commit messages: Use conventional commits format
- Always rebase before merge
- Squash commits for cleaner history
-->

---

## Known Issues & Workarounds
# Output results
if $JSON_MODE; then
    # For AI agent consumption
    printf '{"PROJECT_CONTEXT":"%s","TEMPLATE":"%s","STATUS":"created"}\n' \
        "$PROJECT_CONTEXT" "$TEMPLATE"
else
    # Human-readable output
    echo ""
    echo -e "${GREEN}✓ Project context created successfully!${NC}"
    echo -e "  Location: $PROJECT_CONTEXT"
    echo ""
    echo -e "${BLUE}Next steps:${NC}"
    echo -e "  1. Edit $PROJECT_CONTEXT to fill in remaining details"
    echo -e "  2. Run ${YELLOW}/speckit.plan${NC} - it will automatically use this context"
    echo -e "  3. Update the file as your project evolves"
    echo ""
    echo -e "${GREEN}Benefits:${NC}"
    echo -e "  ✓ No need to re-enter tech stack for every feature"
    echo -e "  ✓ Consistent architecture across all features"
    echo -e "  ✓ AI agents understand your project conventions"
    echo ""
fi
- Controllers should only handle HTTP concerns
- Dependency injection via FastAPI's Depends()
-->

---

## Important Notes

<!-- Any other context that AI agents should know about this project -->

---

**Last Updated**: $(date +"%Y-%m-%d")
EOF

echo ""
echo -e "${GREEN}✓ Project context created successfully!${NC}"
echo -e "  Location: $PROJECT_CONTEXT"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo -e "  1. Edit $PROJECT_CONTEXT to fill in remaining details"
echo -e "  2. Run ${YELLOW}/speckit.plan${NC} - it will automatically use this context"
echo -e "  3. Update the file as your project evolves"
echo ""
echo -e "${GREEN}Benefits:${NC}"
echo -e "  ✓ No need to re-enter tech stack for every feature"
echo -e "  ✓ Consistent architecture across all features"
echo -e "  ✓ AI agents understand your project conventions"
echo ""

