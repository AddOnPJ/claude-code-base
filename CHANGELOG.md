# Changelog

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
