# claude-code-base の開発ルール

Claude Code のプラグイン **addon-base** と、その配布元（マーケットプレイス `addonpj`）のリポジトリです。**公開リポジトリ**なので、書いたものはすべて誰でも読めます。

## 構成

| 場所 | 中身 |
| - | - |
| `.claude-plugin/marketplace.json` | マーケットプレイスの目録 |
| `plugins/addon-base/` | プラグイン本体。利用者に配られるのはここだけ |
| `plugins/addon-base/.claude-plugin/plugin.json` | 名前・バージョン・設定項目（userConfig） |
| `plugins/addon-base/skills/<名前>/SKILL.md` | `/addon-base:<名前>` のコマンド |
| `plugins/addon-base/agents/` | 専門エージェント |
| `plugins/addon-base/hooks/hooks.json`・`scripts/` | フック（bash） |
| `plugins/addon-base/template/ja/`・`en/` | new-project と retrofit が写す雛形 |
| `tests/test-hooks.sh` | フックとドキュメントのテスト |
| `README.md`（日本語）・`README.en.md`（英語）・`CHANGELOG.md` | 説明と変更履歴 |

## コマンド

```bash
bash tests/test-hooks.sh                              # テスト
claude plugin validate --strict .                     # 目録の検証
claude plugin validate --strict plugins/addon-base    # プラグインの検証
```

## ルール

- main に直接 push しない。ブランチを切って PR にし、CI（Windows・macOS・Linux）が通ってからマージする
- コミットの作者は `AddOnPJ <AddOnPJ@users.noreply.github.com>` にする。本名・個人のメールアドレス・特定の人や案件や PC の情報を、履歴にもファイルにも入れない
- 利用者に届く変更をしたら、`plugin.json` の `version` を上げ（直しはパッチ、機能追加はマイナー）、`CHANGELOG.md` に「日本語 / English」の1行で書く
- フックを変えたら、止める例と通す例の両方を `tests/test-hooks.sh` に足す。テストにも本物らしいトークンを書かない（実行時に組み立てる）
- フックは bash と `grep -E`・`sed -E` だけで書く。jq や GNU だけの機能に頼らない（macOS の BSD 版でも動くように）
- 日本語と英語の両方を扱う。フックのメッセージは `msg "日本語" "English"`、スキルは `${user_config.language}` で切り替える
- スキルを足したり変えたりしたら、`README.md`・`README.en.md` の使い方の表と `skills/help/SKILL.md` も直す（テストが漏れを見つける）
- プログラム（スキル・エージェント・フック・雛形）を直したら、`docs/SPEC.md`（仕様書）も同じ PR で直す。公開リポジトリなので、仕様書にも個人の情報を書かない
