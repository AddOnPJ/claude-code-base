# Changelog

## 1.2.0 — 2026-12-11
- 新しいコマンド `/addon-base:help`：Claude Code の中で使い方・設定・更新・困ったときの対処を説明する（`/addon-base:help ガード` のように話題も指定できる） / New `/addon-base:help` explains commands, settings, updating and troubleshooting inside Claude Code
- README に「困ったとき」を追加し、更新手順を `claude plugin update` まで含む形に直した / README: troubleshooting section; the update steps now include `claude plugin update` and a restart
- 開発ルールを AGENTS.md・CLAUDE.md にまとめた。テストが、全コマンドが README（日英）と help に載っているかも確かめる / Development rules in AGENTS.md and CLAUDE.md; tests check that every command is documented

## 1.1.2 — 2026-12-11
- `.env` の表示を止めるフックが、`git log --name-only -- .env` のような関係ないコマンドまで止めていたのを直した（コマンド名を単語として見るように） / Fix: the .env guard blocked unrelated commands such as `git log --name-only -- .env`; command names are now matched as whole words
- `grep`・`sed`・`awk`・`sort`・`Select-String`・`findstr` などで `.env` を表示するのも止めるように。`app.env` のような名前、`cat .env|…`、引用符付きのパスも対象に / The .env guard now also covers grep, sed, awk, sort, Select-String, findstr and more, plus `app.env`-style names, piped and quoted paths
- テストが、`python3` が Microsoft Store の仮のものしか無い Windows でも `python`・`py` を使って動くように / Tests: fall back to `python` or `py` when `python3` is only the Windows Store stub

## 1.1.1 — 2026-12-11
- macOS で `.env.example` の表示まで止めていたのを直した / Fix: on macOS, reading .env.example was wrongly blocked

## 1.1.0 — 2026-12-11
- 公開向けに汎用化：個人向けの内容を外し、日本語・英語の雛形を用意 / Generalized for public use; ja and en templates
- 設定項目（言語・各フックの入切）を `/plugin` の設定画面から変えられるように / userConfig for language and hook switches
- 秘密情報の書き込みを止めるフック / Hook that blocks writing secrets
- スキル追加：audit（点検だけ）・learn（指摘を仕組みに残す） / New skills: audit, learn
- 雛形の `.claude/settings.json` にプラグインの自動導入（extraKnownMarketplaces・enabledPlugins） / Template auto-offers the plugin to teammates
- フックのテストと CI（Windows・macOS・Linux） / Hook tests and CI

## 1.0.0 — 2026-12-09
- 最初の版 / First version
