# Project Context

> **Purpose**: This file stores existing project information to provide consistent context for all Spec Kit operations. Create this file once during project initialization, and update it as your technology stack evolves.

---

## Current Technology Stack

**Language/Version**: <!-- e.g., Python 3.11, TypeScript 5.x, Rust 1.75 -->

**Primary Framework**: <!-- e.g., FastAPI, Next.js, Actix-web -->

**Database**: <!-- e.g., PostgreSQL 15, MongoDB 6.0, SQLite, N/A -->

**Project Type**: <!-- e.g., Web API, CLI tool, Microservice, Desktop app -->

**Primary Dependencies**: <!-- e.g., SQLAlchemy, Prisma, Diesel -->

---

## Development Environment

### Build Commands

<!-- Example:
- Build: `cargo build --release`
- Test: `cargo test`
- Lint: `cargo clippy`
-->

### Environment Setup

<!-- Example:
- Use `pyenv` to manage Python versions
- Run `uv sync` to install dependencies
- Set `DATABASE_URL` environment variable before running tests
-->

### Common Commands

<!-- Example:
- Start dev server: `uvicorn app.main:app --reload`
- Run migrations: `alembic upgrade head`
- Format code: `ruff format .`
-->

---

## Project Structure

<!-- Example:
```
src/
  app/
    api/
    models/
    services/
tests/
docs/
```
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
- Branch naming: `feature/description`, `fix/description`, `chore/description`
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

