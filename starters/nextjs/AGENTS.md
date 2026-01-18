# Project Agent Configuration

> Next.js 14 with TypeScript and Tailwind CSS

## Project Overview

[FILL IN: Brief description of what this project does]

## Architecture

```
src/
├── app/              # Next.js App Router pages and layouts
│   ├── layout.tsx    # Root layout
│   ├── page.tsx      # Home page
│   └── globals.css   # Global styles
├── components/       # Reusable React components
└── lib/              # Utilities, helpers, types
tests/                # Playwright E2E tests
```

**Key files:**
- Entry point: `src/app/page.tsx`
- Layout: `src/app/layout.tsx`
- Styles: `src/app/globals.css` (Tailwind)

## Development Commands

```bash
# Setup
npm install

# Run development server (port 3000)
npm run dev

# Run unit tests
npm test

# Run E2E tests (requires dev server)
npm run test:e2e

# Build for production
npm run build

# Lint
npm run lint
```

## Agentic Workflow

1. Read PRD in `docs/prd/`
2. Generate `docs/plans/plan.md` with JSON tasks
3. Execute tasks sequentially
4. Verify with Playwright screenshots
5. Update `docs/plans/activity.md` after each task
6. Mark task as `passes: true` when verified

## Code Conventions

### Naming
- Files: `kebab-case.tsx` for components, `camelCase.ts` for utilities
- Components: `PascalCase`
- Functions/variables: `camelCase`
- Types/interfaces: `PascalCase`

### Components
- Use functional components with TypeScript
- Server Components by default, add `'use client'` when needed
- Props interface named `{ComponentName}Props`

```typescript
// src/components/Button.tsx
interface ButtonProps {
  label: string;
  onClick?: () => void;
}

export function Button({ label, onClick }: ButtonProps) {
  return (
    <button onClick={onClick} className="...">
      {label}
    </button>
  );
}
```

### Styling
- Use Tailwind CSS utility classes
- Extract repeated patterns to components, not CSS
- Responsive: mobile-first (`sm:`, `md:`, `lg:`)

### File Organization
- One component per file
- Co-locate related files (component + test + types)
- Keep components small and focused

## Verification Strategy

- [x] **Visual verification** - Playwright screenshots for UI changes
- [x] **Unit tests** - Vitest for component logic
- [x] **Type checking** - `tsc --noEmit`
- [x] **Linting** - `npm run lint`

## External Dependencies

### APIs & Services
[FILL IN: List external APIs if any]

### Environment Variables
```bash
# .env.local
NEXT_PUBLIC_API_URL=     # Public API endpoint (if needed)
```

## Out of Scope for Agents

Do NOT modify without explicit approval:
- [ ] Authentication configuration
- [ ] Payment/billing integration
- [ ] `next.config.js` (unless necessary for feature)
- [ ] CI/CD configuration

---

## Quick Reference

| Task | Command | Notes |
|------|---------|-------|
| Start dev | `npm run dev` | http://localhost:3000 |
| Run tests | `npm test` | Unit tests with Vitest |
| E2E tests | `npm run test:e2e` | Requires dev server |
| Build | `npm run build` | Output in `.next/` |
| Lint | `npm run lint` | ESLint + Next.js rules |
