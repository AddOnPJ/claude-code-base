@AGENTS.md

<!-- ここから下は Claude Code 専用。200行以内を保つ。
     毎回は不要な手順 → .claude/skills/、特定ファイルだけのルール → .claude/rules/（paths: で限定）。
     HTMLコメントは Claude のコンテキストに入らないので人間向けメモに使える。 -->

## Claude Code
- 大きな変更は plan モードで計画を出し、確認を取ってから実装する
- レビューは code-reviewer、秘密情報や権限まわりは security-auditor エージェントに任せる
- 同じ指摘を2回されたら /addon-base:learn でルールに残す案を出す
