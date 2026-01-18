# Task Dashboard Web App

> Example PRD for a web application. Use as reference when writing your own.

## Problem Statement

**What problem does this solve?**
Developers managing multiple projects lose track of tasks scattered across different tools. They need a simple, unified view of what needs to be done today.

**Who has this problem?**
Individual developers and small teams who want a lightweight task management solution without the complexity of enterprise tools.

**What happens if we don't solve it?**
Tasks fall through the cracks, priorities get confused, and developers waste time context-switching between tools.

## Target Users

**Primary users:** Individual developers and small teams (2-5 people)

**User context:**
- Desktop browser, primarily during work hours
- Daily use - checking tasks multiple times per day
- Technical level: Intermediate to expert (developers)

## Requirements

### Must Have (P0)

- [ ] User can create, edit, and delete tasks
- [ ] Tasks have title, description, status (todo/in-progress/done), and priority
- [ ] Dashboard shows all tasks grouped by status in a Kanban-style layout
- [ ] Data persists in browser localStorage (no backend for MVP)
- [ ] Responsive design works on desktop and tablet

### Should Have (P1)

- [ ] Drag-and-drop to move tasks between columns
- [ ] Filter tasks by priority
- [ ] Keyboard shortcuts for common actions (N=new, E=edit, D=delete)

### Nice to Have (P2)

- [ ] Dark mode toggle
- [ ] Export tasks to JSON
- [ ] Due dates with visual indicators for overdue tasks

## User Stories

1. As a developer, I want to quickly add a task so that I don't forget it while in flow.
2. As a developer, I want to see my tasks organized by status so that I know what to work on next.
3. As a developer, I want to mark tasks complete so that I can track my progress.
4. As a developer, I want my tasks to persist so that I don't lose them when I close the browser.

## Acceptance Criteria

- [ ] Creating a task with title "Test task" adds it to the "Todo" column
- [ ] Moving a task to "Done" updates its status and moves it visually
- [ ] Refreshing the page preserves all tasks and their states
- [ ] Page loads in under 2 seconds on desktop
- [ ] All interactive elements are keyboard accessible

## Technical Constraints

### Stack Preferences
- **Frontend:** React with TypeScript
- **Backend:** None (localStorage for MVP)
- **Database:** localStorage
- **Hosting:** Static hosting (Vercel/Netlify)

### Dependencies
- **External APIs:** None
- **Third-party services:** None

### Performance Requirements
- Initial load: < 2 seconds
- Interaction response: < 100ms
- Concurrent users: N/A (local-only)

### Security Requirements
- [ ] No authentication needed for MVP
- [ ] Data stored locally only - no PII transmitted

## Design Notes

### UI/UX
Three-column Kanban board layout:
- **Todo** (left) - New and pending tasks
- **In Progress** (center) - Currently active tasks
- **Done** (right) - Completed tasks

Header with app title and "New Task" button.

### Key Screens/Views
1. **Dashboard** - Main Kanban board view
2. **Task Modal** - Create/edit task form (modal overlay)

### Interactions
- Click "+" or press "N" to open new task modal
- Click task card to edit
- Drag cards between columns to change status
- Click checkbox or press "D" on selected task to mark done

## Out of Scope

- User authentication / multi-user support
- Backend API / cloud sync
- Mobile native app
- Team collaboration features
- Time tracking
- Recurring tasks

## Open Questions

1. Should completed tasks auto-archive after 7 days?
2. Maximum number of tasks to support before pagination?

## Success Metrics

- [ ] User can create and complete 10 tasks without bugs
- [ ] All P0 requirements pass acceptance criteria
- [ ] Lighthouse performance score > 90

---

## For Agents

### Suggested Task Breakdown

1. **Setup** - Create Next.js app with TypeScript and Tailwind
2. **Data Model** - Define Task type, localStorage helpers
3. **Core Logic** - CRUD operations for tasks, state management
4. **UI Components** - TaskCard, Column, TaskModal, Header
5. **Layout** - Kanban board grid, responsive design
6. **Interactions** - Drag-drop, keyboard shortcuts
7. **Testing** - Component tests, localStorage persistence test

### Verification Methods

- [x] **Screenshots** for UI components and layout
- [x] **Unit tests** for CRUD operations
- [ ] **E2E tests** for user flows (optional for MVP)
