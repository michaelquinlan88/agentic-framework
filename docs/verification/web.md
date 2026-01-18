# Web Application Verification

> Using Playwright for visual verification of web apps.

## Overview

Web applications require visual verification to ensure UI renders correctly. Playwright captures screenshots that prove the agent's work is visible and functional.

## Setup

### 1. Install Playwright

```bash
npm install -D @playwright/test
npx playwright install
```

### 2. Configure MCP Server

Add to `.mcp.json` in project root:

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

### 3. Create Playwright Config

Create `playwright.config.ts`:

```typescript
import { defineConfig } from '@playwright/test';

export default defineConfig({
  testDir: './tests',
  timeout: 30000,
  use: {
    baseURL: 'http://localhost:3000',
    screenshot: 'on',
    trace: 'on-first-retry',
  },
  webServer: {
    command: 'npm run dev',
    port: 3000,
    reuseExistingServer: true,
  },
});
```

## Verification Methods

### Method 1: MCP Screenshot (Recommended for Agents)

During autonomous loops, use the Playwright MCP server:

```
Take a screenshot of http://localhost:3000/dashboard
```

The agent can describe what it sees and verify UI elements are present.

### Method 2: Playwright Tests

For repeatable verification, write Playwright tests:

```typescript
// tests/dashboard.spec.ts
import { test, expect } from '@playwright/test';

test('dashboard renders correctly', async ({ page }) => {
  await page.goto('/dashboard');

  // Verify key elements
  await expect(page.locator('h1')).toContainText('Dashboard');
  await expect(page.locator('.task-list')).toBeVisible();

  // Screenshot for visual record
  await page.screenshot({ path: 'screenshots/dashboard.png' });
});
```

Run with:
```bash
npx playwright test
```

### Method 3: Visual Comparison

Compare screenshots against baselines:

```typescript
test('homepage matches snapshot', async ({ page }) => {
  await page.goto('/');
  await expect(page).toHaveScreenshot('homepage.png');
});
```

Update baselines:
```bash
npx playwright test --update-snapshots
```

## Verification Checklist

When verifying web UI:

- [ ] Page loads without errors
- [ ] Key elements are visible (headers, buttons, forms)
- [ ] Layout matches design (responsive if applicable)
- [ ] Interactive elements respond (buttons clickable, forms submittable)
- [ ] No console errors in browser
- [ ] Accessibility basics (alt text, labels, focus states)

## Logging Verification

In `activity.md`, document what was verified:

```markdown
**Verification**:
- Screenshot: dashboard.png shows 3-column layout with tasks
- Elements visible: Header, "Add Task" button, 3 columns (Todo, In Progress, Done)
- Interaction: Clicked "Add Task", modal opened correctly
- Console: No errors
```

## Common Issues

### Dev server not running

```
Error: Page load failed
```

Solution: Ensure `npm run dev` is running before screenshots.

### Wrong port

```
Error: Connection refused on localhost:3000
```

Solution: Check `package.json` for correct dev server port, update Playwright config.

### Element not found

```
Error: Timeout waiting for selector ".task-card"
```

Solution:
1. Verify the element exists in the DOM
2. Check for typos in selector
3. Wait for dynamic content: `await page.waitForSelector('.task-card')`

## Screenshot Organization

Store screenshots in `screenshots/` directory:

```
screenshots/
├── iteration-1/
│   ├── homepage.png
│   └── dashboard.png
├── iteration-2/
│   └── task-modal.png
└── final/
    └── complete-ui.png
```

Add to `.gitignore` if screenshots are large:
```
screenshots/iteration-*/
!screenshots/final/
```
