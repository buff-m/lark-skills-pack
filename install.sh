#!/usr/bin/env bash
set -euo pipefail

SKILLS_SRC="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DEST="$HOME/.claude/skills"

# All lark skills
SKILLS=(
  lark-shared
  lark-im
  lark-doc
  lark-sheets
  lark-base
  lark-calendar
  lark-mail
  lark-task
  lark-drive
  lark-wiki
  lark-vc
  lark-minutes
  lark-whiteboard
  lark-event
  lark-openapi-explorer
  lark-workflow-meeting-summary
  lark-workflow-standup-report
  lark-skill-maker
)

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo "🐦 Lark Skills Pack — Installer"
echo "================================"
echo ""

# Create skills directory
mkdir -p "$SKILLS_DEST"

# Check lark-cli
if ! command -v lark-cli &>/dev/null; then
  echo -e "${YELLOW}⚠ lark-cli not found. Install it first:${NC}"
  echo "  npm install -g @anthropic-ai/lark-cli"
  echo "  # or see: https://open.feishu.cn/document/mcp_open_tools/feishu-cli"
  echo ""
fi

installed=0
skipped=0

for skill in "${SKILLS[@]}"; do
  src="$SKILLS_SRC/$skill"
  dest="$SKILLS_DEST/$skill"

  if [ ! -d "$src" ]; then
    echo -e "${YELLOW}⊗ $skill — source not found, skipping${NC}"
    ((skipped++))
    continue
  fi

  if [ -d "$dest" ]; then
    echo -e "${YELLOW}↻ $skill — updating${NC}"
  else
    echo -e "${GREEN}✓ $skill — installing${NC}"
  fi

  cp -r "$src" "$dest"
  ((installed++))
done

echo ""
echo "================================"
echo -e "${GREEN}Done!${NC} Installed/updated: $installed, Skipped: $skipped"
echo ""
echo "Next steps:"
echo "  1. Run: lark-cli config init  (if first time)"
echo "  2. Open Claude Code and try: '查看我今天的日程'"
echo ""
