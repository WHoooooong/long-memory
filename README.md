# Long Memory

Use this when a product manager wants an OpenSpec-style memory system that survives across agents and conversations.

## Install

Install into the current project with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | bash
```

This will:
- create `./.long-memory/`
- add or update the Long Memory block in the root `AGENTS.md`
- install the default bootstrap files

Useful variants:

```bash
curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | LONG_MEMORY_FORCE=1 bash
curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | LONG_MEMORY_HOME=./.ai/long-memory bash
curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | LONG_MEMORY_SKIP_AGENTS=1 bash
```

## What it does

This skill helps with:
- keeping one small source of truth for stable preferences and active work
- writing dated session notes without turning memory into a transcript dump
- refreshing a short restart brief for the next agent
- auto-discovering a standard memory home in the workspace
- learning the user gradually through explicit signals and repeated patterns

It is meant to turn:
- scattered chats into a maintained memory system
- repeated prompt habits into reusable working context
- end-of-session notes into a reliable handoff for the next agent

## Why it matters

PM work with AI often spreads across analysis, PRDs, prototypes, reviews, and quick questions.
Without a memory layer, each new chat starts cold.

Long Memory uses a source-driven structure:
- current truth lives in a few stable files
- dated session changes live in a session history folder

This makes the workflow easier to resume and easier for new agents to follow.

## What it records

Long Memory should record:
- durable preferences that change how the agent should work with the user
- recurring workflows that show up across sessions
- active continuity such as workstreams, blockers, constraints, and open threads
- dated session deltas that explain what changed today

Long Memory should not record:
- secrets, tokens, or raw sensitive data
- one-off details that will not matter in future sessions
- large source material that already lives somewhere else
- raw chat transcripts

## How it learns

Long Memory should learn in stages:
1. capture a candidate signal in today's session note
2. label it as explicit, repeated, or inferred
3. promote it into `profile.md` only if it is explicit or repeated enough to matter
4. keep uncertain items in inferred patterns or a review queue
5. demote or remove stale items when they stop helping

Default trust rules:
- explicit user statement: high trust
- repeated behavior across sessions: medium to high trust
- one-time inference from behavior: low to medium trust

Default promotion rule:
- promote if the user states it directly
- promote if the same pattern appears in at least two meaningful sessions
- otherwise keep it in the session note or inferred section

Default cleanup rule:
- remove or downgrade items that are contradicted by newer explicit instructions
- archive stale workstreams and open threads that no longer matter
- keep `profile.md`, `current.md`, and `next.md` easy to scan in under two minutes

## How it stays fast

Long Memory should not work by replaying every dated note on every session.

Default retrieval order:
1. `AGENTS.md`
2. `profile.md`
3. `current.md`
4. `next.md`
5. the most recent 1 to 3 files in `sessions/`

Older session files are evidence, not the primary read path.
Read them only when:
- a conflict needs to be traced
- a repeated pattern needs more evidence
- a review or cleanup pass is being done

This keeps the daily read cost stable even as dates increase.

## Conflict rule

Conflicts will happen over time.
Long Memory should resolve them in this order:
1. latest explicit user instruction
2. standing rules in `profile.md`
3. confirmed preferences in `profile.md`
4. active continuity in `current.md`
5. inferred patterns
6. older session notes

Practical rule:
- session files are evidence, not the highest truth
- `profile.md`, `current.md`, and `next.md` are the current truth after consolidation
- if an old session conflicts with a newer explicit instruction, downgrade the old signal and keep it only as history

## Review and cleanup

As sessions grow, Long Memory should be reviewed periodically.

Default review goals:
- fold repeated session signals into `profile.md` or `current.md`
- archive or remove stale workstreams and open threads
- downgrade weak signals into the review queue
- keep only current truth in the main read path

If the memory starts feeling noisy, run review before adding more structure.

## When to use it

Use it when:
- a PM wants continuity across agents or conversations
- useful sessions should leave behind reusable context
- repeated work habits or preferences are becoming clear
- the next agent needs a short, reliable restart brief

Do not use it when:
- the task is a one-off with no need for continuity
- the user does not want preferences or habits recorded
- the source material contains secrets that should not be stored in shared memory

## What to provide

Give it:
- the current task or session notes
- the existing Long Memory home if there is one
- what felt important, repeated, or newly clarified
- what should stay temporary versus what should be remembered
- any path, privacy rule, or tracking rule already in use

If key context is missing, say so plainly.

## What you get

You should get:
- an initialized or updated `.long-memory/` home
- a refreshed restart brief for the next agent
- cleaner separation between durable truth and dated session history
- open threads and next steps that are easier to resume

## Automatic Design

Long Memory is built around one canonical folder:

```text
.long-memory/
  AGENTS.md
  profile.md
  current.md
  next.md
  sessions/
    YYYY-MM-DD.md
