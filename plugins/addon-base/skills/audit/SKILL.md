---
name: audit
description: リポジトリの Claude Code 構成（AGENTS.md・CLAUDE.md・.claude/・.gitignore・秘密情報・公開設定）を読むだけで点検し、問題を重い順に表で報告する。「構成を点検して」「Claude の設定は大丈夫？」「audit」のときに使う。ファイルは変更しない。
allowed-tools: Read Grep Glob Bash(git ls-files *) Bash(git log *) Bash(git status *) Bash(gh repo view *) Bash(wc *)
---

# Claude Code 構成の点検（読むだけ）

返答の言語：`${user_config.language}`。**ファイルは一切変更しない。**秘密情報は値を書かず、場所だけ示す。

次を確かめ、「重大／要修正／軽微」と「直し方」を表にする。最後に、直すなら /addon-base:retrofit を勧める。

| 観点 | 確かめること |
| - | - |
| 公開設定 | `gh repo view --json visibility` が使えれば確認。個人情報・健康・お金・人間関係の記録があるのに public なら**重大**（変更は本人が行う） |
| 秘密情報 | 追跡ファイルに .env・*.pem・*.key・*creds*・*secret*、トークン形式の文字列（AKIA…・ghp_…・sk-…・AIza…・BEGIN PRIVATE KEY）が無いか。値が本物らしいかも判断し、本物らしければ「キーを無効化して作り直す」を勧める |
| 指示ファイル | CLAUDE.md・AGENTS.md の有無と行数（目安200行）。日付付きの決定事項や経緯の日誌が積み上がっていないか。CLAUDE.md と AGENTS.md の重複 |
| .gitignore | `.claude/` を丸ごと除外していないか（skills・settings.json が共有されない）。`CLAUDE.local.md`・`.claude/settings.local.json`・`.env` が除外されているか |
| 古い形式 | `.claude/commands/` の有無（新規は skills 形式が推奨）。`hooks/` フォルダにスクリプトだけ置いて settings.json に登録していないフック |
| 権限 | `.claude/settings.json` の deny に .env 読み取り・force push が入っているか |
| 他のAIツール | `.cursor/rules`・`GEMINI.md`・`.github/copilot-instructions.md` などと内容が二重になっていないか（共通分は AGENTS.md に寄せられる） |
| 作業ゴミ | scratch*・ランダム名のファイル・`_v日付` の複製・大きなファイルが追跡されていないか |
