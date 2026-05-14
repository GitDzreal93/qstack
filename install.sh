#!/usr/bin/env bash
set -euo pipefail

# qstack install script
# Usage: ./install.sh [target-dir] [platform]
#   platform: claude (default) | codex | cursor | all
#
# Examples:
#   ./install.sh                        # Claude Code in current dir
#   ./install.sh /path/to/project claude
#   ./install.sh . codex
#   ./install.sh . cursor
#   ./install.sh . all                  # Install for all detected platforms

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$(pwd)}"
PLATFORM="${2:-claude}"

die() { echo "❌ $*"; exit 1; }
info() { echo "  → $*"; }

# --- Claude Code ---
install_claude() {
  local dir="$TARGET_DIR/.claude/skills"
  mkdir -p "$dir"
  cp "$SCRIPT_DIR/qstack.skill" "$dir/qstack.skill"
  echo "  ✅ Claude Code: $dir/qstack.skill"
}

# --- Codex CLI ---
install_codex() {
  local dir="$TARGET_DIR/.agents/skills/qstack"
  mkdir -p "$dir/references"
  cp "$SCRIPT_DIR/src/SKILL.md" "$dir/SKILL.md"
  if [ -f "$SCRIPT_DIR/src/agents/openai.yaml" ]; then
    mkdir -p "$dir/agents"
    cp "$SCRIPT_DIR/src/agents/openai.yaml" "$dir/agents/openai.yaml"
  fi
  echo "  ✅ Codex CLI: $dir/"
}

# --- Cursor ---
install_cursor() {
  local dir="$TARGET_DIR/.cursor/rules"
  mkdir -p "$dir"
  cp "$SCRIPT_DIR/cursor/qstack.mdc" "$dir/qstack.mdc"
  echo "  ✅ Cursor: $dir/qstack.mdc"
}

# --- Main ---
echo "Installing qstack into $TARGET_DIR ..."

# Validate source files exist
[ -f "$SCRIPT_DIR/qstack.skill" ]     || die "qstack.skill not found (run 'make claude' first)"
[ -f "$SCRIPT_DIR/src/SKILL.md" ]     || die "src/SKILL.md not found"
[ -f "$SCRIPT_DIR/cursor/qstack.mdc" ] || die "cursor/qstack.mdc not found"

case "$PLATFORM" in
  claude) install_claude ;;
  codex)  install_codex  ;;
  cursor) install_cursor ;;
  all)
    install_claude
    install_codex
    install_cursor
    ;;
  *) die "Unknown platform: $PLATFORM (use: claude|codex|cursor|all)" ;;
esac

echo ""
echo "✅ qstack installed for $PLATFORM"
echo ""
echo "Next steps:"
case "$PLATFORM" in
  claude)
    echo "  - Start Claude Code, run /qstack to verify"
    ;;
  codex)
    echo "  - Start Codex CLI, run /qstack to verify"
    echo "  - Or mention qstack in your prompt for implicit invocation"
    ;;
  cursor)
    echo "  - Rules are loaded automatically by Cursor agent"
    echo "  - Or use @qstack in your prompt for manual invocation"
    ;;
  all)
    echo "  - Claude Code: /qstack"
    echo "  - Codex CLI:   /qstack"
    echo "  - Cursor:      @qstack"
    ;;
esac
