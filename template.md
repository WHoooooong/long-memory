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
- Read `profile.md`, `current.md`, `next.md`, and the latest 1 to 3 session notes first.
- Treat older session notes as evidence, not the main read path.
- During work, separate durable signals from temporary details.
- Label candidate signals as explicit, repeated, or inferred.
- Before stopping, update today's session note, then refresh `current.md` and `next.md`, then promote durable items into `profile.md`.
- Keep weak or stale items in a review queue instead of forcing them into durable memory.
- If a conflict appears, follow the latest explicit instruction and downgrade older conflicting evidence.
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

### Conflict Resolution
- latest explicit instruction > standing rules > confirmed preferences > current state > inferred patterns > older sessions

## current.md

### Active Workstreams
- [Workstream]: goal / status / blocker / last update

### Open Threads
- [Thread]: owner / next action / priority

### Current Constraints
- [Constraint]

### Review Queue
- [Weak signal or stale item]: why it needs review

### Cleanup Notes
- [What should be folded, archived, or downgraded next]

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
- Conflicts noticed:
- Review later:
- Next step:
