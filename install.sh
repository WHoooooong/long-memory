#!/usr/bin/env bash

set -euo pipefail

REPO_OWNER="${LONG_MEMORY_REPO_OWNER:-WHoooooong}"
REPO_NAME="${LONG_MEMORY_REPO_NAME:-long-memory}"
REPO_REF="${LONG_MEMORY_REF:-main}"
RAW_BASE="${LONG_MEMORY_RAW_BASE:-https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_REF}}"

PROJECT_ROOT="${LONG_MEMORY_PROJECT_ROOT:-$(pwd)}"
MEMORY_HOME="${LONG_MEMORY_HOME:-${PROJECT_ROOT}/.long-memory}"
FORCE="${LONG_MEMORY_FORCE:-0}"
SKIP_AGENTS="${LONG_MEMORY_SKIP_AGENTS:-0}"

usage() {
  cat <<EOF
Install Long Memory into the current project.

Usage:
  install.sh [--force] [--skip-agents] [--memory-home PATH] [--project-root PATH]

Examples:
  curl -fsSL https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_REF}/install.sh | bash
  curl -fsSL https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_REF}/install.sh | LONG_MEMORY_FORCE=1 bash
  curl -fsSL https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${REPO_REF}/install.sh | LONG_MEMORY_HOME=./.ai/long-memory bash
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)
      FORCE="1"
      shift
      ;;
    --skip-agents)
      SKIP_AGENTS="1"
      shift
      ;;
    --memory-home)
      MEMORY_HOME="$2"
      shift 2
      ;;
    --project-root)
      PROJECT_ROOT="$2"
      shift 2
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

mkdir -p "${MEMORY_HOME}" "${MEMORY_HOME}/sessions"

fetch() {
  local path="$1"
  local dest="$2"

  if [[ -f "$dest" && "$FORCE" != "1" ]]; then
    echo "skip  $dest"
    return
  fi

  curl -fsSL "${RAW_BASE}/${path}" -o "$dest"
  echo "write $dest"
}

fetch "assets/bootstrap/.long-memory/AGENTS.md" "${MEMORY_HOME}/AGENTS.md"
fetch "assets/bootstrap/.long-memory/profile.md" "${MEMORY_HOME}/profile.md"
fetch "assets/bootstrap/.long-memory/current.md" "${MEMORY_HOME}/current.md"
fetch "assets/bootstrap/.long-memory/next.md" "${MEMORY_HOME}/next.md"
fetch "assets/bootstrap/.long-memory/sessions/_template.md" "${MEMORY_HOME}/sessions/_template.md"

if [[ "$SKIP_AGENTS" != "1" ]]; then
  agents_file="${PROJECT_ROOT}/AGENTS.md"
  begin_marker="<!-- BEGIN:long-memory-rules -->"
  end_marker="<!-- END:long-memory-rules -->"
  snippet_file="$(mktemp)"

  cat > "$snippet_file" <<'EOF'
<!-- BEGIN:long-memory-rules -->
# Long Memory

If `.long-memory/` exists in the repo root, treat it as the continuity layer for this workspace.

Before asking for background that may already be known, read:
- `.long-memory/AGENTS.md`
- `.long-memory/profile.md`
- `.long-memory/current.md`
- `.long-memory/next.md`
- the latest 1 to 3 notes under `.long-memory/sessions/`

Treat older session notes as evidence, not the main read path.

If the session creates durable value, sync `.long-memory/` before stopping:
- update today's session note
- refresh `current.md`
- refresh `next.md`
- promote only explicit or repeated patterns into `profile.md`
- keep weak or stale signals in the review queue instead of forcing them into profile
- if a conflict appears, keep the latest explicit user instruction as the active truth

Do not store secrets or raw sensitive data in Long Memory.
<!-- END:long-memory-rules -->
EOF

  if [[ -f "$agents_file" ]]; then
    tmp_file="$(mktemp)"
    awk -v begin="$begin_marker" -v end="$end_marker" '
      $0 == begin { skip=1; next }
      $0 == end { skip=0; next }
      !skip { print }
    ' "$agents_file" > "$tmp_file"

    if [[ -s "$tmp_file" ]]; then
      {
        cat "$tmp_file"
        printf "\n"
        cat "$snippet_file"
        printf "\n"
      } > "$agents_file"
    else
      cat "$snippet_file" > "$agents_file"
    fi
    rm -f "$tmp_file"
    echo "patch ${agents_file}"
  else
    cat "$snippet_file" > "$agents_file"
    echo "write ${agents_file}"
  fi

  rm -f "$snippet_file"
fi

echo "Long Memory installed into ${PROJECT_ROOT}"
echo "Memory home: ${MEMORY_HOME}"
