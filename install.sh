#!/usr/bin/env bash
# Link every skill here into Claude Code (~/.claude/skills) and Codex / other agents (~/.agents/skills).
# Your own skills with the same name are left alone. Re-run any time; remove with ./install.sh --uninstall.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
for target in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$target"
  for skill in "$HERE"/skills/*/; do
    name="$(basename "$skill")"; dst="$target/$name"
    if [ "${1:-}" = "--uninstall" ]; then
      if [ -L "$dst" ] && [ "$(readlink "$dst")" = "${skill%/}" ]; then rm "$dst"; echo "  - $name"; fi
    elif [ -e "$dst" ] || [ -L "$dst" ]; then
      echo "  = $name already there, left as is"
    else
      ln -s "${skill%/}" "$dst"; echo "  + $name"
    fi
  done
done
[ "${1:-}" = "--uninstall" ] || echo "Done. Optional hooks and tools: see README.md."
