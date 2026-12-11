---
name: retrofit
description: 既存リポジトリの Claude Code 構成を点検し、標準の土台へ移す計画を出して、確認を取りながら1テーマずつ実行する。「既存を直して」「構成を見直して」「CLAUDE.md が長い」のときに使う。
disable-model-invocation: true
---

# 既存リポジトリの移行

返答の言語：`${user_config.language}`。雛形：`${CLAUDE_PLUGIN_ROOT}/template/${user_config.language}/`

**まず点検して計画を出し、ユーザーの確認を取ってから実行する。**1回の変更は1テーマ・1コミットにして、いつでも `git revert` で戻せるようにする。

## 1. 点検
/addon-base:audit と同じ観点で点検し、表で報告する。

## 2. 計画（この順で、1つずつ確認を取ってコミット）
1. **危険の除去**：公開設定の警告（変更は本人）。秘密情報は `git rm --cached` で追跡だけ外す（ファイルは消さない）。履歴に残った秘密は「キーを無効化して作り直す」を本人に伝える
2. **.gitignore**：`.claude/` の丸ごと除外をやめ、`.claude/settings.local.json`・`CLAUDE.local.md`・`.env` だけを除外する
3. **指示ファイルの分割**：
   - 毎回必要な事実 → AGENTS.md（全AI共通）と CLAUDE.md（先頭に `@AGENTS.md`＋Claude 専用。200行以内）
   - 日付付きの決定事項・経緯 → `docs/decisions/YYYY-MM-DD-題名.md` に**原文のまま**移す（言い回しを直さない）
   - 手順 → `.claude/skills/<名前>/SKILL.md`
   - 特定のファイルだけのルール → `.claude/rules/*.md`（`paths:` 付き）
   - 「絶対に止めたい操作」→ `.claude/settings.json` の deny かフック
   - **移す前と後で、ルールが1つも消えていないか突き合わせ表を作って示す**。どれが今も有効かは本人が決める
4. **commands の移行**：`.claude/commands/*.md` を `.claude/skills/<名前>/SKILL.md` へ（呼び名は同じ）
5. **settings.json**：雛形の `.claude/settings.json` を基に、そのリポジトリの事情に合わせて作る（既存の設定は残して足す）
6. **他のAIツール**：`.cursor/rules` などの共通部分を AGENTS.md に寄せ、元のファイルからは AGENTS.md を参照させる
7. **作業ゴミ**：候補を一覧にし、消すか .gitignore に入れるかを本人に確認してから

## 3. 仕上げ
- 新しいセッションで `/memory`（または `/context`）を開き、CLAUDE.md・AGENTS.md・rules が読み込まれているかを確かめる方法を伝える
- 変えたこと・残した課題・戻し方（`git revert <コミット>`）を報告する
