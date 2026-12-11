#!/usr/bin/env bash
# PreToolUse(Write|Edit|MultiEdit): stop writing real-looking secrets into files.
# Matches well-known key formats only, to keep false positives rare.
# Placeholders such as "sk-xxxx", "YOUR_API_KEY", or "${GITHUB_PAT}" are not matched.
. "$(dirname "$0")/lib.sh"
opt_on GUARD_SECRETS || exit 0
input=$(cat)

# Files meant to hold secrets locally are allowed (they should be git-ignored).
file=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)
case "$file" in
  */.env|*/.env.local|*/.env.*.local|.env|.env.local) exit 0 ;;
esac

patterns=(
  'AKIA[0-9A-Z]{16}'                                   # AWS access key id
  'gh[pousr]_[A-Za-z0-9]{36,}'                         # GitHub token
  'github_pat_[A-Za-z0-9_]{60,}'                       # GitHub fine-grained token
  'sk-ant-[A-Za-z0-9_-]{30,}'                          # Anthropic API key
  'sk-(proj-)?[A-Za-z0-9_-]{40,}'                      # OpenAI-style key
  'AIza[0-9A-Za-z_-]{35}'                              # Google API key
  'xox[baprs]-[0-9A-Za-z-]{20,}'                       # Slack token
  '-----BEGIN ([A-Z]+ )?PRIVATE KEY-----'              # private key
  '"private_key"[[:space:]]*:[[:space:]]*"-----BEGIN'  # service-account JSON
)
for p in "${patterns[@]}"; do
  if printf '%s' "$input" | grep -Eq -- "$p"; then
    block "秘密情報（APIキー・トークン・秘密鍵）らしき文字列をファイルに書こうとしたので止めました。値は .env などに置き、コードからは環境変数で読んでください。値そのものは返答にも書かないでください" \
          "Blocked writing what looks like a secret (API key, token, or private key). Keep the value in .env and read it from an environment variable; do not echo the value back"
  fi
done
exit 0
