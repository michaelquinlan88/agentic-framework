# Claude Code Project Configuration

> Claude Code-specific settings. For universal agent instructions, see `AGENTS.md`.

## Quick Links

- **Universal Instructions**: See `AGENTS.md` for architecture, commands, and conventions
- **Current PRD**: `docs/prd/[current-feature].md`
- **Active Plan**: `docs/plans/plan.md`
- **Activity Log**: `docs/plans/activity.md`

## Claude Code Specifics

### Session Management
- Name sessions with `/session name:feature-name` for context
- Use `/compact` periodically to manage context size
- Reference files with `@filename` in prompts

### MCP Servers
This project uses:
- `playwright` - Visual verification and screenshots
- [Add other MCP servers as needed]

See `.mcp.json` for configuration.

### Hooks
Pre-configured hooks in `.claude/hooks/`:
- `enforce-ralph-limit.sh` - Limits Ralph loop iterations to prevent runaway agents

## Safety Rules

### DO NOT
- Run Ralph loops without `--max-iterations` flag
- Exceed 20 iterations on any autonomous loop
- Modify files in `Out of Scope` section of AGENTS.md
- Commit directly to main/master branch
- Store secrets in code or commit `.env` files

### ALWAYS
- Read AGENTS.md before starting work
- Check activity.md for context from previous sessions
- Run tests before marking tasks complete
- Update activity.md after each task

## Autonomous Mode (Ralph Wiggum)

When running in Ralph loop:

1. Read `@docs/plans/activity.md` for previous context
2. Read `@docs/plans/plan.md` for current tasks
3. Find first task with `passes: false`
4. Complete the task steps
5. Verify using the task's verification method
6. Update plan.md: set `passes: true`
7. Append to activity.md with iteration summary
8. If all tasks complete: `<promise>BUILD_COMPLETE</promise>`

### Iteration Log Format
```markdown
## Iteration N

**Task**: [task description]
**Status**: Complete | In Progress | Blocked
**Changes**:
- file.ts: description of change

**Verification**: [how verified - test output, screenshot, etc.]
**Next**: [what next iteration should focus on]
```

## Project-Specific Overrides

[Add any project-specific Claude Code settings here]

---

*This file configures Claude Code behavior. Edit `AGENTS.md` for universal agent instructions.*
