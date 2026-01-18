# Agentic Development Framework

A universal framework for autonomous AI-driven software development. Write PRDs, let agents build.

## What is This?

This framework enables a **"PRD → Autonomous Build"** workflow:

1. You write detailed product requirements (PRD)
2. An AI agent converts the PRD into a task plan
3. The agent builds the application autonomously
4. You review the working code

Works with **Claude Code**, **Google Antigravity**, **Cursor**, and other agentic development tools.

## Quick Start

### Option A: Use a Starter Kit

```bash
# Clone the framework
git clone https://github.com/yourusername/agentic-framework
cd agentic-framework

# Copy a starter to your project location
cp -r starters/nextjs ~/projects/my-app
cd ~/projects/my-app

# Install dependencies
npm install

# Write your PRD
cp docs/prd/TEMPLATE.md docs/prd/my-feature.md
# Edit docs/prd/my-feature.md with your requirements

# Generate a plan (ask your AI agent)
# "Convert docs/prd/my-feature.md into docs/plans/plan.md with JSON tasks"

# Run the autonomous loop
./scripts/ralph.sh 20
```

### Option B: Add to Existing Project

```bash
# Copy core files to your project
cp agentic-framework/AGENTS.md ./
cp agentic-framework/CLAUDE.md ./
cp -r agentic-framework/docs/prd ./docs/
cp -r agentic-framework/docs/plans ./docs/
cp -r agentic-framework/scripts ./

# Fill in AGENTS.md with your project's architecture
# Then follow the same PRD → plan → build workflow
```

## Framework Structure

```
agentic-framework/
├── AGENTS.md              # Universal agent instructions (template)
├── CLAUDE.md              # Claude Code specific config (template)
├── docs/
│   ├── prd/               # PRD templates and examples
│   ├── plans/             # Task tracking and agent prompts
│   └── verification/      # Verification strategy guides
├── scripts/
│   └── ralph.sh           # Autonomous loop runner
└── starters/
    ├── nextjs/            # Next.js starter kit
    └── node-api/          # Node.js API starter kit
```

## Starter Kits

| Kit | Stack | Use Case |
|-----|-------|----------|
| `nextjs` | Next.js 14, TypeScript, Tailwind | Web apps with UI |
| `node-api` | Node.js, Express, TypeScript | REST APIs |

More coming: Python, Go, CLI tools.

## How It Works

### 1. Write a PRD

Use the template in `docs/prd/TEMPLATE.md`:

```markdown
# My Feature

## Problem Statement
What problem does this solve?

## Requirements
### Must Have (P0)
- [ ] Requirement 1
- [ ] Requirement 2

## Acceptance Criteria
- [ ] Specific, testable criterion
```

### 2. Generate a Plan

Ask your AI agent to convert the PRD into tasks:

```
Convert docs/prd/my-feature.md into docs/plans/plan.md with JSON tasks
```

### 3. Run Autonomously

**With Claude Code:**
```bash
./scripts/ralph.sh 20  # max 20 iterations
```

**With Antigravity:**
Use the Manager view with the same PROMPT.md content.

### 4. Review Results

- Check `docs/plans/activity.md` for iteration history
- Review screenshots/test output in verification
- Review the generated code

## Configuration Files

| File | Purpose |
|------|---------|
| `AGENTS.md` | Universal agent instructions (fill in your project details) |
| `CLAUDE.md` | Claude Code specific settings |
| `docs/plans/plan.md` | Task list with JSON task definitions |
| `docs/plans/activity.md` | Iteration history |
| `docs/plans/PROMPT.md` | Agent prompt for each iteration |

## Documentation

- [Usage Guide](docs/USAGE.md) - Detailed usage instructions
- [PRD Template](docs/prd/TEMPLATE.md) - How to write effective PRDs
- [Verification Strategies](docs/verification/README.md) - How agents verify their work

## Verification

Agents verify their work using:
- **Screenshots** (Playwright) for UI
- **Tests** for APIs and logic
- **Output checks** for CLI tools

See `docs/verification/` for setup guides.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Submit a pull request

## License

MIT
