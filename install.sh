#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "1/4 Building codex-free (release)..."
(cd "$SCRIPT_DIR" && cargo build --release)

INSTALL_DIR="$HOME/.local/bin"
if [ -w "/opt/homebrew/bin" ]; then
  INSTALL_DIR="/opt/homebrew/bin"
elif [ -w "/usr/local/bin" ]; then
  INSTALL_DIR="/usr/local/bin"
else
  mkdir -p "$INSTALL_DIR"
fi

rm -f "$INSTALL_DIR/codex-free"
cp "$SCRIPT_DIR/target/release/codex-free" "$INSTALL_DIR/codex-free"
chmod +x "$INSTALL_DIR/codex-free"
echo "Installed binary -> $INSTALL_DIR/codex-free"

echo "2/4 Installing Playwright MCP (if npm is available)..."
PLAYWRIGHT_BLOCK=""
if command -v npm >/dev/null 2>&1; then
  npm install -g @playwright/mcp >/dev/null 2>&1 || true
  if command -v playwright-mcp >/dev/null 2>&1; then
    PLAYWRIGHT_BLOCK='"playwright": { "command": "playwright-mcp", "args": ["--headless", "--browser", "chrome"], "mode": "catalog" }'
  fi
fi

echo "3/4 Installing portable workflow skills -> ~/.codex/skills/..."
mkdir -p "$HOME/.codex/skills"
if [ -d "$SCRIPT_DIR/skills" ]; then
  cp -R "$SCRIPT_DIR/skills/"* "$HOME/.codex/skills/"
fi

echo "4/4 Configuring ~/.codex-free/codex.config.json (preserving existing config)..."
mkdir -p "$HOME/.codex-free"
chmod 700 "$HOME/.codex-free"
CFG="$HOME/.codex-free/codex.config.json"
if [ ! -f "$CFG" ]; then
  cat <<EOF > "$CFG"
{
  "multiProject": true,
  "port": 3100,
  "allowedCommands": [
    "bun", "npm", "npx", "pnpm", "node", "git", "gh", "flutter", "dart",
    "python", "python3", "pip", "uv", "pytest", "cargo", "make",
    "psql", "docker", "jq", "mkdir", "cp", "mv", "rm", "touch", "lsof", "open"
  ],
  "projectDoc": {
    "maxBytes": 32768,
    "fallbackFilenames": ["CLAUDE.md", "GEMINI.md"],
    "rootMarkers": [".git"]
  },
  "codexMcp": { "enabled": true, "useCli": true },
  "projectCatalog": {
    "codexConfig": { "enabled": true, "trustedOnly": true },
    "entries": []
  },
  "mcpServers": {
    ${PLAYWRIGHT_BLOCK}
  },
  "skills": { "enabled": true, "includePlugins": true }
}
EOF
  chmod 600 "$CFG"
  echo "Created $CFG"
else
  echo "Kept existing $CFG"
fi

echo ""
echo "Done! Next steps:"
echo "  First time (link OpenAI tunnel): codex-free quickstart"
echo "  Every day (zero flags):          codex-free"
