# agent-harness

Erik's Claude Code harness, reproducible: `./bootstrap.sh` on a new machine.

## What's in it
| Tool | Role |
|---|---|
| **claude-mem** | Shared memory across projects and agents (Claude Code + Cursor hooks/MCP), session-start context, `work_state` to-do lists |
| **rtk** | `PreToolUse` Bash hook that compresses command output |
| **ponytail** | Lazy-senior-dev mode (fewer lines, fewer tokens) + statusline |
| **superpowers** | Process skills: brainstorming, plans, TDD, debugging, verification |
| **hallmark** | UI design skill |
| **grill-me / grilling** | Symlinked from the mattpocock marketplace clone (auto-update on); manual refresh: `claude plugin marketplace update mattpocock` |
| **graphify** | Codebase -> knowledge graph |
| **typescript-lsp / pyright-lsp** | Type errors after each edit + precise go-to-definition (needs the npm language servers) |
| **context7** | Library docs MCP (user scope) |

Not used on purpose: AI-DLC (removed), agentmemory (claude-mem already covers Claude Code + Cursor), beads (claude-mem work_state + Claude Code Tasks cover it), frontend-design (overlaps hallmark).

## Data (not in git)
Config is here; memories are not.
- claude-mem: `~/.claude-mem/claude-mem.db` -> use `/claude-mem:backup-setup` or `/claude-mem:cloud-sync`

## Never commit
`~/.claude/.credentials.json`, any API key.

## Update this repo from the live machine
```bash
cp ~/.claude/{settings.json,CLAUDE.md,RTK.md,ponytail-statusline.sh} claude/
```

Cursor: claude-mem wires itself via `~/.cursor/hooks.json` + `~/.cursor/mcp.json` (run claude-mem's Cursor setup on a new machine).
