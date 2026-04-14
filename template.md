# Long Memory Layout

```text
.long-memory/
  AGENTS.md
  profile.md
  current.md
  next.md
  sessions/
    YYYY-MM-DD.md
```

## AGENTS.md

- Discover the Long Memory home before asking for context that may already exist.
- Read `profile.md`, `current.md`, `next.md`, and the latest session note first.
- During work, separate durable signals from temporary details.
- Label candidate signals as explicit, repeated, or inferred.
- Before stopping, update today's session note, then refresh `current.md` and `next.md`, then promote durable items into `profile.md`.
- Keep weak or stale items in a review queue instead of forcing them into durable memory.
- Do not store secrets or raw sensitive data.

## profile.md

- Role:
- Domain:
- Typical work:

### Confirmed Preferences
- [Preference] | source: explicit or repeated | confidence: high | last confirmed: YYYY-MM-DD

### Inferred Patterns
- [Pattern] | evidence: repeated behavior | confidence: medium | last seen: YYYY-MM-DD

### Recurring Workflows
- [Workflow] | evidence: repeated | last seen: YYYY-MM-DD

### Standing Rules
- [Rule] | source: explicit | last confirmed: YYYY-MM-DD

## current.md

### Active Workstreams
- [Workstream]: goal / status / blocker / last update

### Open Threads
- [Thread]: owner / next action / priority

### Current Constraints
- [Constraint]

### Review Queue
- [Weak signal or stale item]: why it needs review

## next.md

- Current objective:
- What the next agent should know:
- What not to repeat:
- Signals to verify:
- First useful next move:

## sessions/YYYY-MM-DD.md

- Session focus:
- Candidate durable signals:
- Promoted today:
- Kept temporary:
- Decisions:
- Open questions:
- Review later:
- Next step:
