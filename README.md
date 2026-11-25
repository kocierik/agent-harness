# agent-harness

Erik's Claude Code harness, reproducible: `./bootstrap.sh` on a new machine.

## What's in it
| Tool | Role |
|---|---|
| **claude-mem** | Context injected into Claude Code at session start + `work_state` to-do lists |
| **agentmemory** | Shared store across agents (Claude Code, Cursor) and projects; recall via MCP. Context injection OFF to avoid double injection |
| **rtk** | `PreToolUse` Bash hook that compresses command output |
| **ponytail** | Lazy-senior-dev mode (fewer lines, fewer tokens) + statusline |
| **superpowers** | Process skills: brainstorming, plans, TDD, debugging, verification |
| **hallmark** | UI design skill |
| **grill-me / grilling** | Symlinked from the mattpocock marketplace clone (auto-update on); manual refresh: `claude plugin marketplace update mattpocock` |
| **graphify** | Codebase -> knowledge graph |
| **typescript-lsp / pyright-lsp** | Type errors after each edit + precise go-to-definition (needs the npm language servers) |
| **context7** | Library docs MCP (user scope) |

Not used on purpose: AI-DLC (removed), beads (agentmemory actions/leases + claude-mem work_state cover it), frontend-design (overlaps hallmark).

## Data (not in git)
Config is here; memories are not.
- claude-mem: `~/.claude-mem/claude-mem.db` -> use `/claude-mem:backup-setup` or `/claude-mem:cloud-sync`
- agentmemory: `~/.local/share/agentmemory/` (snapshots on, `SNAPSHOT_ENABLED=true`); copy the dir, or `agentmemory import-jsonl` to rebuild from `~/.claude/projects`

## Never commit
`~/.claude/.credentials.json`, `~/.agentmemory/secret`, API keys in `~/.agentmemory/.env`.

## Update this repo from the live machine
```bash
cp ~/.claude/{settings.json,CLAUDE.md,RTK.md,ponytail-statusline.sh} claude/
```
