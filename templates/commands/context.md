---
description: Create or update the project context file that stores existing project information for consistent context across all Spec Kit operations.
scripts:
  sh: scripts/bash/init-project-context.sh --json
  ps: scripts/powershell/init-project-context.ps1 -Json
---

## User Input

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

The `/speckit.context` command helps you create or update the project context file at `/memory/project-context.md`. This file stores existing project information that will be automatically used by other commands (especially `/speckit.plan`) to provide consistent technical context.

### Purpose

The project context file serves as the single source of truth for:
- Current technology stack (language, framework, database)
- Development environment setup
- Common build and test commands
- Code style and testing guidelines
- Repository etiquette and conventions
- Known issues and workarounds
- Architecture decisions

### Execution Flow

1. **Check for existing context**:
   - Look for `/memory/project-context.md`
   - If it exists, load it and prepare to update
   - If user provided arguments, parse them for field updates

2. **Gather project information**:
   
   **Option A - User provided structured input** (e.g., "Python 3.11, FastAPI, PostgreSQL 15"):
   - Parse the user input for key-value information
   - Extract language/version, framework, database, etc.
   - Use these values to populate the template
   
   **Option B - Interactive/Inferential mode** (no structured input):
   - Analyze the repository for clues:
     - Check `pyproject.toml`, `package.json`, `Cargo.toml`, etc. for language and dependencies
     - Look at main application files for framework identification
     - Check for database configuration files or environment variables
   - Infer project type from structure (API, CLI, library, etc.)
   - Ask clarifying questions only if critical information cannot be inferred
   
   **Option C - Update existing context**:
   - If user provided update instructions (e.g., "add Redis as cache"), merge with existing
   - Preserve all existing information unless explicitly updated

3. **Generate the context file**:
   - Use the template at `/templates/project-context-template.md` as structure
   - Fill in all discovered/provided information
   - For sections that couldn't be filled, leave helpful TODO comments
   - Add current date to "Last Updated" field
   - Write to `/memory/project-context.md`

4. **Verify and report**:
   - Confirm the file was created/updated successfully
   - Show a summary of what was captured:
     - Technology stack
     - Any TODOs that need manual completion
     - Suggestion to review and customize optional sections
   - Remind user this context will be automatically used in `/speckit.plan` and other commands

### Smart Detection Examples

**Python Project**:
```bash
# Detect from pyproject.toml
requires-python = ">=3.11"
dependencies = ["fastapi", "sqlalchemy", "psycopg2"]
# → Language: Python 3.11, Framework: FastAPI, Database: PostgreSQL
```

**Node.js Project**:
```json
// Detect from package.json
"engines": { "node": ">=18" },
"dependencies": { "express": "^4.18", "mongoose": "^7.0" }
// → Language: Node.js 18, Framework: Express, Database: MongoDB
```

**Rust Project**:
```toml
# Detect from Cargo.toml
[package]
rust-version = "1.75"
[dependencies]
actix-web = "4.4"
sqlx = { version = "0.7", features = ["postgres"] }
# → Language: Rust 1.75, Framework: Actix-web, Database: PostgreSQL
```

### Output Format

After successful execution, provide:

```
✓ Project context created at: /memory/project-context.md

Summary:
  Language:  Python 3.11
  Framework: FastAPI
  Database:  PostgreSQL 15
  Type:      Web API

Next steps:
  1. Review the generated file and fill in any TODO sections
  2. Add your team's specific conventions to optional sections
  3. Update this file as your technology stack evolves
  4. This context will now be automatically used in /speckit.plan
```

### Integration with Other Commands

Once project-context.md exists:
- `/speckit.plan` will automatically load it for Technical Context
- `/speckit.implement` will use it for code generation consistency
- All agents will have consistent understanding of the project

### Best Practices

1. **Create this FIRST** in your Spec Kit workflow (before `/speckit.specify`)
2. **Keep it updated** when you adopt new technologies
3. **Be specific** about versions (helps with compatibility decisions)
4. **Document conventions** that are unique to your project
5. **Include workarounds** for known issues to prevent agents from suggesting problematic approaches

## Error Handling

- If template is missing: Report error and suggest running spec-kit setup
- If write fails: Check permissions on `.specify/memory/` directory
- If inference fails: Fall back to asking user for key information

