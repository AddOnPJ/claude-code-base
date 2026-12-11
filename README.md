# addon-base — Claude Code の土台プラグイン

[English](README.en.md)

Claude Code で毎回同じ指示をしなくて済むように、プロジェクトの「土台」をまとめて入れるプラグインです。

- **新しいプロジェクト**に、AGENTS.md・CLAUDE.md・`.claude/`（権限・ルール・フック）の雛形を一度で作る
- **既存のリポジトリ**を点検し、確認を取りながら1テーマずつ標準の形へ移す
- レビュー・バグ修正・コミット・指摘の記録を**スキル**として使える
- レビュー担当・セキュリティ監査担当・テスト担当の**専門エージェント**
- 危険なコマンドと秘密情報の書き込みを**実行前に止めるフック**（文章のルールと違い、必ず効く）

## 入れ方

### 自分の PC に入れる（全プロジェクトで有効）

Claude Code の中で：

```
/plugin marketplace add AddOnPJ/claude-code-base
/plugin install addon-base@addonpj
```

入れる時に設定（言語など）を聞かれることがあります。そのまま進めれば既定値（日本語・守りは全部入）になります。入れた後、Claude Code を開き直すと有効になります。

### チームのリポジトリで自動的に入れてもらう

リポジトリの `.claude/settings.json` に次を書いておくと、そのリポジトリを開いた人に「このプラグインを入れますか」と表示されます（`/addon-base:new-project` で作った土台には最初から入っています）。

```json
{
  "extraKnownMarketplaces": {
    "addonpj": { "source": { "source": "github", "repo": "AddOnPJ/claude-code-base" } }
  },
  "enabledPlugins": { "addon-base@addonpj": true }
}
```

### 個人の共通ルールも入れる（任意）

`examples/user-CLAUDE.md` を自分用に書き換えてから：

```powershell
# Windows
powershell -ExecutionPolicy Bypass -File .\scripts\install-user.ps1 -Rules .\examples\user-CLAUDE.md
```

```bash
# macOS / Linux / WSL
bash scripts/install-user.sh examples/user-CLAUDE.md
```

`~/.claude/CLAUDE.md` の印の間だけを書き換えます（元のファイルはバックアップされ、印の外の行はそのまま）。何度実行しても大丈夫です。

## 使い方

| やりたいこと | 打つもの | 何が起きるか |
| - | - | - |
| 使い方を見る | `/addon-base:help`（`/addon-base:help ガード` のように話題も指定できる） | Claude Code の中で、この使い方・設定・困ったときの対処を説明する |
| 新しいプロジェクトを始める | `/addon-base:new-project 〇〇を作る` | 雛形を写し、AGENTS.md の目的・技術・コマンドを中身から埋めてコミット。分からない所は「（要確認）」で残す |
| 今の構成が大丈夫か見る | `/addon-base:audit` | 読むだけで点検し、問題を重い順に表で出す。何も変えない |
| 既存のリポジトリを直す | `/addon-base:retrofit` | 点検 → 計画 → 確認 → 1テーマ1コミットで移行。長すぎる CLAUDE.md の分割、`.claude/` の共有など |
| 指摘を次から守らせる | `/addon-base:learn 〇〇して` | 指摘を一番合う場所（AGENTS.md・rules・skills・deny など）に1行で残す。差分を見せて確認してから書く |
| 変更をレビューしてもらう | `/addon-base:review` | 未コミットの差分を、重大 → 要修正 → 好み の順で指摘 |
| バグや Issue を直す | `/addon-base:fix-issue 12` | 再現テストを先に書いてから最小限の修正 |
| コミットする | `/addon-base:commit`（`push` を付けると push まで） | 秘密情報や個人用ファイルが混ざっていないか見てからコミット |

スキル名の頭の `/addon-base:` まで打つと候補が出ます。help・new-project・audit・learn・review・fix-issue は、Claude が話の流れから自分で使うこともあります（retrofit と commit は自分で打った時だけ動きます）。

### 専門エージェント

`code-reviewer`（レビュー・書き換えない）、`security-auditor`（秘密情報・公開設定・権限・書き換えない）、`test-runner`（テストの実行と失敗の切り分け）。「レビューして」「安全か確認して」と言えば Claude が任せます。

### 自動で効く守り（フック）

| いつ | 何をするか |
| - | - |
| コマンドの実行前 | 広い範囲の `rm -rf`、force push、`git reset --hard`、`git clean -f`、ダウンロードしたスクリプトの直接実行、リポジトリの公開化、`.env` の表示（`cat`・`grep`・`sed`・`Get-Content` など）を止める。スクリプト経由の読み取りまでは防げない（Read ツールでの読み取りは雛形の `.claude/settings.json` の deny で止める） |
| ファイルの書き込み前 | AWS・GitHub・Anthropic・OpenAI・Google・Slack のキーや秘密鍵らしき文字列を書こうとしたら止める（`.env` 自体への書き込みは通す） |
| セッションの開始時 | CLAUDE.md / AGENTS.md が無い・200行を超える・個人用ファイルがコミットされている・`.claude/` が gitignore されている時だけ、Claude に一言伝える |

止めた時は理由が Claude に伝わり、Claude が別のやり方を考えます。

## 設定

`/plugin` → addon-base → 設定（または `/config`）で変えられます。

| 項目 | 既定 | 内容 |
| - | - | - |
| 言語 | ja | 雛形とメッセージを日本語（ja）か英語（en）に |
| 危険なコマンドを止める | 入 | 切にすると上のコマンドの守りが外れる |
| 秘密情報の書き込みを止める | 入 | 切にすると書き込みの守りが外れる |
| 開始時に土台を点検 | 入 | 切にすると開始時の一言が出なくなる |

## 土台の考え方

| 置き場所 | 入れるもの |
| - | - |
| `AGENTS.md` | どのAIツールでも守る事実とルール（Cursor・Codex なども読む） |
| `CLAUDE.md` | 先頭に `@AGENTS.md`、その下に Claude Code 専用の分。200行以内 |
| `.claude/rules/` | 特定のファイルだけのルール（`paths:` で対象を限定） |
| `.claude/skills/` | 手順（必要な時だけ読まれる） |
| `.claude/settings.json` | 権限（allow / ask / deny）とフック。**絶対に止めたいことはここ** |
| `docs/decisions/` | 日付付きの決定事項・経緯（CLAUDE.md に積み上げない） |
| `CLAUDE.local.md`・`settings.local.json` | 自分だけの設定（git に入れない） |

## 動く環境

- Claude Code 2.1.271 以降（設定画面の選択肢を使うため）
- フックは bash で動きます。Windows は Git for Windows（Git Bash）が必要です。jq などは不要です
- claude.ai のクラウド版の Claude Code は PC に入れたプラグインを読みません。リポジトリの AGENTS.md・CLAUDE.md・`.claude/settings.json` に書いたものは効きます（上の自動導入がクラウド版で効くかは未確認）

## 更新

ターミナルで次の2つを順に実行し、Claude Code を開き直します。

```
claude plugin marketplace update addonpj
claude plugin update addon-base@addonpj
```

一時的に止めるときは `claude plugin disable addon-base@addonpj`（戻すときは `enable`）、外すときは `claude plugin uninstall addon-base@addonpj` です。

## 困ったとき

| 起きたこと | どうするか |
| - | - |
| 「userConfig options not yet set」と出る | 設定を一度も保存していないだけです。既定値（日本語・守りは全部入）で動くので、そのままで大丈夫です |
| 入れた・更新したのに効かない | Claude Code を開き直してください。開いていたセッションには反映されません |
| ガードに止められた | 理由は Claude に伝わり、Claude が別のやり方を考えます。本当に必要な操作（force push など）は自分でターミナルで実行してください |
| 関係ない操作まで止められた | 止められたコマンドを添えて [Issues](https://github.com/AddOnPJ/claude-code-base/issues) に報告してください。急ぐ時は、そのガードだけ設定で一時的に切れます |
| Windows でフックが動かない | Git for Windows（Git Bash）を入れてください |
| 使い方を忘れた | Claude Code で `/addon-base:help` と打ってください |

## 開発

```bash
bash tests/test-hooks.sh                                  # フックのテスト
claude plugin validate --strict .                         # 目録の検証
claude plugin validate --strict plugins/addon-base        # プラグインの検証
```

変更したら `plugins/addon-base/.claude-plugin/plugin.json` の `version` を上げ、`CHANGELOG.md` に書いてください。そのほかの開発ルール（PR で出す、コミットの作者名など）は [AGENTS.md](AGENTS.md) にあります。

## ライセンス

MIT