```

The default behavior is:
- discover the memory home automatically
- read a small fixed set of files at session start
- write a dated session note and refresh the current state at session end

Discovery order:
1. a path explicitly given by the user
2. `$LONG_MEMORY_HOME`
3. `./.long-memory/`
4. `./.ai/long-memory/`
5. create `./.long-memory/`

Startup read order:
1. `AGENTS.md`
2. `profile.md`
3. `current.md`
4. `next.md`
5. the most recent 1 to 3 files in `sessions/`

End-of-session sync:
1. write or update today's session note
2. promote explicit or repeated patterns into `profile.md`
3. refresh `current.md`
4. rewrite `next.md`

## Flow

### Runtime Flow

```mermaid
flowchart TD
    A[Start Session] --> B[Discover Long Memory Home]
    B --> C[Read AGENTS.md, profile.md, current.md, next.md, latest 1-3 sessions]
    C --> D[Do the actual task]
    D --> E[Capture candidate signals]
    E --> F[Sync before stopping]
    F --> G[Update today's session]
    G --> H[Refresh current.md]
    H --> I[Refresh next.md]
    I --> J[Promote explicit or repeated signals into profile.md]
    J --> K[Put weak or stale items into review queue]
```

### Learning Flow

```mermaid
flowchart LR
    A[New signal from session] --> B{Signal type}
    B -->|Explicit| C[Promote now if not temporary]
    B -->|Repeated| D[Promote after enough sessions]
    B -->|Inferred| E[Keep in inferred or review queue]
    C --> F[Update profile.md]
    D --> F
    E --> G[Keep in sessions or current.md review queue]
    F --> H[Future agents use it]
    G --> I[Wait for more evidence]
    I --> B
```

## Commands

The skill supports five default commands:
- `long-memory:init`
- `long-memory:sync`
- `long-memory:resume`
- `long-memory:review`
- `long-memory:cleanup`

Bootstrap helper:
- `bash SKILLs/github/long-memory/scripts/init_long_memory.sh`
- `LONG_MEMORY_HOME=~/long-memory bash SKILLs/github/long-memory/scripts/init_long_memory.sh`

Standalone installer:
- `curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | bash`

If the user simply says `use long-memory`, the agent should:
- auto-discover the memory home
- load the startup files
- use that context during the session
- sync before stopping if the session created durable value

## How to use it

First-time setup:
- "Initialize long-memory for this workspace."
- or run the install command from the GitHub repo

Daily use:
- "Use long-memory for this task."
- "Sync long-memory before we stop."
- "Review long-memory and clean up stale or weak signals."

Cross-agent handoff:
- "Resume from long-memory and give me a short restart brief."

## Storage

The skill itself does not keep hidden memory across chats.
Persistence comes from the `.long-memory/` folder or another fixed path chosen by the user.

Recommended defaults:
- project-level memory: `./.long-memory/`
- cross-project personal memory: a fixed absolute path or `$LONG_MEMORY_HOME`

Tracking choice:
- commit `.long-memory/` if the memory should be shared with collaborators
- keep it local or gitignored if it is personal working memory

## Upgrade

Re-run the installer with force:

```bash
curl -fsSL https://raw.githubusercontent.com/WHoooooong/long-memory/main/install.sh | LONG_MEMORY_FORCE=1 bash
```

## Notes

- Keep one canonical Long Memory home when possible.
- Do not let session files become raw chat transcripts.
- Keep `profile.md`, `current.md`, and `next.md` short enough to scan in under two minutes.
- Prefer evidence-backed memory over clever guesses.
