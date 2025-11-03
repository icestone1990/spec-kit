# Project Context Feature

## Overview

The `/speckit.context` command creates and manages a project context file that stores existing project information. This provides consistent technical context across all Spec Kit operations, eliminating the need to repeatedly specify your technology stack for each feature.

## Purpose

The project context file (`/memory/project-context.md`) serves as the single source of truth for:

- **Current Technology Stack**: Language, framework, database, and primary dependencies
- **Development Environment**: Build commands, environment setup, and common commands
- **Code Style Guidelines**: Formatting rules, naming conventions, and best practices
- **Testing Guidelines**: Test requirements, coverage targets, and test structure
- **Repository Etiquette**: Branch naming, commit conventions, and merge strategies
- **Known Issues & Workarounds**: Project-specific gotchas and solutions
- **Architecture Decisions**: Patterns, principles, and structural guidelines

## Workflow Integration

### Recommended Workflow Order

```bash
# Step 0: Create project context (one-time setup)
/speckit.context

# Step 1: Create constitution (project principles)
/speckit.constitution

# Step 2: Create feature specification
/speckit.specify Add email notification system

# Step 3: Generate implementation plan (automatically uses context)
/speckit.plan

# Step 4: Create tasks and implement
/speckit.tasks
/speckit.implement
```

## Usage

### Creating Project Context

Run the command to create your project context:

```bash
/speckit.context
```

The AI agent will:
1. Check if a context file already exists
2. Try to infer your technology stack from project files:
   - `pyproject.toml`, `package.json`, `Cargo.toml`, etc.
   - Main application files for framework identification
   - Database configuration files
3. Create `/memory/project-context.md` with detected information
4. Leave TODO comments for information that couldn't be inferred

### Manual Interactive Creation

If you prefer to run the script manually in interactive mode:

```bash
# Bash/Zsh
bash scripts/bash/init-project-context.sh

# PowerShell
pwsh scripts/powershell/init-project-context.ps1
```

### Updating Project Context

To update the context after technology stack changes:

```bash
/speckit.context Update: Added Redis for caching, upgraded to Python 3.12
```

The AI agent will merge your updates with the existing context.

## Integration with `/speckit.plan`

When you run `/speckit.plan`, it automatically:

1. Checks if `project-context.md` exists
2. Reads the technology stack and conventions
3. Uses them as defaults when filling the Technical Context section
4. Allows you to override defaults with specific requirements in your plan input

### Example

**With project-context.md:**
```markdown
# Project Context
Language/Version: Python 3.11
Primary Framework: FastAPI
Database: PostgreSQL 15
```

**Running `/speckit.plan`:**
```bash
/speckit.plan Add Celery for async email tasks
```

**Result**: The AI agent automatically knows to use Python 3.11, FastAPI, and PostgreSQL, and adds Celery to this existing stack.

**Without project-context.md**, you would need to specify everything:
```bash
/speckit.plan Use Python 3.11, FastAPI, PostgreSQL 15, and add Celery for async email tasks
```

## Benefits

### 1. **One-Time Configuration**
Set up your tech stack once, use it for all features.

### 2. **Consistency Guarantee**
All features automatically use the same technology stack, avoiding drift.

### 3. **Reduced Repetition**
Stop re-entering the same information for every feature.

### 4. **Better Context for AI**
Agents understand your project conventions, architectural patterns, and known issues.

### 5. **Flexible Override**
Can still override defaults when needed for specific features.

## File Structure

```
.specify/
├── memory/
│   ├── constitution.md          # Project principles
│   └── project-context.md       # Technology stack & conventions (NEW)
├── templates/
│   └── project-context-template.md
└── specs/
    └── 001-feature-name/
        ├── spec.md
        └── plan.md              # Uses project-context.md automatically
```

## Smart Detection Examples

### Python Project

The AI agent detects from `pyproject.toml`:

```toml
[project]
requires-python = ">=3.11"
dependencies = ["fastapi", "sqlalchemy", "psycopg2"]
```

**Inferred Context:**
- Language: Python 3.11
- Framework: FastAPI
- Database: PostgreSQL

### Node.js Project

The AI agent detects from `package.json`:

```json
{
  "engines": { "node": ">=18" },
  "dependencies": {
    "express": "^4.18",
    "mongoose": "^7.0"
  }
}
```

