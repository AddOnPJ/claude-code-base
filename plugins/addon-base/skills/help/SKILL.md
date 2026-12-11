---
name: help
description: addon-base の使い方（コマンド・専門エージェント・自動の守り・設定・更新・困ったとき）を説明する。「addon-base の使い方は？」「このプラグインで何ができる？」「ガードに止められた」「help」のときに使う。ファイルは変更しない。
argument-hint: "[知りたいこと / topic]"
allowed-tools: Read Glob
---

# addon-base の使い方

返答の言語：`${user_config.language}`。知りたいこと：$ARGUMENTS

- 空なら、下の「全体」を短い表で見せ、最後に今の状況に合う次の一手を1つだけ勧める（例：作業フォルダに AGENTS.md も CLAUDE.md も無ければ `/addon-base:new-project` か `/addon-base:retrofit`、あれば `/addon-base:audit`）
- 指定があれば、その話題だけを答える。下に無いことは推測で答えず、README（https://github.com/AddOnPJ/claude-code-base）を案内する
- **ファイルは変更しない**

## 全体

addon-base は3本立て：自分で打つコマンド、話しかけると動く専門エージェント、何もしなくても効く守り（フック）。

### コマンド

| やりたいこと | 打つもの | 何が起きるか |
| - | - | - |
| 使い方を見る | `/addon-base:help`（`/addon-base:help ガード` のように話題も指定できる） | この説明 |
| 新しいプロジェクトを始める | `/addon-base:new-project 〇〇を作る` | 雛形を写し、AGENTS.md を中身から埋めてコミット |
| 今の構成が大丈夫か見る | `/addon-base:audit` | 読むだけで点検し、問題を重い順に表で出す |
| 既存のリポジトリを直す | `/addon-base:retrofit` | 点検 → 計画 → 確認 → 1テーマ1コミットで移行 |
| 指摘を次から守らせる | `/addon-base:learn 〇〇して` | 一番合う場所に1行で残す（差分を見せて確認してから） |
| 変更をレビューしてもらう | `/addon-base:review` | 重大 → 要修正 → 好み の順で指摘 |
| バグや Issue を直す | `/addon-base:fix-issue 12` | 再現テストを先に書いてから最小限の修正 |
| コミットする | `/addon-base:commit`（`push` を付けると push まで） | 秘密情報や個人用ファイルが無いか見てからコミット |

help・new-project・audit・learn・review・fix-issue は、話の流れから Claude が自分で使うこともある。retrofit と commit は打った時だけ動く。

### 専門エージェント

「レビューして」「安全か確認して」「テストして」と言うと Claude が任せる。
- code-reviewer：コードのレビュー（読むだけ）
- security-auditor：秘密情報・公開設定・権限の点検（読むだけ）
- test-runner：テストの実行と失敗の切り分け

### 自動で効く守り（フック）

- コマンドの実行前：広い範囲の `rm -rf`、force push、`git reset --hard`、`git clean -f`、ダウンロードしたスクリプトの直接実行、リポジトリの公開化、`.env` の表示（cat・grep・sed・Get-Content など）を止める
- ファイルの書き込み前：API キーや秘密鍵らしき文字列を止める（`.env` 自体への書き込みは通す）
- セッションの開始時：CLAUDE.md / AGENTS.md が無い・長すぎる、などの時だけ Claude に一言伝える

## 止められたとき

- 理由は Claude に伝わり、Claude が別のやり方を考える。利用者は何もしなくてよい
- 本当に必要な操作（force push など）は、本人がターミナルで実行する
- 関係ない操作まで止められた（誤検知）と思ったら、止められたコマンドを添えて https://github.com/AddOnPJ/claude-code-base/issues に報告する。急ぐなら、そのガードだけ設定で一時的に切る
- 限界：`python -c` などスクリプト経由での `.env` の読み取りまでは止められない

## 設定

ターミナルで `claude` を起動して `/plugin` → addon-base → 設定（configure）。

| 項目 | 既定 | 内容 |
| - | - | - |
| 言語 | ja | 雛形とメッセージを日本語（ja）か英語（en）に |
| 危険なコマンドを止める | 入 | 切にするとコマンドの守りが外れる |
| 秘密情報の書き込みを止める | 入 | 切にすると書き込みの守りが外れる |
| 開始時に土台を点検 | 入 | 切にすると開始時の一言が出なくなる |

## 更新・外す

- 更新：`claude plugin marketplace update addonpj` → `claude plugin update addon-base@addonpj` → Claude Code を開き直す
- 一時的に止める：`claude plugin disable addon-base@addonpj`（戻すときは `enable`）
- 外す：`claude plugin uninstall addon-base@addonpj`

## よくある質問

- **「userConfig options not yet set」と出る**：設定を一度も保存していないだけ。既定値で動くので問題ない
- **入れた・更新したのに効かない**：Claude Code を開き直す。今開いているセッションには反映されない
- **新しいチャットでも使える？**：使える。PC 全体（全プロジェクト）に入っている
- **Windows でフックが動かない**：Git for Windows（Git Bash）が必要
- **claude.ai のクラウド版では？**：PC に入れたプラグインは読まれない。リポジトリの AGENTS.md・CLAUDE.md・`.claude/settings.json` は効く
