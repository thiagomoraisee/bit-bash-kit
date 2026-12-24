#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASHRC="$HOME/.bashrc"
SOURCE_LINE="source \"$SCRIPT_DIR/ps1.sh\""

touch "$BASHRC"

if ! grep -Fxq "$SOURCE_LINE" "$BASHRC"; then
   {
      echo ""
      echo "# BitBashKit - Bash PS1"
      echo "$SOURCE_LINE"
   } >> "$BASHRC"
echo "Added PS1 source line to $BASHRC"
echo "Run 'source ~/.bashrc' to apply changes."
else
   echo "ps1.sh is already sourced in $BASHRC."
fi
