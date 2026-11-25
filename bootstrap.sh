#!/usr/bin/env bash
# Rebuild Erik's Claude Code harness on a fresh Linux/macOS box. Idempotent: safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"
have() { command -v "$1" >/dev/null 2>&1; }

# 1. Runtimes
have uv   || curl -fsSL https://astral.sh/uv/install.sh | sh
have bun  || curl -fsSL https://bun.sh/install | bash
have node || { echo "Install Node 22 (nvm install 22) and re-run"; exit 1; }
have claude || npm i -g @anthropic-ai/claude-code
export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"

# 2. CLI tools
have rtk      || curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
have graphify || uv tool install graphifyy
npm i -g @agentmemory/agentmemory typescript-language-server typescript pyright

# 3. Plugins (marketplace -> plugin)
for m in mattpocock/skills dietrichgebert/ponytail nutlope/hallmark thedotmack/claude-mem rohitg00/agentmemory; do
  claude plugin marketplace add "$m" || true
done
for p in superpowers@claude-plugins-official ponytail@ponytail hallmark@hallmark claude-mem@thedotmack agentmemory@agentmemory \
         typescript-lsp@claude-plugins-official pyright-lsp@claude-plugins-official; do
  claude plugin install "$p" || true
done
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp || true

# 4. Config (backup whatever is there first)
mkdir -p ~/.claude/skills ~/.agentmemory
for f in settings.json CLAUDE.md RTK.md ponytail-statusline.sh; do
  [ -f ~/.claude/$f ] && cp ~/.claude/$f ~/.claude/$f.pre-harness
  cp claude/$f ~/.claude/$f
done
cp -r claude/skills/* ~/.claude/skills/
# grill-me tracks upstream: symlink into the mattpocock marketplace clone (auto-updated)
MP=~/.claude/plugins/marketplaces/mattpocock/skills/productivity
for s in grill-me grilling; do rm -rf ~/.claude/skills/$s; ln -s "$MP/$s" ~/.claude/skills/$s; done
python3 -c "import json,os;p=os.path.expanduser('~/.claude/plugins/known_marketplaces.json');d=json.load(open(p));d['mattpocock']['autoUpdate']=True;json.dump(d,open(p,'w'),indent=2)"

# 5. agentmemory: daemon + flags (never commit keys; put them in ~/.agentmemory/.env by hand)
[ -f ~/.agentmemory/.env ] || agentmemory init
grep -q 'harness overrides' ~/.agentmemory/.env || cat agentmemory.env >> ~/.agentmemory/.env
agentmemory connect claude-code || true
have cursor && agentmemory connect cursor || true

cat <<MSG
Done. Next:
  - start the memory daemon:   agentmemory &      (then: agentmemory status)
  - restore memories:          see README.md "Data"
  - restart Claude Code and run /plugin to check everything is enabled
MSG
