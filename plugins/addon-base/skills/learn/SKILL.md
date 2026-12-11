---
name: learn
description: ユーザーから受けた指摘や好みを、次から毎回守られる形（AGENTS.md・CLAUDE.md・rules・skills・settings の deny・フック）に残す。「これ覚えて」「次から〜して」「同じことを何回も言わせないで」「learn」のときや、同じ指摘を2回受けたときに使う。
argument-hint: "[残したいこと / what to remember]"
---

# 指摘を仕組みに残す

返答の言語：`${user_config.language}`。対象：$ARGUMENTS（空なら、この会話で受けた指摘）

1. 残す内容を**ユーザーの言葉のまま1行**にする。推測で広げない（「この場合だけ」と言われたことを全体のルールにしない）
2. 置き場所を選び、理由を1行で示す：
   - どのAIツールでも守るべき → `AGENTS.md`
   - Claude Code だけ → `CLAUDE.md`
   - 特定のファイル・フォルダだけ → `.claude/rules/<題>.md`（`paths:` 付き）
   - 手順（複数の段階がある作業） → `.claude/skills/<名前>/SKILL.md`
   - **絶対に起きてはいけない操作** → `.claude/settings.json` の `permissions.deny` かフック（文章のルールは守られる保証がない）
   - このプロジェクトに関係なく自分の好み → `~/.claude/CLAUDE.md`（ユーザー単位）
3. すでに同じ・矛盾する行が無いか確かめる。あれば足さずにその行を直す案を出す
4. 追加する差分を見せて確認を取り、書いてコミットする（`~/.claude` はコミット対象外と伝える）
5. CLAUDE.md・AGENTS.md が200行を超えそうなら、rules か skills に分ける案を出す
