# addon-base 仕様書

最終更新：2026-12-12

## 1. これは何か

Claude Code のプラグイン。プロジェクトの土台（AGENTS.md・CLAUDE.md・`.claude/` の雛形）を作り、レビュー・修正・コミットなどの手順をスキルとして配り、危険な操作と秘密情報の書き込みをフックで止める。毎回同じ指示をしなくて済むようにするためのもの。
このリポジトリには、プラグイン本体 `plugins/addon-base/` と、その配布元のマーケットプレイス `addonpj` を置く。
今の状態：公開中（版 1.2.0、2026-12-11）。公開リポジトリで、ライセンスは MIT。

## 2. 使い方

- 入れる（Claude Code の中で）：`/plugin marketplace add AddOnPJ/claude-code-base` → `/plugin install addon-base@addonpj` → Claude Code を開き直す
- チームのリポジトリで勧める：`.claude/settings.json` に `extraKnownMarketplaces` と `enabledPlugins` を書く（例は `README.md`）。new-project の雛形には最初から入っている
- 個人の共通ルールも入れる（任意）：`examples/user-CLAUDE.md` を書き換えてから `scripts/install-user.ps1`（Windows）か `scripts/install-user.sh`（macOS・Linux・WSL）を実行する。`~/.claude/CLAUDE.md` の印の間だけを書き換え、元のファイルはバックアップする
- 更新：`claude plugin marketplace update addonpj` → `claude plugin update addon-base@addonpj` → Claude Code を開き直す
- 止める・外す：`claude plugin disable addon-base@addonpj`（戻すのは `enable`）、`claude plugin uninstall addon-base@addonpj`
- 設定：`/plugin` → addon-base → 設定（または `/config`）

| 設定 | 既定 | 内容 |
| - | - | - |
| `language` | ja | 雛形とメッセージの言語（ja / en） |
| `guard_bash` | 入 | 危険なコマンドを止める |
| `guard_secrets` | 入 | 秘密情報の書き込みを止める |
| `session_check` | 入 | 開始時に土台を点検する |

- 開発中に試す：`claude --plugin-dir plugins/addon-base` で、このフォルダの版をそのセッションだけ読み込む
- テストと検証：`bash tests/test-hooks.sh`、`claude plugin validate --strict .`、`claude plugin validate --strict plugins/addon-base`
- 動く環境：Claude Code 2.1.271 以降。フックは bash で動く（Windows は Git for Windows が要る）。claude.ai のクラウド版の Claude Code は PC に入れたプラグインを読まない（リポジトリの設定による自動導入がクラウド版で効くかは（要確認））
- 画面：なし。Claude Code の中で `/addon-base:<名前>` と打って使う

## 3. 主な機能

スキル（`plugins/addon-base/skills/<名前>/SKILL.md`）

| コマンド | すること | Claude が自分で使うか |
| - | - | - |
| `/addon-base:help` | 使い方・設定・更新・困ったときを説明する。ファイルは変えない | 使う |
| `/addon-base:new-project` | 新しいプロジェクトや土台の無いリポジトリに雛形を写し、AGENTS.md を中身から埋めてコミットする。分からない所は「（要確認）」で残す | 使う |
| `/addon-base:audit` | Claude Code の構成を読むだけで点検し、問題を重い順に表にする | 使う |
| `/addon-base:retrofit` | 既存リポジトリを点検 → 計画 → 確認 → 1テーマ1コミットで標準の形へ移す | 打ったときだけ |
| `/addon-base:learn` | 指摘や好みを、次から守られる場所（AGENTS.md・rules・skills・deny・フック）に残す。差分を見せて確認してから書く | 使う |
| `/addon-base:review` | 未コミットの差分（またはブランチの差分）を 重大 → 要修正 → 好み の順で指摘する | 使う |
| `/addon-base:fix-issue` | Issue やバグの説明から原因を調べ、再現テストを先に書いて最小限に直す | 使う |
| `/addon-base:commit` | 秘密情報や個人用ファイルが混ざっていないか見て、日本語のメッセージでコミットする（`push` を付けると push まで） | 打ったときだけ |

専門エージェント（`plugins/addon-base/agents/`）

| 名前 | 役目 | 書き換え |
| - | - | - |
| `code-reviewer` | コード変更のレビュー | しない（Write・Edit を禁止） |
| `security-auditor` | 秘密情報・個人情報・公開設定・権限の監査 | しない（Write・Edit を禁止） |
| `test-runner` | テストの実行と失敗の切り分け（モデルは haiku） | 道具は Read・Grep・Glob・Bash だけ |

自動の守り（フック）

| いつ | すること |
| - | - |
| コマンドの実行前（Bash） | 広い範囲の `rm -rf`、force push、`git reset --hard`、`git clean -f`、ダウンロードしたスクリプトの直接実行、リポジトリの公開化、`.env` の中身の表示を止める |
| ファイルの書き込み前（Write・Edit・MultiEdit） | API キー・トークン・秘密鍵らしき文字列の書き込みを止める（`.env` 自体への書き込みは通す） |
| セッションの開始時 | CLAUDE.md・AGENTS.md が無い、200行を超える、個人用ファイルがコミットされている、`.claude/` が gitignore されている、のどれかのときだけ Claude に一言伝える |

