# Environment

Auto-detected by `claude-setup` at install time.

## Machine

- **OS**: {{OS}} ({{ARCH}})
- **Shell**: {{SHELL}}
- **Node**: {{NODE}}
- **Python**: {{PYTHON}}
- **Second Brain path**: `{{BRAIN_PATH}}`

## Vault structure

| Path | What it is |
|------|------------|
| `user.md` | Your profile (read at session start) |
| `environment.md` | This file — machine info + paths |
| `goals.md` | Daily/weekly goals |
| `agents/<id>/soul.md` | Personality of each agent |
| `skills/` | Local skills + cloned `anthropics/skills` and `agency-agents` |
| `Projects/` | Per-project notes |
| `learning/` | Lessons from past sessions |

## Credentials

Use the official authentication flow or a secret manager outside the vault. Never load credentials into the agent context.

## MCP servers

Optional: review and configure Playwright using documented permissions.

## CLIs available

Run `which <cmd>` to check : `claude`, `gh`, `vercel`, `node`, `python3`, `playwright`, `jq`.

> Re-run `claude-setup` to refresh detection.
