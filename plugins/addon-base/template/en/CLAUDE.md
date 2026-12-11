@AGENTS.md

<!-- Claude Code only below. Keep under 200 lines.
     Procedures → .claude/skills/, rules for specific files → .claude/rules/ (scoped with paths:).
     HTML comments are not loaded into Claude's context, so use them for human notes. -->

## Claude Code
- For large changes, propose a plan in plan mode and get approval before implementing
- Delegate reviews to code-reviewer, and secrets/permissions checks to security-auditor
- When the same correction is given twice, propose saving it with /addon-base:learn
