# Git Branch Cleaner CLI

> Example PRD for a command-line tool. Use as reference when writing your own.

## Problem Statement

**What problem does this solve?**
Developers accumulate stale local Git branches that clutter their repository. Manually identifying and deleting merged branches is tedious and error-prone.

**Who has this problem?**
Any developer working on projects with multiple feature branches who wants to keep their local repo clean.

**What happens if we don't solve it?**
Branch lists become unmanageable, tab completion is slow, and developers accidentally work on old branches.

## Target Users

**Primary users:** Developers with Git repositories

**User context:**
- Terminal/command line
- Weekly or monthly usage
- Technical level: Comfortable with Git and CLI tools

## Requirements

### Must Have (P0)

- [ ] List all local branches that have been merged into main/master
- [ ] Interactive mode: prompt user to confirm before deleting each branch
- [ ] Batch mode: delete all merged branches with single confirmation
- [ ] Protect main, master, and current branch from deletion
- [ ] Dry-run flag to preview without deleting

### Should Have (P1)

- [ ] Custom base branch flag (--base <branch>) for non-main workflows
- [ ] Quiet mode (--quiet) for scripting
- [ ] Filter by age (--older-than 30d)

### Nice to Have (P2)

- [ ] Delete remote tracking branches (--remote)
- [ ] Config file for default options
- [ ] Colorized output

## User Stories

1. As a developer, I want to see which branches are safe to delete so I can clean up without fear.
2. As a developer, I want to delete merged branches in one command so I save time.
3. As a developer, I want a dry-run option so I can preview changes before committing.
4. As a developer, I want my main branch protected so I don't accidentally delete it.

## Acceptance Criteria

- [ ] Running `gitclean` shows list of merged branches
- [ ] Running `gitclean --dry-run` shows what would be deleted, deletes nothing
- [ ] Running `gitclean --yes` deletes all merged branches without prompts
- [ ] Main, master, and current branch are never deleted
- [ ] Exit code 0 on success, non-zero on error
- [ ] Helpful error message when not in a git repository

## Technical Constraints

### Stack Preferences
- **Language:** Node.js with TypeScript OR Go
- **CLI Framework:** Commander.js / oclif (Node) or Cobra (Go)
- **Output:** Colorized terminal output (chalk/lipgloss)

### Dependencies
- **External APIs:** None (uses local git commands)
- **Third-party services:** None

### Performance Requirements
- Startup time: < 500ms
- Branch analysis: < 2 seconds for 100 branches
- Memory: < 50MB

### Security Requirements
- [ ] Never delete without user confirmation (unless --yes flag)
- [ ] Validate branch names to prevent command injection

## Design Notes

### CLI Interface

```bash
# Basic usage - interactive mode
gitclean

# Dry run - preview only
gitclean --dry-run

# Batch mode - skip prompts
gitclean --yes

# Custom base branch
gitclean --base develop

# Filter by age
gitclean --older-than 30d

# Quiet mode for scripts
gitclean --yes --quiet
```

### Output Examples

**Interactive mode:**
```
Found 5 merged branches:

  feature/login-page (merged 3 days ago)
  fix/typo (merged 1 week ago)
  feature/api-refactor (merged 2 weeks ago)
  hotfix/security (merged 1 month ago)
  experiment/new-ui (merged 2 months ago)

Delete feature/login-page? [y/N/all/quit]:
```

**Dry run:**
```
Dry run - no branches will be deleted

Would delete:
  - feature/login-page
  - fix/typo
  - feature/api-refactor

Protected (not deleted):
  - main (base branch)
  - feature/current (current branch)

Run without --dry-run to delete.
```

**Batch mode:**
```
Deleting 5 merged branches...
  ✓ feature/login-page
  ✓ fix/typo
  ✓ feature/api-refactor
  ✓ hotfix/security
  ✓ experiment/new-ui

Done! Deleted 5 branches.
```

### Error States
```
Error: Not a git repository. Run this command from within a git repo.

Error: Branch 'main' not found. Use --base to specify base branch.

Error: Cannot delete current branch 'feature/active'. Switch branches first.
```

## Out of Scope

- GUI interface
- GitHub/GitLab integration for remote branches
- Branch archiving (vs deletion)
- Undo functionality
- Configuration wizard

## Open Questions

1. Should we support branch patterns (--ignore "release/*")?
2. Default behavior: interactive or require explicit flag?

## Success Metrics

- [ ] Tool correctly identifies merged branches
- [ ] Protected branches are never deleted
- [ ] All flags work as documented
- [ ] Helpful error messages for edge cases

---

## For Agents

### Suggested Task Breakdown

1. **Setup** - Initialize Node.js/Go project, set up CLI framework
2. **Git Operations** - Functions to list branches, check merge status, delete branches
3. **Core Logic** - Identify merged branches, filter protected branches
4. **CLI Interface** - Parse args, implement flags
5. **Interactive Mode** - Prompt implementation, y/N/all/quit handling
6. **Output** - Colorized output, progress indicators
7. **Testing** - Unit tests for git operations, CLI tests

### Verification Methods

- [x] **Unit tests** for branch detection logic
- [x] **CLI tests** for flag parsing and output
- [ ] **Manual testing** in real git repositories
- [ ] **Output verification** - compare expected vs actual terminal output
