#!/usr/bin/env bash
set -euo pipefail

SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASHRC_FILE="$HOME/.bashrc"
SOURCE_LINE="source \"$SCRIPT_PATH/ps1.sh\""

touch "$BASHRC_FILE"

if ! grep -Fxq "$SOURCE_LINE" "$BASHRC_FILE"; then
   {
      echo ""
      echo "# BitBashKit - Bash PS1"
      echo "$SOURCE_LINE"
   } >> "$BASHRC_FILE"
echo "Added PS1 source line to $BASHRC_FILE"
echo "Run 'source ~/.bashrc' to apply changes."
else
   echo "ps1.sh is already sourced in $BASHRC_FILE."
fi
