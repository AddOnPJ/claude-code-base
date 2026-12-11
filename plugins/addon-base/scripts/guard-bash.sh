#!/usr/bin/env bash
# PreToolUse(Bash): stop dangerous commands before they run.
# Reads the hook JSON from stdin and pattern-matches it as text (no jq).
. "$(dirname "$0")/lib.sh"
opt_on GUARD_BASH || exit 0
input=$(cat)
has() { printf '%s' "$input" | grep -Eq -- "$1"; }

has 'rm +-[a-zA-Z]*r[a-zA-Z]*f?[a-zA-Z]* +(/|~|\$HOME|\.|\*)( |"|$)' && \
  block "広い範囲の rm -r は止めました。消す対象を具体的に指定し、確認を取ってください" \
        "Blocked a broad rm -r. Name the exact targets and ask the user first"
has 'git +push +.*(--force|-f( |"|$))' && \
  block "force push は止めました" "Blocked a force push"
has 'git +reset +--hard' && \
  block "git reset --hard は未保存の変更が消えるので、確認を取ってください" \
        "git reset --hard discards uncommitted work; ask the user first"
has 'git +clean +-[a-zA-Z]*f' && \
  block "git clean -f は未追跡ファイルが消えるので、確認を取ってください" \
        "git clean -f deletes untracked files; ask the user first"
has '(curl|wget|iwr|Invoke-WebRequest)[^|]*\| *(ba|z)?sh' && \
  block "ダウンロードしたスクリプトの直接実行は止めました" \
        "Blocked piping a downloaded script into a shell"
has 'gh +repo +(edit|create) .*(--visibility[ =]+public|--public)' && \
  block "リポジトリを公開にする操作は止めました。本人が GitHub で行ってください" \
        "Blocked making a repository public; the user should do this themselves"
# .env contents: a command that prints a file, then a .env-type file in the same command.
# The command must be a whole word, so `git log --name-only -- .env` ("nl" in "only") passes.
# Arguments are read up to a pipe, ; or &, or the end of the JSON string (an unescaped ").
# Best effort only: a script (python -c ...) can still read the file.
q="'"
start='(^|[[:space:]"(;|&`/'$q'])'
reader='(cat|tac|nl|head|tail|less|more|bat|type|Get-Content|gc|Select-String|sls|findstr|grep|egrep|fgrep|rg|sed|awk|gawk|cut|sort|diff|strings|od|xxd|hexdump)'
args='([[:space:]]([^|;&"\\]|\\.)*)?'
edge='([[:space:]/<"'$q']|\\"|\\\\)'
envfile='[A-Za-z0-9_.-]*\.env(\.[A-Za-z0-9_-]+)*([[:space:]"|;&)>'$q']|\\|$)'
printf '%s' "$input" | sed -E 's/\.env\.(example|sample|template)//g' | \
  grep -Eq -- "$start$reader$args$edge$envfile" && \
  block ".env の中身を表示するのは止めました" "Blocked printing the contents of a .env file"

exit 0
