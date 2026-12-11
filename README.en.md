# addon-base — a foundation plugin for Claude Code

[日本語](README.md)

Stop repeating the same instructions to Claude Code. This plugin sets up a project's foundation in one go.

- **New projects**: scaffold AGENTS.md, CLAUDE.md and `.claude/` (permissions, rules, hooks)
- **Existing repos**: audit, then migrate to the standard layout one reviewed commit at a time
- **Skills** for review, bug fixing, committing, and turning corrections into lasting rules
- **Specialist agents** for code review, security audit, and testing
- **Guard hooks** that stop dangerous commands and secret leaks before they happen (unlike prose rules, these always apply)

## Install

### For yourself (all projects)

Inside Claude Code:

```
/plugin marketplace add AddOnPJ/claude-code-base
/plugin install addon-base@addonpj
```

Restart Claude Code to load it.

### For a team repository

Add this to the repo's `.claude/settings.json`; anyone who opens the repo is offered the plugin. Projects created with `/addon-base:new-project` already include it.

```json
{
  "extraKnownMarketplaces": {
    "addonpj": { "source": { "source": "github", "repo": "AddOnPJ/claude-code-base" } }
  },
  "enabledPlugins": { "addon-base@addonpj": true }
}
```

### Personal rules (optional)

Edit `examples/user-CLAUDE.md` (switch it to English if you like), then:

```bash
bash scripts/install-user.sh examples/user-CLAUDE.md        # macOS / Linux / WSL
```
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-user.ps1 -Rules .\examples\user-CLAUDE.md   # Windows
```

Only the block between the markers in `~/.claude/CLAUDE.md` is replaced; the file is backed up first.

## Usage

| Goal | Type | What happens |
| - | - | - |
| Start a project | `/addon-base:new-project <description>` | Copies the template, fills AGENTS.md from the actual code, marks unknowns "needs confirmation", commits |
| Check the setup | `/addon-base:audit` | Read-only audit with findings ranked by severity |
| Fix an existing repo | `/addon-base:retrofit` | Audit → plan → your approval → one commit per topic |
| Make a correction stick | `/addon-base:learn <rule>` | Saves it to the right place (AGENTS.md, rules, skills, deny list) after showing the diff |
| Review changes | `/addon-base:review` | Findings ordered critical → should-fix → nit |
| Fix a bug or issue | `/addon-base:fix-issue 12` | Writes a failing test first, then the minimal fix |
| Commit | `/addon-base:commit` (add `push` to push) | Checks for secrets and personal files, then commits |

Set **Language** to `en` in the plugin settings for English templates and messages.

## Settings

`/plugin` → addon-base → configure (or `/config`): language (`ja`/`en`), and on/off switches for the command guard, the secret guard, and the session-start check.

## Requirements

- Claude Code 2.1.271 or later
- Hooks run in bash; on Windows, install Git for Windows (Git Bash). No jq needed

## Development

```bash
bash tests/test-hooks.sh
claude plugin validate --strict .
claude plugin validate --strict plugins/addon-base
```

Bump `version` in `plugins/addon-base/.claude-plugin/plugin.json` and update `CHANGELOG.md` with every change.

## License

MIT
