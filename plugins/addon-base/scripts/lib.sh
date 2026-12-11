#!/usr/bin/env bash
# Shared helpers for addon-base hooks. Pure bash + grep/sed (works in Git Bash on Windows; no jq needed).

# Option values exported by Claude Code from plugin userConfig.
LANG_OPT="${CLAUDE_PLUGIN_OPTION_LANGUAGE:-ja}"

# msg "日本語" "English" → prints the one matching the configured language
msg() { if [ "$LANG_OPT" = "en" ]; then printf '%s' "$2"; else printf '%s' "$1"; fi; }

# opt_on NAME → true unless the option is explicitly "false"
opt_on() {
  local v
  v="$(printenv "CLAUDE_PLUGIN_OPTION_$1" 2>/dev/null)"
  [ "$v" != "false" ] && [ "$v" != "0" ]
}

# block "日本語" "English" → stderr reason + exit 2 (Claude Code blocks the tool call and shows the reason to Claude)
block() { echo "addon-base: $(msg "$1" "$2")" >&2; exit 2; }