- 止めたときは理由を Claude に返す（終了コード 2）。Claude は別のやり方を考える
- スクリプト経由の `.env` の読み取りまではフックで防げない。Read ツールでの読み取りは雛形の `.claude/settings.json` の deny で止める

## 4. しくみ

- 中身は Markdown（スキル・エージェント）、JSON（目録・設定・フック）、bash（フックの本体）
- フックは bash と `grep -E`・`sed -E` だけで書く。jq や GNU だけの機能は使わない（macOS の BSD 版でも動く）
- 日本語と英語の切り替え：フックは `msg "日本語" "English"`、スキルは `${user_config.language}`。設定値は環境変数 `CLAUDE_PLUGIN_OPTION_<名前>` で受け取る
- CI：GitHub Actions で、Windows・macOS・Linux でのフックのテストと、目録・プラグインの検証を行う

| 場所 | 役割 |
| - | - |
| `.claude-plugin/marketplace.json` | マーケットプレイス `addonpj` の目録 |
| `plugins/addon-base/` | プラグイン本体。利用者に配られるのはここだけ |
| `plugins/addon-base/.claude-plugin/plugin.json` | 名前・版・設定項目（userConfig） |
| `plugins/addon-base/skills/` | 各コマンド |
| `plugins/addon-base/agents/` | 専門エージェント |
| `plugins/addon-base/hooks/hooks.json` | どのフックをいつ動かすか |
| `plugins/addon-base/scripts/` | フックの本体（`guard-bash.sh`・`guard-secrets.sh`・`session-check.sh`・共通の `lib.sh`） |
| `plugins/addon-base/template/ja/`・`en/` | new-project と retrofit が写す雛形 |
| `scripts/install-user.ps1`・`install-user.sh` | 個人の共通ルールを入れる |
| `examples/user-CLAUDE.md` | 個人の共通ルールの例 |
| `tests/test-hooks.sh` | フックとドキュメントのテスト |
| `.github/workflows/ci.yml` | CI |
| `README.md`・`README.en.md`・`CHANGELOG.md` | 説明（日本語・英語）と変更履歴 |

雛形に入るもの：`AGENTS.md`、`CLAUDE.md`（先頭に `@AGENTS.md`）、`.claude/settings.json`（権限の allow・ask・deny、プラグインの自動導入、書き込み後の整形フック）、`.claude/rules/`（code-style・docs-writing・testing）、`.claude/hooks/format.sh`、`.gitignore`、`CLAUDE.local.md.example`、`.mcp.json.example`

## 5. データ

- DB：なし
- 読むもの：利用者のリポジトリのファイルと git の状態（スキルとフックが Claude Code の中で読む）。audit は `gh repo view` で公開設定を読む
- 書くもの：new-project・retrofit・learn・commit が利用者のリポジトリに書く。install-user が `~/.claude/CLAUDE.md` の印の間を書く（バックアップを作る）
- 外部サービス：GitHub（配布元）。API キーは使わない
- 秘密：持たない。雛形の `.gitignore` で `.env`・`.env.*` を除外し（`.env.example` は残す）、雛形の `settings.json` の deny で `.env`・`*.pem`・`*.key` の読み取りを止める

## 6. 自動で動くもの

- 定期実行・常駐：なし
- プラグインを入れた Claude Code の中で、3 の「自動の守り」が毎回動く（コマンドの実行前・書き込みの前・セッションの開始時）

## 7. 守るきまり

- 公開リポジトリなので、書いたものはすべて誰でも読める
- main に直接 push しない。ブランチを切って PR にし、CI（Windows・macOS・Linux）が通ってからマージする
- コミットの作者は `AGENTS.md` に書いた AddOnPJ の noreply アドレスにする。本名・個人のメールアドレス・特定の人や案件や PC の情報を、履歴にもファイルにも入れない
- 利用者に届く変更をしたら、`plugin.json` の `version` を上げ（直しはパッチ、機能追加はマイナー）、`CHANGELOG.md` に「日本語 / English」の1行で書く
- フックを変えたら、止める例と通す例の両方を `tests/test-hooks.sh` に足す。テストにも本物らしいトークンを書かない（実行時に組み立てる）
- フックは bash と `grep -E`・`sed -E` だけで書く
- スキルを足したり変えたりしたら、`README.md`・`README.en.md` の使い方の表と `skills/help/SKILL.md` も直す（テストが漏れを見つける）
- 入っているプラグイン（`~/.claude/plugins/` の下）は直接書き換えない。このリポジトリで直す
- 作業中に、入っている版のフックに誤って止められたら、避ける書き方で回り込まず、その版の問題としてユーザーに伝える

## 8. 関係する作品

- このリポジトリの外の作品とのデータの受け渡しや呼び出しは無い
- マーケットプレイス `addonpj`（`.claude-plugin/marketplace.json`）が `plugins/addon-base/` を配る
- `/addon-base:new-project` で作ったリポジトリは、`.claude/settings.json` で addon-base を勧める

## 9. 詳しい資料

- `README.md`（日本語）・`README.en.md`（英語）：入れ方・使い方・設定・更新・困ったとき
- `AGENTS.md`・`CLAUDE.md`：開発のルールとコマンド
- `CHANGELOG.md`：変更履歴
- `plugins/addon-base/skills/help/SKILL.md`：Claude Code の中で見られる使い方
- `LICENSE`：MIT
- 不具合の報告：https://github.com/AddOnPJ/claude-code-base/issues
