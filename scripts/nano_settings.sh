#!/usr/bin/env bash
# nano_settings.sh — write a known-good ~/.nanorc
#
# Safe to run again: the file is rewritten, never appended to, so a second
# run cannot duplicate settings. An existing ~/.nanorc that differs is kept
# as ~/.nanorc.bak-<date> first. Every option below exists in nano 9
# (checked against `man nanorc`).
#
# Usage: nano_settings.sh [--dry-run]   # --dry-run prints the file only
set -euo pipefail

NANORC_FILE="$HOME/.nanorc"

read -r -d '' CONTENT <<'EOF' || true
# ~/.nanorc — written by nano_settings.sh (LoboGuardian/utils)

# Show line numbers in the left margin
set linenumbers

# Wrap long lines on screen instead of scrolling sideways
set softwrap

# With softwrap on, break lines at blanks (spaces, tabs), not mid-word
set atblanks

# Start each new line with the indentation of the previous one
set autoindent

# Show a scrollbar on the right with the viewport's position in the file
set indicator

# Use a one-line bar at the bottom (file name, position, state)
set minibar

# Spell checker for ^T (Fedora's /etc/nanorc already sets it; harmless here)
set speller "hunspell"
EOF

if [[ "${1:-}" == "--dry-run" ]]; then
    printf '%s\n' "$CONTENT"
    exit 0
fi

if [[ -f "$NANORC_FILE" ]]; then
    if [[ "$(cat "$NANORC_FILE")" == "$CONTENT" ]]; then
        echo "$NANORC_FILE is already up to date."
        exit 0
    fi
    backup="$NANORC_FILE.bak-$(date +%F)"
    cp -p "$NANORC_FILE" "$backup"
    echo "Previous file kept as $backup"
fi

printf '%s\n' "$CONTENT" > "$NANORC_FILE"
echo "Wrote $NANORC_FILE"
