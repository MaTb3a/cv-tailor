#!/usr/bin/env bash
# cv-tailor installer — copies this skill into your Cursor and/or Claude skills folders.
# Usage:
#   bash install.sh
#   CV_TAILOR_PROFILE_DIR=~/my-cv bash install.sh   # use a custom profile location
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

# Optional: record a custom profile location so the skill can find it.
# Your PROFILE (personal data) is never copied into the skill or this repo —
# it lives in the profile directory only. Default: ~/Documents/cv-research/
if [ -n "${CV_TAILOR_PROFILE_DIR:-}" ]; then
  cfg_dir="$HOME/.config/cv-tailor"
  mkdir -p "$cfg_dir"
  printf '%s\n' "$CV_TAILOR_PROFILE_DIR" > "$cfg_dir/config"
  mkdir -p "$CV_TAILOR_PROFILE_DIR"
  echo "  profile location recorded -> $cfg_dir/config ($CV_TAILOR_PROFILE_DIR)"
fi

echo
echo "Done. Open a new chat, paste a job description, attach your CV (first run only),"
echo "and say \"build my cv\". The tool seeds a living profile so you won't re-upload next time."
