#!/usr/bin/env bash
# addon-base: install personal rules and the plugin for every project on this machine (macOS / Linux / WSL / Git Bash)
#
#   bash scripts/install-user.sh                 # plugin only
#   bash scripts/install-user.sh my-rules.md     # plugin + personal rules
#
# Safe to run again. ~/.claude/CLAUDE.md is backed up, and only the part between the
# "addon-base:user BEGIN/END" markers is replaced; every other line is kept.
set -euo pipefail
rules="${1:-}"

if [ -n "$rules" ]; then
  [ -f "$rules" ] || { echo "Rules file not found: $rules" >&2; exit 1; }
  mkdir -p "$HOME/.claude"
  target="$HOME/.claude/CLAUDE.md"
  [ -f "$target" ] && cp "$target" "$target.bak-$(date +%Y%m%d-%H%M%S)"
  python3 - "$target" "$rules" <<'PY'
import os, re, sys
t, r = sys.argv[1], sys.argv[2]
blk = open(r, encoding="utf-8").read()
if "addon-base:user BEGIN" not in blk:
    blk = "<!-- addon-base:user BEGIN -->\n" + blk.rstrip() + "\n<!-- addon-base:user END -->\n"
cur = open(t, encoding="utf-8").read() if os.path.exists(t) else ""
pat = re.compile(r"<!-- addon-base:user BEGIN.*?addon-base:user END -->\n?", re.S)
if pat.search(cur):
    new = pat.sub(lambda m: blk, cur)
elif cur.strip():
    new = cur.rstrip() + "\n\n" + blk
else:
    new = blk
open(t, "w", encoding="utf-8").write(new)
PY
  echo "Updated ~/.claude/CLAUDE.md"
fi

if command -v claude >/dev/null 2>&1; then
  claude plugin marketplace add AddOnPJ/claude-code-base || true
  claude plugin install addon-base@addonpj || true
  claude plugin marketplace update addonpj || true
  echo "Installed addon-base. Restart Claude Code to load it."
else
  echo "claude command not found. In Claude Code, run:"
  echo "  /plugin marketplace add AddOnPJ/claude-code-base"
  echo "  /plugin install addon-base@addonpj"
fi
