#!/usr/bin/env bash
# Skills Library installer
# Usage: curl -fsSL https://skills.theaiaccelerator.com/install | bash
set -euo pipefail

REPO_URL="https://github.com/keshavsuki/skills.git"
TARGET_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

bold()  { printf '\033[1m%s\033[0m\n' "$*"; }
green() { printf '\033[32m%s\033[0m\n' "$*"; }
red()   { printf '\033[31m%s\033[0m\n' "$*"; }
yellow(){ printf '\033[33m%s\033[0m\n' "$*"; }

bold "Skills Library installer"
echo "Target: $TARGET_DIR"
echo

# Preflight
if ! command -v git >/dev/null 2>&1; then
  red "git is required but not installed."
  exit 1
fi

# Backup existing skills if present
if [ -d "$TARGET_DIR" ] && [ "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]; then
  BACKUP="${TARGET_DIR}.backup-$(date +%Y%m%d-%H%M%S)"
  yellow "Existing skills found. Backing up to: $BACKUP"
  mv "$TARGET_DIR" "$BACKUP"
fi

# Clone to a temp dir, then flatten on install
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

echo "Cloning $REPO_URL..."
git clone --depth 1 "$REPO_URL" "$TMP" >/dev/null

# Flatten: copy every dir that has a SKILL.md into TARGET_DIR
mkdir -p "$TARGET_DIR"
find "$TMP" -type f -name SKILL.md -not -path "*/.git/*" | while read -r skill_file; do
  skill_dir=$(dirname "$skill_file")
  cp -r "$skill_dir" "$TARGET_DIR/"
done

# List installed
SKILLS=$(find "$TARGET_DIR" -maxdepth 1 -mindepth 1 -type d -not -name '_*' | sort)
COUNT=$(echo "$SKILLS" | grep -c . || echo 0)

echo
green "Installed $COUNT skills:"
echo "$SKILLS" | sed "s|$TARGET_DIR/|  - |"
echo
bold "Next steps:"
echo "  1. Open Claude Code in any project"
echo "  2. Run /skills to confirm the library loaded"
echo "  3. Trigger a skill with a relevant prompt"
echo
echo "Update later: cd $TARGET_DIR && rm -rf * && bash <(curl -fsSL https://skills.theaiaccelerator.com/install)"
