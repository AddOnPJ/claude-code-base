# Project name (edit me) — rules for every AI agent

Read by any AI tool: Claude Code, Cursor, Codex, Gemini, etc.
Put Claude-only notes in CLAUDE.md and step-by-step procedures in `.claude/skills/`.

## Purpose
- What this project is for (1–2 lines)

## Tech stack
- Language / framework / runtime

## Common commands
- Setup: `(e.g.) uv sync` / `npm install`
- Test: `(e.g.) uv run pytest` / `npm test`
- Lint/format: `(e.g.) uv run ruff check .` / `npm run lint`

## Always
1. Run the tests after a change and report "done" only when they pass
2. Commit at every meaningful step so changes can be reverted. Ask before push, deletion, or visibility changes
3. State only what you verified as fact. Mark anything unverified as "needs confirmation"; never fill gaps with guesses
4. Never read, write, or commit secrets (.env, API keys, tokens, passwords)
5. Do not reword text a person wrote. Fix only what is broken: typos, factual errors, dead links
6. Record decisions and history in `docs/decisions/` with a date, not in AGENTS.md / CLAUDE.md
