#!/usr/bin/env bash
# Count files and directories in a chosen folder (defaults to current folder).
# This script only reads directory information; it does not modify files.

set -u

TARGET="${1:-.}"

if [[ ! -d "$TARGET" ]]; then
  echo "Error: '$TARGET' is not a directory."
  exit 1
fi

FILE_COUNT=$(find "$TARGET" -type f | wc -l | tr -d ' ')
DIR_COUNT=$(find "$TARGET" -type d | wc -l | tr -d ' ')

echo "===== FILE REPORT ====="
echo "Directory: $(cd "$TARGET" && pwd)"
echo "Files: $FILE_COUNT"
echo "Directories (including the target): $DIR_COUNT"

echo
echo "Largest 5 files (if supported):"
find "$TARGET" -type f -exec du -h {} + 2>/dev/null | sort -h | tail -n 5
