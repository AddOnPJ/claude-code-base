@AGENTS.md

## Claude Code 向け

- 入っているプラグイン（`~/.claude/plugins/` の下）は直接書き換えない。このリポジトリで直す
- 変更を試すときは `claude --plugin-dir plugins/addon-base` で、このフォルダの版をそのセッションだけ読み込める
- マージした変更を自分の PC に入れる手順：`claude plugin marketplace update addonpj` → `claude plugin update addon-base@addonpj` → Claude Code を開き直す
- 作業中も、PC に入っている版のフックが動いている。そのフックに誤って止められたら、避ける書き方で回り込まず、その版の問題としてユーザーに伝える
