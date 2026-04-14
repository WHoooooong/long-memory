#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  init_long_memory.sh [target_dir] [--force]

Examples:
  init_long_memory.sh
  init_long_memory.sh ./.long-memory
  LONG_MEMORY_HOME=~/long-memory init_long_memory.sh
  init_long_memory.sh ./.long-memory --force
EOF
}

target_dir=""
force="false"

for arg in "$@"; do
  case "$arg" in
    --help|-h)
      usage
      exit 0
      ;;
    --force)
      force="true"
      ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "Only one target directory may be provided." >&2
        usage >&2
        exit 1
      fi
      target_dir="$arg"
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  target_dir="${LONG_MEMORY_HOME:-.long-memory}"
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bootstrap_dir="${script_dir%/scripts}/assets/bootstrap/.long-memory"

if [[ ! -d "$bootstrap_dir" ]]; then
  echo "Bootstrap directory not found: $bootstrap_dir" >&2
  exit 1
fi

mkdir -p "$target_dir" "$target_dir/sessions"

copy_file() {
  local src="$1"
  local dest="$2"

  if [[ -f "$dest" && "$force" != "true" ]]; then
    echo "skip  $dest"
    return
  fi

  cp "$src" "$dest"
  echo "write $dest"
}

copy_file "$bootstrap_dir/AGENTS.md" "$target_dir/AGENTS.md"
copy_file "$bootstrap_dir/profile.md" "$target_dir/profile.md"
copy_file "$bootstrap_dir/current.md" "$target_dir/current.md"
copy_file "$bootstrap_dir/next.md" "$target_dir/next.md"
copy_file "$bootstrap_dir/sessions/_template.md" "$target_dir/sessions/_template.md"

echo "Long Memory initialized at $target_dir"
