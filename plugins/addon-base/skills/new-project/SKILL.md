---
name: new-project
description: 新しいプロジェクト、または AGENTS.md / CLAUDE.md の無いリポジトリに、標準の土台（AGENTS.md・CLAUDE.md・.claude/settings.json・rules・hooks・.gitignore）を作る。「プロジェクトを始める」「土台を作って」「新規リポジトリ」「set up this repo」のときに使う。
argument-hint: "[プロジェクトの説明 / project description]"
---

# 新規プロジェクトの土台を作る

返答と生成するファイルの言語：`${user_config.language}`（ja＝日本語・en＝英語）。
雛形：`${CLAUDE_PLUGIN_ROOT}/template/${user_config.language}/`（隠しファイルを含む。`cp -a` か同等の方法で写す）

1. 今のフォルダを確認する（`git status`、ファイル一覧）。**既にある AGENTS.md・CLAUDE.md・.gitignore・.claude/settings.json は上書きしない**。どれか1つでもあれば /addon-base:retrofit に切り替えると伝えて止める
2. git リポジトリでなければ `git init` する
3. 雛形を写す：AGENTS.md、CLAUDE.md、CLAUDE.local.md.example、.mcp.json.example、.gitignore、.claude/（settings.json・rules・hooks）
4. プロジェクトの中身（package.json・pyproject.toml・既存コードなど）を調べて、AGENTS.md の「目的・技術スタック・よく使うコマンド」を**実際の値**で埋める。分からない欄は「（要確認）」と書き、推測で埋めない。$ARGUMENTS があれば目的欄の材料にする
5. 関係しないものは消す（例：コードの無い文書だけのリポジトリなら code-style.md・testing.md と .claude/settings.json の PostToolUse 整形フックは不要）
6. `.claude/settings.json` の `extraKnownMarketplaces` と `enabledPlugins` は残す（チームの人がこのリポジトリを開くと、このプラグインを入れるか聞かれるようになる）。外部に配らないリポジトリなら消してよいと伝える
7. 秘密情報が既にコミットされていないか `git ls-files` で確認し、あれば場所だけ報告する（値は書かない・消さない）
8. 「土台を作成」の意味のメッセージでコミットする。push は確認を取ってから
9. 最後に、作ったファイルと「（要確認）」の欄を一覧で示す
