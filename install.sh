#!/usr/bin/env bash
# cv-tailor installer — copies this skill into your Cursor and/or Claude skills folders.
# Usage:  bash install.sh
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME="cv-tailor"

CURSOR_DIR="$HOME/.cursor/skills-cursor/$NAME"
CLAUDE_DIR="$HOME/.claude/skills/$NAME"

copy() {
  local dest="$1"
  mkdir -p "$dest"
  # copy skill files only (skip the installer and any VCS/OS cruft)
  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete \
      --exclude 'install.sh' --exclude '.git' --exclude '.DS_Store' \
      "$SRC"/ "$dest"/
  else
    cp -R "$SRC"/. "$dest"/
    rm -f "$dest/install.sh" "$dest/.DS_Store"
  fi
  echo "  installed -> $dest"
}

echo "Installing $NAME from: $SRC"
copy "$CURSOR_DIR"   # Cursor
copy "$CLAUDE_DIR"   # Claude Code
echo "Done. Open a new chat and say \"build my cv\" with your CV + a job description attached."
