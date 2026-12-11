---
name: commit
description: 変更を確認して日本語のメッセージでコミットする（必要なら push まで）。
argument-hint: "[push]"
disable-model-invocation: true
allowed-tools: Bash(git status *) Bash(git diff *) Bash(git add *) Bash(git commit *) Bash(git log *)
---

返答の言語：`${user_config.language}`。

1. `git status` と `git diff` で変更を確認する
2. 秘密情報（.env、キー、トークン、パスワード）や個人用ファイル（CLAUDE.local.md、settings.local.json）が含まれていたら止めて報告する
3. 関係する変更ごとにまとめて `git add` する（`git add -A` で無関係なものまで入れない）
4. メッセージは「何を・なぜ」を日本語1行で。種類を頭に付ける（feat / fix / docs / chore / refactor）
5. 引数に `push` があれば push する。無ければ push してよいか確認する