**Inferred Context:**
- Language: Node.js 18
- Framework: Express
- Database: MongoDB

### Rust Project

The AI agent detects from `Cargo.toml`:

```toml
[package]
rust-version = "1.75"

[dependencies]
actix-web = "4.4"
sqlx = { version = "0.7", features = ["postgres"] }
```

**Inferred Context:**
- Language: Rust 1.75
- Framework: Actix-web
- Database: PostgreSQL

## Best Practices

### 1. Create Early
Run `/speckit.context` before creating your first feature specification.

### 2. Be Specific About Versions
Include exact version numbers to help with compatibility decisions.

### 3. Document Conventions
Fill in the optional sections (Code Style, Testing, Repository Etiquette).

### 4. Keep Updated
Update the file when you adopt new technologies or change conventions.

### 5. Include Workarounds
Document known issues to prevent AI agents from suggesting problematic approaches.

## Template Sections

### Required Sections
- **Current Technology Stack**: Core technologies and versions
- **Primary Dependencies**: Key libraries and frameworks

### Optional Sections (Highly Recommended)
- **Development Environment**: Setup instructions and common commands
- **Project Structure**: Directory layout and organization
- **Code Style Guidelines**: Formatting and naming conventions
- **Testing Guidelines**: Test requirements and structure
- **Repository Etiquette**: Git workflow and conventions
- **Known Issues & Workarounds**: Project-specific gotchas
- **Architecture Decisions**: Patterns and principles

## Technical Implementation

### Scripts

- **Bash**: `scripts/bash/init-project-context.sh`
- **PowerShell**: `scripts/powershell/init-project-context.ps1`

Both scripts support:
- `--json` / `-Json`: Output in JSON format for AI agents
- `--help` / `-Help`: Display usage information
- Interactive mode for manual setup
- Automatic detection mode for AI agents

### Command Template

- **Location**: `templates/commands/context.md`
- **Description**: Guides AI agents through context creation
- **Features**: Smart detection, inference, and update capabilities

### Integration Points

1. **setup-plan.sh/ps1**: Adds `PROJECT_CONTEXT` and `HAS_PROJECT_CONTEXT` to JSON output
2. **plan.md**: Reads and uses project context when available
3. **All commands**: Can reference project context for consistency

## Example Session

```bash
# Initialize project
specify init my-web-app

# Create project context
/speckit.context

# AI detects and creates:
# ✓ Language: Python 3.11
# ✓ Framework: FastAPI
# ✓ Database: PostgreSQL 15
# ✓ Created: /memory/project-context.md

# Review and customize
# (Edit /memory/project-context.md to add conventions)

# Create feature (no tech stack needed!)
/speckit.specify Add user authentication system

# Generate plan (automatically uses context)
/speckit.plan Add JWT-based authentication
# AI knows to use Python 3.11, FastAPI, PostgreSQL automatically

# Implement
/speckit.tasks
/speckit.implement
```

## Troubleshooting

### Context File Already Exists

If you run `/speckit.context` and the file exists:
- **Interactive mode**: Prompts to overwrite
- **AI agent mode**: Returns existing file path without changes

### Template Not Found

Error: `Template not found at: .specify/templates/project-context-template.md`

**Solution**: Ensure you've initialized the project with `specify init` first.

### Inference Fails

If AI cannot detect your tech stack:
- Provide explicit input: `/speckit.context Python 3.11, FastAPI, PostgreSQL`
- Or edit the file manually after creation

## FAQ

**Q: Do I need to create project context for every feature?**  
A: No! Create it once for your project, and all features will use it.

**Q: Can I override project context for a specific feature?**  
A: Yes! Provide explicit tech stack requirements in `/speckit.plan` input.

**Q: What if my project uses multiple languages?**  
A: Document all languages in the context file, and specify which to use in individual plans.

**Q: Should I commit project-context.md to git?**  
A: Yes! It's part of your project's specification and should be version controlled.

**Q: How is this different from constitution.md?**  
A: Constitution defines **principles and rules**. Project context defines **technical implementation details**.

## See Also

- [Quick Start Guide](./quickstart.md)
- [Constitution Command](../templates/commands/constitution.md)
- [Plan Command](../templates/commands/plan.md)
- [Project Context Template](../templates/project-context-template.md)

