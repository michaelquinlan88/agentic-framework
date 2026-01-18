# Project Agent Configuration

> Node.js REST API with TypeScript and Express

## Project Overview

[FILL IN: Brief description of what this API does]

## Architecture

```
src/
├── index.ts          # Entry point, starts server
├── app.ts            # Express app setup, middleware
├── routes/           # Route handlers
│   └── health.ts     # Health check endpoint
└── lib/              # Utilities, helpers
    └── errors.ts     # Error classes and handler
tests/                # Integration tests
```

**Key files:**
- Entry point: `src/index.ts`
- App setup: `src/app.ts`
- Routes: `src/routes/*.ts`

## Development Commands

```bash
# Setup
npm install

# Run development server (port 3000, auto-reload)
npm run dev

# Run tests
npm test

# Run tests with coverage
npm run test:coverage

# Build for production
npm run build

# Start production server
npm start

# Lint
npm run lint
```

## Agentic Workflow

1. Read PRD in `docs/prd/`
2. Generate `docs/plans/plan.md` with JSON tasks
3. Execute tasks sequentially
4. Verify with integration tests
5. Update `docs/plans/activity.md` after each task
6. Mark task as `passes: true` when verified

## Code Conventions

### Naming
- Files: `kebab-case.ts`
- Functions/variables: `camelCase`
- Types/interfaces: `PascalCase`
- Constants: `SCREAMING_SNAKE_CASE`

### API Design
- RESTful endpoints: `GET /resources`, `POST /resources`, `GET /resources/:id`
- JSON request/response bodies
- Consistent error format (see `src/lib/errors.ts`)

```typescript
// Success response
{ "data": { ... } }

// Error response
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Title is required",
    "details": { "field": "title" }
  }
}
```

### Validation
Use Zod for input validation:

```typescript
import { z } from 'zod';

const CreateNoteSchema = z.object({
  title: z.string().min(1, 'Title is required'),
  content: z.string().optional(),
});

// In route handler
const data = CreateNoteSchema.parse(req.body);
```

### Error Handling
Use custom error classes from `src/lib/errors.ts`:

```typescript
import { ValidationError, NotFoundError } from '../lib/errors.js';

// Throws 400 with VALIDATION_ERROR code
throw new ValidationError('Title is required', { field: 'title' });

// Throws 404 with NOT_FOUND code
throw new NotFoundError('Note');
```

## Verification Strategy

- [x] **Integration tests** - Test endpoints with supertest
- [x] **Unit tests** - Test business logic in isolation
- [x] **Type checking** - `tsc --noEmit`
- [x] **Linting** - `npm run lint`

## External Dependencies

### APIs & Services
[FILL IN: List external APIs if any]

### Environment Variables
```bash
# .env
PORT=3000             # Server port (default: 3000)
DATABASE_URL=         # Database connection string (if using DB)
```

## Out of Scope for Agents

Do NOT modify without explicit approval:
- [ ] Authentication/authorization middleware
- [ ] Database migrations
- [ ] CI/CD configuration
- [ ] Production deployment scripts

---

## Quick Reference

| Task | Command | Notes |
|------|---------|-------|
| Start dev | `npm run dev` | http://localhost:3000 |
| Run tests | `npm test` | Integration tests |
| Coverage | `npm run test:coverage` | Report in `coverage/` |
| Build | `npm run build` | Output in `dist/` |
| Lint | `npm run lint` | ESLint |

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | /health | Health check |
| [Add more endpoints as you build] |
