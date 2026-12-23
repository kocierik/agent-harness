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
npm i -g typescript-language-server typescript pyright

# 3. Plugins (marketplace -> plugin)
for m in mattpocock/skills dietrichgebert/ponytail nutlope/hallmark thedotmack/claude-mem; do
  claude plugin marketplace add "$m" || true
done
for p in superpowers@anthropic-plugin-directory ponytail@ponytail hallmark@hallmark claude-mem@thedotmack \
         typescript-lsp@claude-plugins-official pyright-lsp@claude-plugins-official; do
  claude plugin install "$p" || true
done
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp || true

# 4. Config (backup whatever is there first)
mkdir -p ~/.claude/skills
for f in settings.json CLAUDE.md RTK.md ponytail-statusline.sh; do
  [ -f ~/.claude/$f ] && cp ~/.claude/$f ~/.claude/$f.pre-harness
  cp claude/$f ~/.claude/$f
done
graphify install --platform claude
mkdir -p ~/projects && ln -sfn "$PWD/projects/CLAUDE.md" ~/projects/CLAUDE.md
# grill-me tracks upstream: symlink into the mattpocock marketplace clone (auto-updated)
MP=~/.claude/plugins/marketplaces/mattpocock/skills/productivity
for s in grill-me grilling; do rm -rf ~/.claude/skills/$s; ln -s "$MP/$s" ~/.claude/skills/$s; done
python3 -c "import json,os;p=os.path.expanduser('~/.claude/plugins/known_marketplaces.json');d=json.load(open(p));d['mattpocock']['autoUpdate']=True;json.dump(d,open(p,'w'),indent=2)"


# 5. Cursor shares claude-mem's memory (user-level hooks + MCP)
if [ -d ~/.cursor ] && have claude-mem; then claude-mem cursor install user; fi

cat <<MSG
Done. Next:
  - restore memories:          see README.md "Data"
  - restart Claude Code and run /plugin to check everything is enabled
MSG
