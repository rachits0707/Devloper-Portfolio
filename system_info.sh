#!/usr/bin/env bash
# Display basic system information using read-only commands.

set -u

echo "===== SYSTEM INFORMATION ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"

if command -v uname >/dev/null 2>&1; then
  echo "Kernel: $(uname -sr)"
  echo "Architecture: $(uname -m)"
fi

if command -v uptime >/dev/null 2>&1; then
  echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
fi

if command -v free >/dev/null 2>&1; then
  echo
  echo "===== MEMORY ====="
  free -h
fi

if command -v df >/dev/null 2>&1; then
  echo
  echo "===== DISK USAGE ====="
  df -h
fi
