#!/usr/bin/env sh
set -eu

TARGET="${1:-}"
SCOPE="${2:-}"
PROJECT_ROOT="${PROJECT_ROOT:-$(pwd)}"
SOURCE_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

case "$TARGET" in
  codex) BASE_NAME=".agents/skills" ;;
  claude) BASE_NAME=".claude/skills" ;;
  *) echo "Usage: $0 <codex|claude> <project|personal>" >&2; exit 2 ;;
esac

case "$SCOPE" in
  project) TARGET_ROOT="$PROJECT_ROOT/$BASE_NAME" ;;
  personal) TARGET_ROOT="$HOME/$BASE_NAME" ;;
  *) echo "Usage: $0 <codex|claude> <project|personal>" >&2; exit 2 ;;
esac

DESTINATION="$TARGET_ROOT/totem"
mkdir -p "$DESTINATION"
cp "$SOURCE_DIR/SKILL.md" "$DESTINATION/SKILL.md"
cp "$SOURCE_DIR/README.md" "$DESTINATION/README.md"
cp -R "$SOURCE_DIR/scripts" "$DESTINATION/"

printf 'Totem installed at: %s\n' "$DESTINATION"
printf 'Restart the AI client or invoke the skill for this project.\n'
