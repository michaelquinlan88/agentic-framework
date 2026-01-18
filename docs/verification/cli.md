# CLI Tool Verification

> Testing command-line tools with output comparison and exit codes.

## Overview

CLI tools are verified by checking:
1. Exit codes (0 for success, non-zero for errors)
2. Standard output (stdout) matches expected
3. Standard error (stderr) for error messages
4. File system side effects (files created/modified)

## Setup

### Node.js CLI

```bash
npm install -D vitest
```

### Go CLI

```bash
go get github.com/stretchr/testify
```

## Verification Methods

### Method 1: Snapshot Testing (Recommended)

Compare output against saved snapshots:

```typescript
// tests/cli.test.ts
import { describe, it, expect } from 'vitest';
import { execSync } from 'child_process';

describe('gitclean CLI', () => {
  it('shows help text', () => {
    const output = execSync('node dist/cli.js --help').toString();
    expect(output).toMatchSnapshot();
  });

  it('lists merged branches', () => {
    const output = execSync('node dist/cli.js --dry-run').toString();
    expect(output).toContain('Would delete:');
  });
});
```

Update snapshots:
```bash
npx vitest run --update
```

### Method 2: Exit Code Verification

```typescript
import { spawnSync } from 'child_process';

it('exits with 0 on success', () => {
  const result = spawnSync('node', ['dist/cli.js', '--dry-run']);
  expect(result.status).toBe(0);
});

it('exits with 1 when not in git repo', () => {
  const result = spawnSync('node', ['dist/cli.js'], {
    cwd: '/tmp' // Not a git repo
  });
  expect(result.status).toBe(1);
  expect(result.stderr.toString()).toContain('Not a git repository');
});
```

### Method 3: Output Matching

```typescript
it('formats output correctly', () => {
  const output = execSync('node dist/cli.js --list').toString();

  // Check structure
  expect(output).toMatch(/Found \d+ merged branches:/);

  // Check each line format
  const lines = output.split('\n').filter(l => l.startsWith('  '));
  lines.forEach(line => {
    expect(line).toMatch(/  \w+\/[\w-]+ \(merged .+ ago\)/);
  });
});
```

### Method 4: File System Effects

```typescript
import { existsSync, readFileSync } from 'fs';
import { mkdtempSync, rmSync } from 'fs';
import { tmpdir } from 'os';
import { join } from 'path';

describe('file operations', () => {
  let tempDir: string;

  beforeEach(() => {
    tempDir = mkdtempSync(join(tmpdir(), 'cli-test-'));
  });

  afterEach(() => {
    rmSync(tempDir, { recursive: true });
  });

  it('creates config file', () => {
    execSync(`node dist/cli.js init`, { cwd: tempDir });

    expect(existsSync(join(tempDir, '.config.json'))).toBe(true);

    const config = JSON.parse(
      readFileSync(join(tempDir, '.config.json'), 'utf-8')
    );
    expect(config).toHaveProperty('version');
  });
});
```

## Manual Verification

When automated tests aren't feasible:

```bash
# Test basic usage
./dist/cli --help
echo "Exit code: $?"

# Test with flags
./dist/cli --dry-run --verbose
echo "Exit code: $?"

# Test error case
./dist/cli --invalid-flag
echo "Exit code: $?"  # Should be non-zero

# Test in different directory
cd /tmp && /path/to/cli
echo "Exit code: $?"  # Should fail gracefully
```

## Verification Checklist

When verifying CLI tools:

- [ ] `--help` shows usage information
- [ ] `--version` shows version number
- [ ] Valid input produces expected output
- [ ] Invalid input shows helpful error message
- [ ] Exit code is 0 for success
- [ ] Exit code is non-zero for errors
- [ ] No stack traces in production errors
- [ ] Colors display correctly (if using colors)
- [ ] Quiet mode (`--quiet`) suppresses output

## Logging Verification

In `activity.md`:

```markdown
**Verification**:
- `gitclean --help`: Shows usage, exits 0
- `gitclean --dry-run`: Lists 3 branches, exits 0
- `gitclean --invalid`: Shows error "Unknown option", exits 1
- Output format: Matches expected with colors
- Protected branches: main/master never listed for deletion
```

## Testing Interactive CLIs

For CLIs with prompts:

```typescript
import { spawn } from 'child_process';

it('handles interactive input', async () => {
  const cli = spawn('node', ['dist/cli.js']);

  // Wait for prompt
  await new Promise(resolve => {
    cli.stdout.on('data', (data) => {
      if (data.toString().includes('Delete branch?')) {
        cli.stdin.write('y\n');
        resolve(null);
      }
    });
  });

  // Check result
  const code = await new Promise(resolve => {
    cli.on('close', resolve);
  });

  expect(code).toBe(0);
});
```

Or skip prompts in tests:
```bash
echo "y" | ./cli delete-branch
# or
./cli delete-branch --yes
```

## Common Issues

### Colors in Output

Colors can break snapshot tests. Strip them:

```typescript
const stripAnsi = (str: string) =>
  str.replace(/\x1b\[[0-9;]*m/g, '');

const output = stripAnsi(execSync('node cli.js').toString());
```

Or disable colors in test:
```bash
NO_COLOR=1 node cli.js
```

### Timing Issues

For async operations, use timeouts:

```typescript
it('completes within timeout', async () => {
  const start = Date.now();
  execSync('node cli.js process-files', { timeout: 5000 });
  const duration = Date.now() - start;
  expect(duration).toBeLessThan(5000);
});
```

### Path Issues

Use absolute paths in tests:

```typescript
const cliPath = join(__dirname, '..', 'dist', 'cli.js');
execSync(`node ${cliPath}`);
```
