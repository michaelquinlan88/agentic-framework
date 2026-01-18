# [Feature/Product Name]

> Copy this template to create a new PRD. Replace all `[bracketed]` placeholders.

## Problem Statement

**What problem does this solve?**
[Describe the problem in 2-3 sentences. Be specific about the pain point.]

**Who has this problem?**
[Identify the user persona or group affected.]

**What happens if we don't solve it?**
[Describe the cost of inaction - time wasted, revenue lost, user frustration, etc.]

## Target Users

**Primary users:** [Who will use this most?]

**User context:**
- Where are they when using this? [Desktop, mobile, CLI, etc.]
- How often will they use it? [Daily, weekly, one-time]
- What's their technical level? [Beginner, intermediate, expert]

## Requirements

### Must Have (P0)
These are required for launch. The feature is incomplete without them.

- [ ] [Requirement 1 - be specific and testable]
- [ ] [Requirement 2]
- [ ] [Requirement 3]

### Should Have (P1)
Important but can ship without. Plan to add soon after launch.

- [ ] [Requirement 4]
- [ ] [Requirement 5]

### Nice to Have (P2)
Enhancements for future iterations. Don't block on these.

- [ ] [Requirement 6]
- [ ] [Requirement 7]

## User Stories

Write from the user's perspective. Format: As a [user type], I want [action] so that [benefit].

1. As a [user], I want to [action] so that [benefit].
2. As a [user], I want to [action] so that [benefit].
3. As a [user], I want to [action] so that [benefit].

## Acceptance Criteria

Specific, testable conditions that must be true for the feature to be complete.

- [ ] [When X happens, Y should occur]
- [ ] [User can do Z without errors]
- [ ] [System responds within N seconds]
- [ ] [Data persists after page refresh]

## Technical Constraints

### Stack Preferences
- **Frontend:** [React, Vue, vanilla JS, or "Agent's choice"]
- **Backend:** [Node.js, Python, Go, or "Agent's choice"]
- **Database:** [PostgreSQL, MongoDB, SQLite, or "None needed"]
- **Hosting:** [Vercel, AWS, self-hosted, or "Not yet decided"]

### Dependencies
- **External APIs:** [List any APIs this needs to integrate with]
- **Third-party services:** [Auth providers, payment processors, etc.]

### Performance Requirements
- Page load: [< X seconds]
- API response: [< X ms]
- Concurrent users: [X expected]

### Security Requirements
- [ ] [Authentication required? What type?]
- [ ] [Data encryption needs?]
- [ ] [Compliance requirements? GDPR, SOC2, etc.]

## Design Notes

### UI/UX
[Describe the interface. Can be:]
- Wireframe links
- Screenshots of inspiration
- Text description of layout
- "Agent's discretion based on requirements"

### Key Screens/Views
1. [Screen name] - [Purpose]
2. [Screen name] - [Purpose]

### Interactions
- [Describe key user interactions and expected behaviors]

## Out of Scope

Explicitly list what this PRD does NOT cover to prevent scope creep.

- [Feature X - will be addressed in future PRD]
- [Integration with Y - not needed for MVP]
- [Advanced use case Z - out of scope]

## Open Questions

List decisions that need human input before or during implementation.

1. [Question about design/UX?]
2. [Question about technical approach?]
3. [Question about edge cases?]

## Success Metrics

How will we know this feature is successful?

- [ ] [Metric 1: e.g., "Users can complete task in < 30 seconds"]
- [ ] [Metric 2: e.g., "Zero critical bugs in first week"]
- [ ] [Metric 3: e.g., "80% of test users report satisfaction"]

---

## For Agents

### Suggested Task Breakdown

Based on this PRD, consider breaking into these task categories:

1. **Setup** - Project scaffolding, dependencies, configuration
2. **Data Model** - Types, schemas, database setup
3. **Core Logic** - Business logic, services, utilities
4. **UI/API** - User interface or API endpoints
5. **Integration** - External services, APIs
6. **Testing** - Unit tests, integration tests, E2E
7. **Documentation** - README updates, inline comments

### Verification Methods

For this PRD, use:
- [ ] **Unit tests** for business logic
- [ ] **Integration tests** for API endpoints
- [ ] **Screenshots** for UI components
- [ ] **Manual testing** for user flows
