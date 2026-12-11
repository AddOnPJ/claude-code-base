#!/usr/bin/env bash
# PostToolUse(Edit|Write): format the code file that was just edited.
# Does nothing when no formatter is installed. Never touches Markdown (human prose).
input=$(cat)
file=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
[ -z "$file" ] || [ ! -f "$file" ] && exit 0

case "$file" in
  *.py)
    if command -v ruff >/dev/null 2>&1; then ruff format -q "$file"; fi ;;
  *.js|*.ts|*.jsx|*.tsx|*.css|*.json)
    if [ -x "$CLAUDE_PROJECT_DIR/node_modules/.bin/prettier" ]; then
      "$CLAUDE_PROJECT_DIR/node_modules/.bin/prettier" --write --log-level warn "$file"
    fi ;;
esac
exit 0
