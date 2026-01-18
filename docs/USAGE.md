# Usage Guide

Detailed instructions for using the Agentic Development Framework.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Writing PRDs](#writing-prds)
3. [Task Plans](#task-plans)
4. [Running the Ralph Loop](#running-the-ralph-loop)
5. [Using with Antigravity](#using-with-antigravity)
6. [Verification](#verification)
7. [Troubleshooting](#troubleshooting)

---

## Getting Started

### Prerequisites

- Node.js 18+ (for JavaScript/TypeScript projects)
- Git
- Claude Code CLI (`claude`) or Google Antigravity access

### Setup Options

#### Option 1: New Project with Starter Kit

```bash
# Clone or download the framework
git clone https://github.com/yourusername/agentic-framework

# Copy starter to your project location
cp -r agentic-framework/starters/nextjs ~/projects/my-app
cd ~/projects/my-app

# Install dependencies
npm install

# Verify setup
npm run dev  # Should start on localhost:3000
```

#### Option 2: Add to Existing Project

```bash
cd your-existing-project

# Copy core framework files
cp path/to/agentic-framework/AGENTS.md ./
cp path/to/agentic-framework/CLAUDE.md ./
mkdir -p docs
cp -r path/to/agentic-framework/docs/prd ./docs/
cp -r path/to/agentic-framework/docs/plans ./docs/
cp -r path/to/agentic-framework/scripts ./
chmod +x scripts/ralph.sh

# Edit AGENTS.md with your project's details
```

---

## Writing PRDs

### PRD Template

Copy the template:
```bash
cp docs/prd/TEMPLATE.md docs/prd/my-feature.md
```

### Key Sections

1. **Problem Statement** - What problem are you solving? Be specific.

2. **Requirements** - Prioritize with P0/P1/P2:
   - P0: Must have for launch
   - P1: Important, but can ship without
   - P2: Nice to have

3. **Acceptance Criteria** - Testable conditions for completion:
   ```markdown
   - [ ] User can create a task with title and description
   - [ ] Tasks persist after page refresh
   - [ ] Invalid input shows error message
   ```

4. **Technical Constraints** - Stack preferences, performance requirements.

5. **Out of Scope** - What you're NOT building (prevents scope creep).

### PRD Examples

See `docs/prd/` for examples:
- `example-web-app.md` - Task dashboard web app
- `example-api.md` - Notes REST API
- `example-cli.md` - Git branch cleaner CLI

---

## Task Plans

### Generating a Plan

Ask your AI agent to convert a PRD to a plan:

```
Read docs/prd/my-feature.md and generate docs/plans/plan.md with JSON tasks.
Break the PRD into 5-10 sequential tasks that can be completed independently.
```

### Task JSON Format

Each task in `plan.md` uses this structure:

```json
{
  "id": "task-1",
  "category": "Setup",
  "description": "Initialize project with dependencies",
  "steps": [
    "Create package.json",
    "Install dependencies",
    "Configure TypeScript"
  ],
  "verification": "Run 'npm run dev' successfully",
  "passes": false
}
```

### Task Categories

| Category | Description |
|----------|-------------|
| Setup | Project initialization, dependencies |
| Feature | Core functionality |
| Test | Writing tests |
| Docs | Documentation updates |
| Fix | Bug fixes, refactoring |

### Manual Plan Updates

You can manually edit `plan.md`:
- Add/remove tasks
- Reorder tasks
- Update verification methods
- Mark tasks as `passes: true` manually

---

## Running the Ralph Loop

### Basic Usage

```bash
./scripts/ralph.sh 20  # Run up to 20 iterations
```

### What Happens Each Iteration

1. Agent reads `docs/plans/activity.md` for context
2. Agent finds first task with `passes: false`
3. Agent completes the task steps
4. Agent verifies (tests/screenshots)
5. Agent updates `plan.md` (`passes: true`)
6. Agent logs to `activity.md`
7. Loop continues or exits if all done

### Completion Signal

When all tasks pass, the agent outputs:
```
<promise>BUILD_COMPLETE</promise>
```

This stops the loop.

### Monitoring Progress

While the loop runs:
- Watch terminal output for iteration logs
- Check `docs/plans/activity.md` for history
- Check `docs/plans/plan.md` for task status

### Stopping Early

Press `Ctrl+C` to stop the loop. Progress is saved in `activity.md`.

---

## Using with Antigravity

Google Antigravity uses the same files with a different interface.

### Setup

1. Open your project in Antigravity
2. Ensure `AGENTS.md` and plan files exist
3. Configure an agent with the PROMPT.md content

### Manager View

Instead of `ralph.sh`, use Antigravity's Manager view:

1. Create a new agent in Manager view
2. Paste content from `docs/plans/PROMPT.md` as the agent prompt
3. Add context files: `@AGENTS.md`, `@docs/plans/plan.md`, `@docs/plans/activity.md`
4. Set max iterations (20 recommended)
5. Run the agent

### Artifacts

Antigravity automatically captures artifacts:
- Task lists (from plan.md)
- Screenshots
- Browser recordings

These replace manual verification in some cases.

---

## Verification

### Choosing a Strategy

| Project Type | Primary | Secondary |
|--------------|---------|-----------|
| Web apps | Screenshots | Unit tests |
| APIs | Integration tests | Manual curl |
| CLI tools | Output checks | Unit tests |

### Screenshots (Web)

Using Playwright MCP server:

1. Configure `.mcp.json`:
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

2. Agent takes screenshots during verification:
   ```
   Take a screenshot of http://localhost:3000/dashboard
   ```

### Tests (API/Logic)

Run test commands during verification:
```bash
npm test
npm run test:coverage
```

Agent checks that all tests pass before marking task complete.

### Output Checks (CLI)

For CLI tools, verify:
- Exit codes (0 for success)
- Output matches expected format
- Error messages are helpful

---

## Troubleshooting

### Loop Gets Stuck

**Symptom:** Same task fails repeatedly

**Solutions:**
1. Check `activity.md` for error patterns
2. Manually investigate the blocker
3. Update the task with more specific steps
4. Add clarifying notes to AGENTS.md

### Agent Misinterprets PRD

**Symptom:** Built the wrong thing

**Solutions:**
1. Be more specific in the PRD
2. Add acceptance criteria with exact expected behavior
3. Include examples or screenshots in Design Notes
4. Break ambiguous requirements into smaller, clearer items

### Tests Fail

**Symptom:** Task doesn't pass verification

**Solutions:**
1. Check test output for specific failures
2. Verify the test is testing the right thing
3. Update the code to fix the actual bug
4. If test is wrong, update the test

### Max Iterations Reached

**Symptom:** `ralph.sh` exits without completing

**Solutions:**
1. Check `activity.md` for progress
2. Identify which task is blocking
3. Simplify the blocking task
4. Increase max iterations if making progress
5. Manually complete blocking step, then resume

### Context Issues

**Symptom:** Agent forgets previous work

**Solutions:**
1. Ensure `activity.md` is being updated
2. Use `@filename` references in prompts
3. Keep `AGENTS.md` up to date
4. Run with fresh context (new session)

---

## Best Practices

### PRD Writing
- Be specific, not vague
- Include acceptance criteria for every requirement
- List what's out of scope
- Provide examples when helpful

### Task Planning
- 5-10 tasks is ideal
- Each task should be completable in 1-3 iterations
- Include clear verification for each task
- Order tasks by dependencies

### Running Loops
- Start with lower max iterations (10-15)
- Monitor the first few iterations
- Check activity.md regularly
- Stop if stuck and investigate

### Verification
- Prefer automated tests over manual checks
- Take screenshots for UI changes
- Log verification results in activity.md
- Don't skip verification
