# User Notes API

> Example PRD for a backend API. Use as reference when writing your own.

## Problem Statement

**What problem does this solve?**
Mobile and web clients need a centralized API to store and retrieve user notes. Currently, each client implements its own storage, leading to data silos and sync issues.

**Who has this problem?**
Frontend developers building note-taking features who need a reliable backend.

**What happens if we don't solve it?**
Duplicate implementation effort, inconsistent data, and poor user experience when switching between devices.

## Target Users

**Primary users:** Frontend applications (web and mobile clients)

**User context:**
- API consumers are applications, not end users
- High frequency - notes are synced on every change
- Technical level: API is consumed by developers

## Requirements

### Must Have (P0)

- [ ] RESTful API with JSON request/response
- [ ] CRUD endpoints for notes (Create, Read, Update, Delete)
- [ ] Notes have: id, title, content, createdAt, updatedAt
- [ ] List endpoint with pagination (limit/offset)
- [ ] Input validation with clear error messages
- [ ] Health check endpoint (/health)

### Should Have (P1)

- [ ] Search notes by title or content
- [ ] Filter by date range (createdAfter, createdBefore)
- [ ] Rate limiting (100 requests/minute per IP)

### Nice to Have (P2)

- [ ] Soft delete with restore capability
- [ ] Bulk operations (create/update multiple notes)
- [ ] Webhook notifications on note changes

## User Stories

1. As a client app, I want to create a note so that users can save their content.
2. As a client app, I want to list all notes so that users can see their history.
3. As a client app, I want to update a note so that users can edit content.
4. As a client app, I want to delete a note so that users can remove unwanted content.
5. As a client app, I want to search notes so that users can find specific content quickly.

## Acceptance Criteria

- [ ] POST /notes creates a note and returns 201 with the created note
- [ ] GET /notes returns paginated list with default limit of 20
- [ ] GET /notes/:id returns single note or 404 if not found
- [ ] PUT /notes/:id updates note and returns 200, or 404 if not found
- [ ] DELETE /notes/:id returns 204 on success, 404 if not found
- [ ] Invalid input returns 400 with descriptive error message
- [ ] API responds within 200ms for single-note operations

## Technical Constraints

### Stack Preferences
- **Runtime:** Node.js with TypeScript
- **Framework:** Express.js or Fastify
- **Database:** SQLite for development, PostgreSQL-compatible for production
- **Validation:** Zod or Joi

### Dependencies
- **External APIs:** None
- **Third-party services:** None for MVP

### Performance Requirements
- Response time: < 200ms (p95) for single operations
- Response time: < 500ms (p95) for list/search operations
- Concurrent requests: 100+ simultaneous

### Security Requirements
- [ ] No authentication for MVP (add in future iteration)
- [ ] Input sanitization to prevent injection
- [ ] CORS configured for allowed origins
- [ ] Helmet.js for security headers

## Design Notes

### API Endpoints

```
GET    /health              - Health check
GET    /notes               - List notes (paginated)
POST   /notes               - Create note
GET    /notes/:id           - Get single note
PUT    /notes/:id           - Update note
DELETE /notes/:id           - Delete note
GET    /notes/search?q=     - Search notes (P1)
```

### Request/Response Examples

**Create Note**
```json
POST /notes
{
  "title": "Meeting Notes",
  "content": "Discussed Q1 roadmap..."
}

Response 201:
{
  "id": "abc123",
  "title": "Meeting Notes",
  "content": "Discussed Q1 roadmap...",
  "createdAt": "2024-01-15T10:30:00Z",
  "updatedAt": "2024-01-15T10:30:00Z"
}
```

**List Notes**
```json
GET /notes?limit=10&offset=0

Response 200:
{
  "data": [...],
  "pagination": {
    "total": 45,
    "limit": 10,
    "offset": 0,
    "hasMore": true
  }
}
```

### Error Format
```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Title is required",
    "details": { "field": "title" }
  }
}
```

## Out of Scope

- User authentication (future iteration)
- File attachments
- Note sharing/collaboration
- Real-time sync (WebSockets)
- Multi-tenancy

## Open Questions

1. Should we use UUIDs or sequential IDs for note IDs?
2. Maximum content length for a note?
3. Should the search be full-text or simple LIKE query?

## Success Metrics

- [ ] All CRUD operations work correctly with valid input
- [ ] Invalid input returns appropriate 4xx errors
- [ ] API responds within performance requirements
- [ ] 100% test coverage on route handlers

---

## For Agents

### Suggested Task Breakdown

1. **Setup** - Initialize Node.js project with TypeScript, Express/Fastify
2. **Database** - Set up SQLite, create notes table, write migrations
3. **Models** - Define Note type, validation schemas (Zod)
4. **Routes** - Implement CRUD endpoints
5. **Error Handling** - Centralized error handler, custom error classes
6. **Testing** - Integration tests for all endpoints
7. **Documentation** - OpenAPI/Swagger spec, README

### Verification Methods

- [x] **Integration tests** for all endpoints
- [x] **Unit tests** for validation and business logic
- [ ] **Manual testing** with curl/Postman
- [ ] **Load testing** for performance (optional)
