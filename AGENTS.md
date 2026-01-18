# Project Agent Configuration

> Universal instructions for AI coding agents (Claude Code, Antigravity, Cursor, Aider, etc.)

## Project Overview

[FILL IN: Brief description of what this project does]

Example: "A task management API built with Node.js and PostgreSQL"

## Architecture

[FILL IN: Key directories and their purposes]

```
src/
├── [entry]/          # Entry point (e.g., app/, index.ts)
├── [core]/           # Core business logic
├── [routes/api]/     # API routes or CLI commands
└── [utils]/          # Shared utilities
tests/                # Test files
docs/                 # Documentation
```

**Key files:**
- Entry point: `[path to main entry]`
- Configuration: `[path to config]`
- Types/Models: `[path to types/models]`

## Development Commands

```bash
# Setup
[npm install / pip install -r requirements.txt / go mod download]

# Run development server
[npm run dev / python main.py / go run .]

# Run tests
[npm test / pytest / go test ./...]

# Build for production
[npm run build / python setup.py build / go build]

# Lint/Format
[npm run lint / black . / gofmt -w .]
```

## Agentic Workflow

When working autonomously, follow this loop:

1. **Read context**: Check `docs/plans/activity.md` for previous work
2. **Find next task**: Read `docs/plans/plan.md`, find first task where `passes: false`
3. **Execute**: Complete all steps for that task
4. **Verify**: Run the verification method specified in the task
   - Tests: Run test command, ensure they pass
   - Screenshots: Capture UI state with Playwright
   - Output: Check CLI output matches expected
5. **Update plan**: Set `passes: true` for completed task
6. **Log activity**: Append iteration summary to `docs/plans/activity.md`
7. **Check completion**: If ALL tasks pass, signal completion

## Code Conventions

[FILL IN: Project-specific conventions]

### Naming
- Files: `[kebab-case / camelCase / snake_case]`
- Functions: `[camelCase / snake_case]`
- Classes/Types: `[PascalCase]`
- Constants: `[SCREAMING_SNAKE_CASE]`

### Patterns
- [List any design patterns used: MVC, Repository, etc.]
- [Error handling approach]
- [Logging conventions]

### Constraints
- [Max file length, complexity rules]
- [Required documentation]
- [Security requirements]

## Verification Strategy

Check all that apply to this project:

- [ ] **Unit tests** - Required for: business logic, utilities, pure functions
- [ ] **Integration tests** - Required for: API endpoints, database operations
- [ ] **E2E tests** - Required for: critical user flows
- [ ] **Visual verification** - Required for: UI components (use Playwright screenshots)
- [ ] **Type checking** - Required for: TypeScript/typed projects
- [ ] **Linting** - Required for: all code changes

## External Dependencies

### APIs & Services
- [List external APIs with links to docs]
- [Authentication requirements]

### Environment Variables
```bash
# Required
[VAR_NAME]=           # Description

# Optional
[OPTIONAL_VAR]=       # Description (default: value)
```

## Out of Scope for Agents

Do NOT modify without explicit human approval:
- [ ] Authentication/authorization logic
- [ ] Payment processing
- [ ] Database migrations in production
- [ ] CI/CD configuration
- [ ] Security-sensitive files (`.env`, credentials, keys)

---

## Quick Reference

| Task | Command | Notes |
|------|---------|-------|
| Start dev | `[command]` | Runs on port [XXXX] |
| Run tests | `[command]` | Coverage in `coverage/` |
| Build | `[command]` | Output in `dist/` |
| Deploy | `[command]` | Requires [prerequisites] |
