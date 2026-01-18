# Verification Strategies

> How agents verify their work during autonomous loops.

## Overview

Verification is critical for autonomous development. Agents must prove their work is correct before marking tasks complete.

## Choosing a Strategy

| Project Type | Primary Method | Secondary Method |
|--------------|----------------|------------------|
| Web apps with UI | Screenshots (Playwright) | Unit tests |
| REST APIs | Integration tests | Manual curl |
| CLI tools | Output verification | Unit tests |
| Libraries | Unit tests | Type checking |

## Strategy Guides

- **[Web Applications](web.md)** - Playwright screenshots and E2E tests
- **[APIs & Backends](api.md)** - Integration tests and HTTP verification
- **[CLI Tools](cli.md)** - Output comparison and exit codes

## General Principles

### 1. Verify Before Marking Complete

Never set `passes: true` without verification. The verification field in each task specifies how:

```json
{
  "verification": "Run 'npm test' - all tests pass",
  "passes": false
}
```

### 2. Multiple Verification Layers

Use multiple methods when appropriate:

1. **Type checking** - `tsc --noEmit` catches type errors
2. **Linting** - `eslint` catches code quality issues
3. **Unit tests** - Verify isolated functionality
4. **Integration tests** - Verify components work together
5. **Visual verification** - Screenshots prove UI is correct

### 3. Capture Evidence

Log verification results in `activity.md`:

```markdown
**Verification**:
- npm test: 15 tests passed, 0 failed
- Screenshot captured: login-page.png shows form renders correctly
- Lint: 0 errors, 2 warnings (existing)
```

### 4. Fail Fast

If verification fails:
1. Do NOT mark the task complete
2. Log the failure in activity.md
3. Attempt to fix in the same iteration if simple
4. Mark as "Blocked" if fix requires human input

## MCP Server Setup

For Playwright verification, configure the MCP server in `.mcp.json`:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@anthropic/mcp-playwright"]
    }
  }
}
```

## Fallback Strategies

If primary verification isn't available:

| Primary | Fallback |
|---------|----------|
| Screenshots | Describe UI state in detail |
| Integration tests | Manual curl commands |
| E2E tests | Step-by-step manual verification |
| Type checking | Visual code review |

Always note in activity.md when using fallback verification.
