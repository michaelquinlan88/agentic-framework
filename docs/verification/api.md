# API & Backend Verification

> Testing APIs with integration tests and HTTP requests.

## Overview

Backend APIs are verified through automated tests and HTTP request validation. Unlike UI, verification is based on response data, status codes, and side effects.

## Setup

### 1. Install Test Framework

```bash
# Node.js with Vitest
npm install -D vitest supertest @types/supertest

# Or with Jest
npm install -D jest supertest @types/jest ts-jest
```

### 2. Configure Test Runner

Create `vitest.config.ts`:

```typescript
import { defineConfig } from 'vitest/config';

export default defineConfig({
  test: {
    globals: true,
    environment: 'node',
    include: ['tests/**/*.test.ts'],
    coverage: {
      reporter: ['text', 'html'],
    },
  },
});
```

Add to `package.json`:

```json
{
  "scripts": {
    "test": "vitest run",
    "test:watch": "vitest",
    "test:coverage": "vitest run --coverage"
  }
}
```

## Verification Methods

### Method 1: Integration Tests (Recommended)

Test actual HTTP endpoints:

```typescript
// tests/notes.test.ts
import { describe, it, expect, beforeAll, afterAll } from 'vitest';
import request from 'supertest';
import { app } from '../src/app';

describe('Notes API', () => {
  describe('POST /notes', () => {
    it('creates a note and returns 201', async () => {
      const response = await request(app)
        .post('/notes')
        .send({ title: 'Test', content: 'Content' });

      expect(response.status).toBe(201);
      expect(response.body).toHaveProperty('id');
      expect(response.body.title).toBe('Test');
    });

    it('returns 400 for missing title', async () => {
      const response = await request(app)
        .post('/notes')
        .send({ content: 'No title' });

      expect(response.status).toBe(400);
      expect(response.body.error.code).toBe('VALIDATION_ERROR');
    });
  });

  describe('GET /notes', () => {
    it('returns paginated list', async () => {
      const response = await request(app)
        .get('/notes')
        .query({ limit: 10 });

      expect(response.status).toBe(200);
      expect(response.body).toHaveProperty('data');
      expect(response.body).toHaveProperty('pagination');
      expect(Array.isArray(response.body.data)).toBe(true);
    });
  });

  describe('GET /notes/:id', () => {
    it('returns 404 for non-existent note', async () => {
      const response = await request(app)
        .get('/notes/non-existent-id');

      expect(response.status).toBe(404);
    });
  });
});
```

### Method 2: Manual curl Commands

For quick verification or when tests aren't set up:

```bash
# Health check
curl -s http://localhost:3000/health | jq .

# Create
curl -X POST http://localhost:3000/notes \
  -H "Content-Type: application/json" \
  -d '{"title":"Test","content":"Body"}' | jq .

# List
curl -s "http://localhost:3000/notes?limit=5" | jq .

# Get one
curl -s http://localhost:3000/notes/abc123 | jq .

# Update
curl -X PUT http://localhost:3000/notes/abc123 \
  -H "Content-Type: application/json" \
  -d '{"title":"Updated"}' | jq .

# Delete
curl -X DELETE http://localhost:3000/notes/abc123 -w "%{http_code}"
```

### Method 3: OpenAPI/Swagger Validation

If you have an OpenAPI spec, validate responses match:

```typescript
import { OpenAPIValidator } from 'express-openapi-validator';

// In tests
it('response matches OpenAPI spec', async () => {
  const response = await request(app).get('/notes');
  expect(validateAgainstSpec(response.body)).toBe(true);
});
```

## Verification Checklist

When verifying API endpoints:

- [ ] Correct HTTP status codes (200, 201, 400, 404, 500)
- [ ] Response body matches expected schema
- [ ] Validation rejects invalid input
- [ ] Database state changes correctly
- [ ] Error messages are helpful
- [ ] Response times within limits

## Logging Verification

In `activity.md`:

```markdown
**Verification**:
- npm test: 12 passed, 0 failed
- POST /notes: Returns 201, creates record in DB
- GET /notes: Returns paginated array, limit/offset work
- Validation: Missing title returns 400 with clear error
- Response time: All endpoints < 100ms
```

## Common Test Patterns

### Database Reset

```typescript
import { db } from '../src/db';

beforeEach(async () => {
  await db.query('DELETE FROM notes');
});
```

### Authentication (if needed)

```typescript
const authToken = 'test-token';

const response = await request(app)
  .get('/notes')
  .set('Authorization', `Bearer ${authToken}`);
```

### Error Scenarios

```typescript
describe('error handling', () => {
  it('handles database errors gracefully', async () => {
    // Mock database failure
    vi.spyOn(db, 'query').mockRejectedValue(new Error('DB down'));

    const response = await request(app).get('/notes');

    expect(response.status).toBe(500);
    expect(response.body.error.code).toBe('INTERNAL_ERROR');
  });
});
```

## Coverage Goals

Aim for:
- **80%+ line coverage** on route handlers
- **100% coverage** on validation logic
- **All error paths** tested

Run coverage:
```bash
npm run test:coverage
```

## Debugging Failed Tests

1. **Check server logs** - Is the endpoint being hit?
2. **Print response** - `console.log(response.body)`
3. **Check database** - Is data being created/modified?
4. **Verify setup** - Is the test database seeded correctly?
