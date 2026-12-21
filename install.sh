#!/usr/bin/env bash
# Installs the organizadora skill as a personal skill (so it is invoked as /organizadora) and the closed-title mod
# from this repository's marketplace. Idempotent: what is already in place is skipped, never overwritten.
#   CLAUDE_CONFIG_DIR  the Claude Code profile to install into (default ~/.claude)
#   SKIP_MOD=1         install only the skill
set -euo pipefail

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DST="$CLAUDE_DIR/skills/organizadora"
MARKETPLACE="organizadora-skill"

# --- skill ----------------------------------------------------------------------------------------------------------
if [ -e "$SKILL_DST" ]; then
  echo "⚠ $SKILL_DST already exists — skipping (remove it to reinstall)"
else
  mkdir -p "$CLAUDE_DIR/skills"
  cp -r "$REPO_DIR/skills/organizadora" "$SKILL_DST"
  echo "✓ skill    organizadora → $SKILL_DST"
fi

# --- mod ------------------------------------------------------------------------------------------------------------
if [ "${SKIP_MOD:-0}" = "1" ]; then
  echo "· mod      skipped (SKIP_MOD=1)"
  exit 0
fi
case ":${CLAUDE_CODE_PLUGIN_DIRS:-}:" in
  *closed-title*)
    echo "⚠ closed-title is already loaded from CLAUDE_CODE_PLUGIN_DIRS — skipping"
    exit 0 ;;
esac
if ! command -v claude >/dev/null 2>&1; then
  echo "✗ claude CLI not found. Install the mod later with:"
  echo "    claude plugin marketplace add $REPO_DIR && claude plugin install closed-title@$MARKETPLACE"
  exit 1
fi
if claude plugin list --json 2>/dev/null | grep -q '"closed-title@'; then
  echo "⚠ closed-title is already installed — skipping"
  exit 0
fi
claude plugin marketplace add "$REPO_DIR" >/dev/null
claude plugin install "closed-title@$MARKETPLACE" >/dev/null
echo "✓ mod      closed-title@$MARKETPLACE (restart open sessions, or let them reload, to get the rename tool)"
