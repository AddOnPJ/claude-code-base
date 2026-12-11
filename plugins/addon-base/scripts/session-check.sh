#!/usr/bin/env bash
# SessionStart: if the project's foundation is missing or broken, tell Claude in one short note.
# stdout is added to Claude's context at session start. Prints nothing when all is well.
. "$(dirname "$0")/lib.sh"
opt_on SESSION_CHECK || exit 0
cat >/dev/null  # consume hook input
d="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$d" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

notes=()
if [ ! -f CLAUDE.md ] && [ ! -f .claude/CLAUDE.md ] && [ ! -f AGENTS.md ]; then
  notes+=("$(msg "CLAUDE.md / AGENTS.md がありません。作業に関係するなら /addon-base:new-project で土台を作るか提案してください" \
                 "No CLAUDE.md / AGENTS.md. If relevant to the task, offer to run /addon-base:new-project")")
fi
for f in CLAUDE.md AGENTS.md; do
  if [ -f "$f" ]; then
    n=$(wc -l < "$f" | tr -d ' ')
    if [ "$n" -gt 200 ]; then
      notes+=("$(msg "$f が ${n} 行あります（目安200行）。/addon-base:retrofit で分割を提案してください" \
                     "$f has ${n} lines (target: 200). Offer to split it with /addon-base:retrofit")")
    fi
  fi
done
if git ls-files --error-unmatch CLAUDE.local.md >/dev/null 2>&1 || \
   git ls-files --error-unmatch .claude/settings.local.json >/dev/null 2>&1; then
  notes+=("$(msg "個人用ファイル（CLAUDE.local.md か .claude/settings.local.json）がコミットされています" \
                 "A personal file (CLAUDE.local.md or .claude/settings.local.json) is committed")")
fi
if [ -f .gitignore ] && grep -Eq '^/?\.claude/?$' .gitignore; then
  notes+=("$(msg ".gitignore が .claude/ を丸ごと除外しているので、skills や settings.json が共有されません" \
                 ".gitignore excludes the whole .claude/ directory, so skills and settings.json are not shared")")
fi

[ ${#notes[@]} -eq 0 ] && exit 0
echo "[addon-base] $(msg "このリポジトリの土台について:" "About this repository's setup:")"
for n in "${notes[@]}"; do echo "- $n"; done
exit 0
