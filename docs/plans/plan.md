# Implementation Plan

> Task tracking for autonomous agent loops. Update this file as tasks complete.

## PRD Reference

`docs/prd/[feature-name].md`

## Configuration

| Setting | Value |
|---------|-------|
| Verification | tests / screenshots / both |
| Max iterations | 20 |
| Completion phrase | BUILD_COMPLETE |

---

## Tasks

### Task 1: Project Setup
```json
{
  "id": "task-1",
  "category": "Setup",
  "description": "Initialize project with required dependencies",
  "steps": [
    "Create project structure",
    "Install dependencies",
    "Configure TypeScript/linting",
    "Verify dev server runs"
  ],
  "verification": "Run 'npm run dev' successfully",
  "passes": false
}
```

### Task 2: [Task Name]
```json
{
  "id": "task-2",
  "category": "Feature",
  "description": "[What this task accomplishes]",
  "steps": [
    "Step 1",
    "Step 2",
    "Step 3"
  ],
  "verification": "[How to verify - test command, screenshot, etc.]",
  "passes": false
}
```

### Task 3: [Task Name]
```json
{
  "id": "task-3",
  "category": "Feature",
  "description": "[What this task accomplishes]",
  "steps": [
    "Step 1",
    "Step 2"
  ],
  "verification": "[How to verify]",
  "passes": false
}
```

### Task 4: Testing
```json
{
  "id": "task-4",
  "category": "Test",
  "description": "Add tests for implemented features",
  "steps": [
    "Write unit tests for core logic",
    "Write integration tests if applicable",
    "Ensure all tests pass"
  ],
  "verification": "Run 'npm test' - all tests pass",
  "passes": false
}
```

### Task 5: Documentation
```json
{
  "id": "task-5",
  "category": "Docs",
  "description": "Update documentation",
  "steps": [
    "Update README with usage instructions",
    "Add inline comments where needed",
    "Update CHANGELOG if exists"
  ],
  "verification": "README accurately describes the feature",
  "passes": false
}
```

---

## Task Categories

| Category | Description |
|----------|-------------|
| Setup | Project initialization, dependencies, configuration |
| Feature | Core functionality implementation |
| Test | Writing and running tests |
| Docs | Documentation updates |
| Fix | Bug fixes, refactoring |

## Progress

| Task | Status | Iteration |
|------|--------|-----------|
| task-1 | pending | - |
| task-2 | pending | - |
| task-3 | pending | - |
| task-4 | pending | - |
| task-5 | pending | - |

---

*Update `passes: true` when a task is verified complete. Agent loops will look for the first task with `passes: false`.*
